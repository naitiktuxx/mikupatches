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
.field private static final BULK_LIMIT:I = 0x7d0

.field private static final CACHE_TTL_MS:J = 0x7530L

.field private static final COLOR_BADGE:I = -0x7f7f80

.field private static final COLOR_GREY_ICON:I = -0x7f7f80

.field private static final COLOR_INFO_DARK:I = -0x747475

.field private static final COLOR_INFO_LIGHT:I = -0x94918b

.field private static final COLOR_NAME_MISSED:I = -0xa4ab

.field private static final COLOR_NAME_NORMAL:I = -0xe0e0f

.field private static final COLOR_RED_ICON:I = -0xa4ab

.field private static final COLOR_SPAM:I = -0x1181de

.field private static final COLOR_SPAM_ICON:I = -0x177ac7

.field private static final COLOR_SUBTITLE:I = -0x6a6a6b

.field private static final COLOR_TIME:I = -0x6d6d6e

.field private static final FMT_DATE:Ljava/text/SimpleDateFormat;

.field private static final FMT_TIME:Ljava/text/SimpleDateFormat;

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final PAT_COUNT_ONLY:Ljava/util/regex/Pattern;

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

.field private static sFieldB0Filter:Ljava/lang/reflect/Field;

.field private static sFieldB0List:Ljava/lang/reflect/Field;

.field private static sFieldEventType:Ljava/lang/reflect/Field;

.field private static sFieldItemEvent:Ljava/lang/reflect/Field;

.field private static sFldNormNumber:Ljava/lang/reflect/Field;

.field private static sFldSearchKey:Ljava/lang/reflect/Field;

.field private static sFldTitle:Ljava/lang/reflect/Field;

.field private static sFldTs:Ljava/lang/reflect/Field;

.field private static sItemFieldsResolved:Z

.field private static volatile sLastLoadMs:J

.field private static volatile sLoading:Z

.field private static volatile sMetaMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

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
    .locals 3

    .line 62
    const-string v0, "\\s*[\u00b7\u2022]\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_SPLIT_DOT:Ljava/util/regex/Pattern;

    .line 63
    const-string v0, "\\(\\d+\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_COUNT_ONLY:Ljava/util/regex/Pattern;

    .line 64
    const-string v0, "\\b(am|pm|yesterday|today|mon|tue|wed|thu|fri|sat|sun|jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_DATE_TOK:Ljava/util/regex/Pattern;

    .line 67
    const-string v0, "\\d{1,2}:\\d{2}.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_TIME_TOK:Ljava/util/regex/Pattern;

    .line 68
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "h:mm a"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/miku/tc/CallLogController;->FMT_TIME:Ljava/text/SimpleDateFormat;

    .line 69
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd/MM/yy"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/miku/tc/CallLogController;->FMT_DATE:Ljava/text/SimpleDateFormat;

    .line 92
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/miku/tc/CallLogController;->MAIN_HANDLER:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyRowState(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;IIZZ)V
    .locals 6

    .line 312
    const/16 v0, 0x64

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p4, :cond_1

    and-int/lit8 p4, p3, 0x2

    if-nez p4, :cond_1

    if-eq p2, v0, :cond_1

    const/16 p4, 0x65

    if-ne p2, p4, :cond_0

    goto :goto_0

    :cond_0
    move p4, v2

    goto :goto_1

    :cond_1
    :goto_0
    move p4, v1

    .line 313
    :goto_1
    const/4 v3, 0x5

    const/4 v4, 0x3

    if-eq p2, v4, :cond_5

    if-eq p2, v3, :cond_5

    const/4 v5, 0x6

    if-eq p2, v5, :cond_5

    if-nez p2, :cond_2

    if-nez p5, :cond_5

    :cond_2
    const/16 v5, 0x33

    if-eq p2, v5, :cond_3

    const/16 v5, 0x34

    if-ne p2, v5, :cond_4

    :cond_3
    if-eqz p5, :cond_4

    goto :goto_2

    :cond_4
    move p5, v2

    goto :goto_3

    :cond_5
    :goto_2
    move p5, v1

    .line 314
    :goto_3
    const/4 v5, 0x2

    if-eq p2, v5, :cond_7

    if-ne p2, v0, :cond_6

    goto :goto_4

    :cond_6
    move p2, v2

    goto :goto_5

    :cond_7
    :goto_4
    move p2, v1

    .line 317
    :goto_5
    if-eqz p4, :cond_a

    .line 318
    if-eqz p5, :cond_8

    .line 319
    goto :goto_6

    .line 320
    :cond_8
    if-eqz p2, :cond_9

    const/4 v3, 0x4

    goto :goto_6

    :cond_9
    move v3, v4

    :goto_6
    goto :goto_8

    .line 322
    :cond_a
    if-eqz p5, :cond_b

    .line 323
    goto :goto_7

    .line 324
    :cond_b
    if-eqz p2, :cond_c

    move v5, v1

    goto :goto_7

    :cond_c
    move v5, v2

    :goto_7
    move v3, v5

    .line 326
    :goto_8
    const p2, -0xa4ab

    const v0, -0x7f7f80

    if-eqz p5, :cond_d

    move v4, p2

    goto :goto_9

    :cond_d
    move v4, v0

    .line 327
    :goto_9
    iget-object v5, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->nameTv:Landroid/widget/TextView;

    if-eqz p5, :cond_e

    goto :goto_a

    :cond_e
    const p2, -0xe0e0f

    :goto_a
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 329
    shl-int/lit8 p2, v3, 0x18

    const p5, 0xffffff

    and-int/2addr p5, v4

    xor-int/2addr p2, p5

    .line 330
    iget p5, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->arrowKey:I

    if-eq p5, p2, :cond_12

    .line 331
    iput p2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->arrowKey:I

    .line 332
    iget-object p2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    new-instance p5, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;

    invoke-direct {p5, v3, v4}, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;-><init>(II)V

    invoke-virtual {p2, p5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 333
    iget-object p2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 334
    const/high16 p5, 0x41d00000    # 26.0f

    if-eqz p4, :cond_f

    const/high16 v3, 0x420c0000    # 35.0f

    goto :goto_b

    :cond_f
    move v3, p5

    :goto_b
    invoke-static {p1, v3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    .line 335
    if-eqz p4, :cond_10

    const/high16 p5, 0x41d80000    # 27.0f

    :cond_10
    invoke-static {p1, p5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p5

    .line 336
    if-eqz p2, :cond_12

    iget v4, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v4, v3, :cond_11

    iget v4, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, p5, :cond_12

    .line 337
    :cond_11
    iput v3, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 338
    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 339
    iget-object p5, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {p5, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    :cond_12
    iget-object p2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getVisibility()I

    move-result p2

    if-eqz p2, :cond_13

    iget-object p2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 344
    :cond_13
    nop

    .line 345
    if-eqz p4, :cond_14

    .line 346
    const-string p2, "WiFi"

    goto :goto_c

    .line 347
    :cond_14
    and-int/lit8 p2, p3, 0x8

    if-eqz p2, :cond_15

    .line 348
    const-string p2, "5G"

    goto :goto_c

    .line 349
    :cond_15
    and-int/lit8 p2, p3, 0x4

    if-eqz p2, :cond_16

    .line 350
    const-string p2, "LTE"

    goto :goto_c

    .line 349
    :cond_16
    const/4 p2, 0x0

    .line 352
    :goto_c
    const/16 p4, 0x8

    if-eqz p2, :cond_18

    .line 353
    iget-object p5, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voTag:Ljava/lang/String;

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_17

    .line 354
    iput-object p2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voTag:Ljava/lang/String;

    .line 355
    iget-object p5, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voBadge:Landroid/widget/ImageView;

    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;

    const-string v4, "Vo"

    invoke-direct {v3, p1, v4, p2, v0}, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p5, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 357
    :cond_17
    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voBadge:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voBadge:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_d

    .line 358
    :cond_18
    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voBadge:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-eq p1, p4, :cond_19

    .line 359
    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->voBadge:Landroid/widget/ImageView;

    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 361
    :cond_19
    :goto_d
    and-int/lit8 p1, p3, 0x1

    if-eqz p1, :cond_1a

    goto :goto_e

    :cond_1a
    move v2, p4

    .line 362
    :goto_e
    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-eq p1, v2, :cond_1b

    iget-object p0, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/ImageView;

    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 363
    :cond_1b
    return-void
.end method

.method private static applyToVisibleRows()V
    .locals 18

    .line 275
    const-string v1, "|"

    sget-object v2, Lcom/miku/tc/CallLogController;->sMetaMap:Ljava/util/Map;

    .line 276
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getHistoryList()Landroid/view/ViewGroup;

    move-result-object v3

    .line 277
    if-eqz v2, :cond_a

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 278
    :cond_0
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 279
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    .line 280
    const/4 v11, 0x0

    move v12, v11

    :goto_0
    if-ge v12, v10, :cond_9

    .line 281
    invoke-virtual {v3, v12}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 282
    if-nez v0, :cond_1

    move/from16 v17, v12

    goto/16 :goto_3

    .line 283
    :cond_1
    const v4, 0x5f4d4ba7

    invoke-virtual {v0, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 284
    instance-of v4, v0, Lcom/miku/tc/CallLogController$CallRowRefs;

    if-nez v4, :cond_2

    move/from16 v17, v12

    goto/16 :goto_3

    .line 285
    :cond_2
    move-object v4, v0

    check-cast v4, Lcom/miku/tc/CallLogController$CallRowRefs;

    .line 286
    iget-object v0, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-nez v0, :cond_3

    move/from16 v17, v12

    goto/16 :goto_3

    .line 287
    :cond_3
    iget-object v0, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    const v6, 0x5f4d4bb0

    invoke-virtual {v0, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 288
    instance-of v6, v0, Ljava/lang/String;

    if-nez v6, :cond_4

    move/from16 v17, v12

    goto/16 :goto_3

    .line 289
    :cond_4
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 290
    if-nez v6, :cond_7

    .line 291
    check-cast v0, Ljava/lang/String;

    .line 292
    const/16 v7, 0x7c

    invoke-virtual {v0, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 293
    if-lez v7, :cond_6

    .line 295
    :try_start_0
    invoke-virtual {v0, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 296
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 297
    const-wide/16 v15, 0x1

    move/from16 v17, v12

    sub-long v11, v13, v15

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/Integer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 298
    if-nez v7, :cond_5

    add-long/2addr v13, v15

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v6, v0

    goto :goto_1

    .line 299
    :catchall_0
    move-exception v0

    move-object v6, v7

    goto :goto_1

    .line 298
    :cond_5
    move-object v6, v7

    goto :goto_1

    .line 299
    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    move/from16 v17, v12

    :goto_1
    goto :goto_2

    .line 293
    :cond_6
    move/from16 v17, v12

    goto :goto_2

    .line 290
    :cond_7
    move/from16 v17, v12

    .line 302
    :goto_2
    if-nez v6, :cond_8

    goto :goto_3

    .line 303
    :cond_8
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 304
    and-int/lit16 v7, v0, 0xff

    .line 305
    ushr-int/lit8 v0, v0, 0x8

    const v6, 0xffff

    and-int/2addr v6, v0

    .line 306
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v8, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    const v9, 0x5f4d4bb1

    invoke-virtual {v8, v9}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 307
    iget-boolean v9, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->fallbackMissed:Z

    invoke-static/range {v4 .. v9}, Lcom/miku/tc/CallLogController;->applyRowState(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;IIZZ)V

    .line 280
    :goto_3
    add-int/lit8 v12, v17, 0x1

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 309
    :cond_9
    return-void

    .line 277
    :cond_a
    :goto_4
    return-void
.end method

.method private static asIv(Landroid/view/View;)Landroid/widget/ImageView;
    .locals 1

    .line 743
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

    .line 739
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
    .locals 19

    .line 438
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-nez v2, :cond_0

    return-void

    .line 439
    :cond_0
    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    .line 440
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 442
    const/high16 v0, 0x43300000    # 176.0f

    :try_start_0
    invoke-static {v4, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v0

    .line 443
    const/high16 v3, 0x42e20000    # 113.0f

    invoke-static {v4, v3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    .line 444
    const/high16 v5, 0x42080000    # 34.0f

    invoke-static {v4, v5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v5

    .line 445
    const/high16 v6, 0x432b0000    # 171.0f

    invoke-static {v4, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    .line 446
    sget v7, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    const v8, 0x44594000    # 869.0f

    invoke-static {v4, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    sub-int/2addr v7, v8

    const/4 v9, 0x0

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 448
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    .line 449
    if-eqz v8, :cond_1

    iget v10, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v10, v0, :cond_1

    .line 450
    iput v0, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 451
    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    :cond_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getMinimumHeight()I

    move-result v8

    if-eq v8, v0, :cond_2

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setMinimumHeight(I)V

    .line 454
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

    .line 455
    :cond_3
    invoke-virtual {v2, v9, v9, v9, v9}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 457
    :cond_4
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 459
    :cond_5
    const v0, 0x5f4d4ba7

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v8

    .line 460
    instance-of v10, v8, Lcom/miku/tc/CallLogController$CallRowRefs;

    if-eqz v10, :cond_6

    check-cast v8, Lcom/miku/tc/CallLogController$CallRowRefs;

    goto :goto_0

    :cond_6
    const/4 v8, 0x0

    .line 461
    :goto_0
    if-nez v8, :cond_7

    .line 462
    invoke-static {v2, v4, v6, v7}, Lcom/miku/tc/CallLogController;->createOverlay(Landroid/view/ViewGroup;Landroid/content/Context;II)Lcom/miku/tc/CallLogController$CallRowRefs;

    move-result-object v8

    .line 463
    invoke-virtual {v2, v0, v8}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 467
    :cond_7
    const v0, 0x7f0a024e

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 468
    if-eqz v0, :cond_a

    .line 469
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 470
    if-eqz v6, :cond_a

    iget v7, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v7, v3, :cond_8

    iget v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v7, v3, :cond_a

    .line 471
    :cond_8
    iput v3, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 472
    iput v3, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 473
    instance-of v3, v6, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_9

    .line 474
    move-object v3, v6

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 475
    iput v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 476
    invoke-virtual {v3, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 478
    :cond_9
    invoke-static {v6}, Lcom/miku/tc/CallLogController;->setConstraintVertCenter(Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    :cond_a
    const v0, 0x7f0a0247

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 485
    const v0, 0x7f0a1488

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 486
    const v0, 0x7f0a1460

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 487
    const v0, 0x7f0a0f71

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 489
    const v0, 0x7f0a0100

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 490
    instance-of v0, v10, Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    .line 491
    move-object v0, v10

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->styleInfoButton(Landroid/widget/ImageView;)V

    .line 494
    :cond_b
    const v0, 0x7f0a1475

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->asTv(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v3

    .line 495
    const v0, 0x7f0a1322

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->asTv(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v5

    .line 496
    const v0, 0x7f0a03e0

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->asIv(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v6

    .line 497
    const v0, 0x7f0a16ae

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 499
    const/4 v0, 0x4

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_c

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 500
    :cond_c
    if-eqz v5, :cond_d

    invoke-virtual {v5}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_d

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 501
    :cond_d
    if-eqz v6, :cond_e

    invoke-virtual {v6}, Landroid/widget/ImageView;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_e

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 502
    :cond_e
    if-eqz v7, :cond_f

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_f

    invoke-virtual {v7, v0}, Landroid/view/View;->setVisibility(I)V

    .line 505
    :cond_f
    invoke-static {v1}, Lcom/miku/tc/CallLogController;->resolveItemFields(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 506
    nop

    .line 507
    nop

    .line 508
    nop

    .line 509
    const-string v11, ""

    if-eqz v1, :cond_14

    .line 511
    :try_start_1
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTitle:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_10

    .line 512
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 513
    instance-of v14, v0, Ljava/lang/String;

    if-eqz v14, :cond_10

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v14, v0

    goto :goto_1

    .line 515
    :cond_10
    move-object v14, v11

    :goto_1
    :try_start_2
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldNormNumber:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_11

    .line 516
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldNormNumber:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 517
    instance-of v15, v0, Ljava/lang/String;

    if-eqz v15, :cond_11

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v15, v0

    goto :goto_2

    .line 519
    :cond_11
    move-object v15, v11

    :goto_2
    :try_start_3
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Lcom/miku/tc/CallLogController;->sFldSearchKey:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_12

    .line 520
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldSearchKey:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 521
    instance-of v12, v0, Ljava/lang/String;

    if-eqz v12, :cond_12

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 523
    :cond_12
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTs:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_13

    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTs:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :cond_13
    const-wide/16 v12, 0x0

    .line 524
    :goto_3
    goto :goto_5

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

    :goto_4
    const-wide/16 v12, 0x0

    goto :goto_5

    .line 509
    :cond_14
    move-object v14, v11

    move-object v15, v14

    const-wide/16 v12, 0x0

    .line 526
    :goto_5
    :try_start_4
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    if-eqz v3, :cond_15

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 527
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    .line 529
    :cond_15
    if-eqz v5, :cond_16

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_16
    move-object v0, v11

    .line 530
    :goto_6
    const/4 v1, 0x1

    if-eqz v7, :cond_17

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_17

    move v7, v1

    goto :goto_7

    :cond_17
    move v7, v9

    .line 533
    :goto_7
    nop

    .line 534
    if-eqz v6, :cond_19

    .line 535
    const v3, 0x5f4d4ba6    # 1.47931E19f

    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 536
    instance-of v5, v3, Ljava/lang/Integer;

    if-eqz v5, :cond_19

    .line 537
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 538
    const v5, 0x7f06008e

    if-eq v3, v5, :cond_18

    if-eqz v3, :cond_18

    const v5, -0xa4ab

    if-eq v3, v5, :cond_18

    invoke-static {v3}, Lcom/miku/tc/CallLogController;->isRed(I)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 539
    :cond_18
    goto :goto_8

    .line 543
    :cond_19
    move v1, v9

    :goto_8
    iput-boolean v1, v8, Lcom/miku/tc/CallLogController$CallRowRefs;->fallbackMissed:Z

    .line 546
    nop

    .line 547
    nop

    .line 548
    invoke-static {v12, v13}, Lcom/miku/tc/CallLogController;->formatCallDate(J)Ljava/lang/String;

    move-result-object v3

    .line 549
    nop

    .line 550
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_22

    .line 551
    sget-object v5, Lcom/miku/tc/CallLogController;->PAT_SPLIT_DOT:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v0

    .line 552
    move v5, v9

    move-object v6, v11

    move-object/from16 v17, v6

    move-object/from16 v16, v15

    :goto_9
    array-length v9, v0

    if-ge v5, v9, :cond_21

    .line 553
    aget-object v9, v0, v5

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 554
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v18

    if-nez v18, :cond_1f

    move-object/from16 p1, v0

    sget-object v0, Lcom/miku/tc/CallLogController;->PAT_COUNT_ONLY:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1a

    move/from16 v18, v1

    goto :goto_c

    .line 555
    :cond_1a
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 556
    move/from16 v18, v1

    const-string v1, "spam"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "scam"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "fraud"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "harass"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_b

    .line 558
    :cond_1b
    sget-object v1, Lcom/miku/tc/CallLogController;->PAT_DATE_TOK:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1d

    sget-object v1, Lcom/miku/tc/CallLogController;->PAT_TIME_TOK:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_a

    .line 560
    :cond_1c
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 561
    move-object/from16 v16, v9

    goto :goto_c

    .line 559
    :cond_1d
    :goto_a
    move-object v6, v9

    goto :goto_c

    .line 557
    :cond_1e
    :goto_b
    move-object/from16 v17, v9

    goto :goto_c

    .line 554
    :cond_1f
    move-object/from16 p1, v0

    move/from16 v18, v1

    .line 552
    :cond_20
    :goto_c
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p1

    move/from16 v1, v18

    const/4 v9, 0x0

    goto :goto_9

    :cond_21
    move/from16 v18, v1

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    goto :goto_d

    .line 550
    :cond_22
    move/from16 v18, v1

    move-object v1, v11

    move-object v6, v1

    move-object v0, v15

    .line 565
    :goto_d
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_23

    move-object v9, v6

    goto :goto_e

    :cond_23
    move-object v9, v3

    .line 568
    :goto_e
    invoke-static {v8, v4, v15, v12, v13}, Lcom/miku/tc/CallLogController;->getMetaTagged(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;Ljava/lang/String;J)I

    move-result v3

    .line 569
    and-int/lit16 v6, v3, 0xff

    .line 570
    const/16 v12, 0x8

    ushr-int/2addr v3, v12

    const v5, 0xffff

    and-int/2addr v5, v3

    .line 571
    iget-object v3, v8, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz v3, :cond_24

    .line 572
    iget-object v3, v8, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const v15, 0x5f4d4bb1

    invoke-virtual {v3, v15, v13}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 575
    :cond_24
    iget-object v3, v8, Lcom/miku/tc/CallLogController$CallRowRefs;->nameTv:Landroid/widget/TextView;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 576
    move-object v3, v8

    move/from16 v8, v18

    invoke-static/range {v3 .. v8}, Lcom/miku/tc/CallLogController;->applyRowState(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;IIZZ)V

    .line 578
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_f

    :cond_25
    move-object v11, v0

    .line 579
    :goto_f
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 580
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_10

    .line 582
    :cond_26
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eq v0, v12, :cond_27

    .line 583
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 586
    :cond_27
    :goto_10
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    .line 587
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 588
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_11

    .line 589
    :cond_28
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eq v0, v12, :cond_29

    .line 590
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 593
    :cond_29
    :goto_11
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->timeTv:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 596
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 597
    iget-object v1, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz v1, :cond_2a

    iget-object v1, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v0, v0, -0x2

    if-ge v1, v0, :cond_2a

    .line 598
    iget-object v0, v3, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 599
    if-eqz v10, :cond_2a

    invoke-virtual {v10}, Landroid/view/View;->bringToFront()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_12

    .line 601
    :catchall_3
    move-exception v0

    :cond_2a
    :goto_12
    nop

    .line 602
    return-void
.end method

.method private static createOverlay(Landroid/view/ViewGroup;Landroid/content/Context;II)Lcom/miku/tc/CallLogController$CallRowRefs;
    .locals 17

    .line 605
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p3

    new-instance v4, Lcom/miku/tc/CallLogController$CallRowRefs;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Lcom/miku/tc/CallLogController$CallRowRefs;-><init>(Lcom/miku/tc/CallLogController-IA;)V

    .line 606
    invoke-static {v2}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v5

    .line 607
    const v0, 0x26ffffff

    const/high16 v6, 0x18000000

    if-eqz v5, :cond_0

    move v7, v0

    goto :goto_0

    :cond_0
    move v7, v6

    .line 608
    :goto_0
    const/high16 v8, 0x432b0000    # 171.0f

    invoke-static {v2, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    .line 609
    new-instance v9, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;

    invoke-direct {v9, v8, v3, v7}, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;-><init>(III)V

    .line 611
    const/4 v7, -0x1

    :try_start_0
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    .line 612
    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move v0, v6

    :goto_1
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {v8, v0, v9, v6}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 611
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 618
    goto :goto_2

    .line 616
    :catchall_0
    move-exception v0

    .line 617
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 619
    :goto_2
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 620
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 621
    const/16 v8, 0x10

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 622
    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 624
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 625
    const/high16 v11, 0x42220000    # 40.5f

    invoke-static {v2, v11}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v10, v9, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 626
    const/16 v11, 0x1f4

    invoke-static {v11}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 627
    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 628
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 629
    const v11, -0xe0e0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 630
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 635
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 636
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 638
    new-instance v13, Landroid/widget/ImageView;

    invoke-direct {v13, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 639
    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v2, v14}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v14

    .line 640
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 641
    const/high16 v14, 0x41900000    # 18.0f

    invoke-static {v2, v14}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v14

    iput v14, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 642
    invoke-virtual {v11, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    new-instance v14, Landroid/widget/ImageView;

    invoke-direct {v14, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 645
    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v14, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 646
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 649
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v2, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    iput v8, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 650
    const/16 v8, 0x8

    invoke-virtual {v14, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 651
    invoke-virtual {v11, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    new-instance v15, Landroid/widget/ImageView;

    invoke-direct {v15, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 654
    new-instance v6, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;

    if-eqz v5, :cond_2

    const/high16 v5, -0x1000000

    goto :goto_3

    :cond_2
    const/4 v5, -0x1

    :goto_3
    const v9, -0x7f7f80

    invoke-direct {v6, v2, v9, v5}, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;-><init>(Landroid/content/Context;II)V

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 655
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 658
    invoke-static {v2, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 659
    invoke-virtual {v15, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 660
    invoke-virtual {v11, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 663
    const/high16 v6, 0x42060000    # 33.5f

    invoke-static {v2, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 664
    const/16 v6, 0x190

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 665
    const v7, -0x6a6a6b

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 666
    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 667
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 668
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 673
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 674
    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 675
    move/from16 v16, v6

    const/16 v6, 0x10

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 676
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 677
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 679
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v6, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 682
    const/4 v9, 0x2

    invoke-static {v2, v9}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 683
    invoke-virtual {v0, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 686
    const/high16 v9, 0x41f80000    # 31.0f

    invoke-static {v2, v9}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    const/4 v11, 0x0

    invoke-virtual {v6, v11, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 687
    invoke-static/range {v16 .. v16}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 688
    const v9, -0x1181de

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 689
    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 690
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 691
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 695
    const/16 v8, 0xa

    invoke-static {v2, v8}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v8

    move/from16 v11, p2

    const/4 v12, 0x0

    invoke-virtual {v0, v11, v12, v8, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 696
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 700
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 701
    const/high16 v8, 0x42000000    # 32.0f

    invoke-static {v2, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v0, v12, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 702
    invoke-static/range {v16 .. v16}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 703
    const v8, -0x6d6d6e

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 704
    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 705
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 708
    const/high16 v9, 0x42f80000    # 124.0f

    invoke-static {v2, v9}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v2, v3

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 709
    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 711
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v2, v9, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 715
    iput-object v7, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    .line 716
    iput-object v10, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->nameTv:Landroid/widget/TextView;

    .line 717
    iput-object v13, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    .line 718
    iput-object v14, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->voBadge:Landroid/widget/ImageView;

    .line 719
    iput-object v15, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/ImageView;

    .line 720
    iput-object v5, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    .line 721
    iput-object v6, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    .line 722
    iput-object v0, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->timeTv:Landroid/widget/TextView;

    .line 723
    return-object v4
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 4

    .line 210
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sLoading:Z

    if-eqz v0, :cond_0

    return-void

    .line 211
    :cond_0
    sget-object v0, Lcom/miku/tc/CallLogController;->sMetaMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/miku/tc/CallLogController;->sLastLoadMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    return-void

    .line 212
    :cond_1
    const-string v0, "android.permission.READ_CALL_LOG"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 213
    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/CallLogController;->sLoading:Z

    .line 214
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 215
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/miku/tc/CallLogController$1;

    invoke-direct {v1, p0}, Lcom/miku/tc/CallLogController$1;-><init>(Landroid/content/Context;)V

    const-string p0, "MikuCallLogBulk"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 220
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 221
    return-void
.end method

.method private static formatCallDate(J)Ljava/lang/String;
    .locals 6

    .line 366
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 367
    :cond_0
    const-wide v0, 0xe8d4a51000L

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    .line 368
    :cond_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 369
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 370
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 371
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 372
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 373
    if-ne v3, v5, :cond_2

    if-ne v0, v1, :cond_2

    .line 374
    sget-object v0, Lcom/miku/tc/CallLogController;->FMT_TIME:Ljava/text/SimpleDateFormat;

    monitor-enter v0

    .line 375
    :try_start_0
    sget-object v1, Lcom/miku/tc/CallLogController;->FMT_TIME:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 376
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 378
    :cond_2
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 379
    const/4 v3, -0x1

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->add(II)V

    .line 380
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v2, v5, :cond_3

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 381
    const-string p0, "Yesterday"

    return-object p0

    .line 383
    :cond_3
    sget-object v0, Lcom/miku/tc/CallLogController;->FMT_DATE:Ljava/text/SimpleDateFormat;

    monitor-enter v0

    .line 384
    :try_start_1
    sget-object v1, Lcom/miku/tc/CallLogController;->FMT_DATE:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 385
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method

.method static getFeatures(Landroid/content/Context;Ljava/lang/String;J)I
    .locals 1

    .line 166
    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2, p3}, Lcom/miku/tc/CallLogController;->getMetaTagged(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;Ljava/lang/String;J)I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static getMetaTagged(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;Ljava/lang/String;J)I
    .locals 5

    .line 194
    invoke-static {p2}, Lcom/miku/tc/CallLogController;->normalizeNumberKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 195
    const v0, 0x5f4d4bb0

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 201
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

    .line 202
    if-eqz p0, :cond_1

    iget-object v2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz v2, :cond_1

    .line 203
    iget-object p0, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 205
    :cond_1
    invoke-static {p1}, Lcom/miku/tc/CallLogController;->ensureLoaded(Landroid/content/Context;)V

    .line 206
    sget-object p0, Lcom/miku/tc/CallLogController;->sMetaMap:Ljava/util/Map;

    invoke-static {p0, p2, p3, p4}, Lcom/miku/tc/CallLogController;->lookupMeta(Ljava/util/Map;Ljava/lang/String;J)I

    move-result p0

    return p0

    .line 196
    :cond_2
    :goto_0
    if-eqz p0, :cond_3

    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 197
    iget-object p0, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 199
    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static hideOnce(Landroid/view/View;)V
    .locals 2

    .line 735
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 736
    :cond_0
    return-void
.end method

.method private static isBlue(I)Z
    .locals 2

    .line 755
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

    .line 751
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

    .line 97
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    return v0
.end method

.method private static isRed(I)Z
    .locals 2

    .line 747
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

.method private static lookupMeta(Ljava/util/Map;Ljava/lang/String;J)I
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

    .line 183
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    const-wide/32 v1, 0xea60

    div-long/2addr p2, v1

    .line 185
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

    .line 186
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 187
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

    .line 188
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 189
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

    .line 190
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_3
    return v0

    .line 183
    :cond_4
    :goto_0
    return v0
.end method

.method static markCallIconColor(Landroid/widget/ImageView;I)V
    .locals 1

    .line 389
    if-eqz p0, :cond_0

    const v0, 0x5f4d4ba6    # 1.47931E19f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 390
    :cond_0
    return-void
.end method

.method private static normalizeNumberKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 170
    const-string v0, ""

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 171
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 172
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 173
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 174
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 175
    const/16 v5, 0x30

    if-lt v4, v5, :cond_1

    const/16 v5, 0x39

    if-gt v4, v5, :cond_1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 173
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 177
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    .line 178
    if-nez p0, :cond_3

    return-object v0

    .line 179
    :cond_3
    const/16 v0, 0xa

    if-le p0, v0, :cond_4

    sub-int/2addr p0, v0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0

    .line 170
    :cond_5
    :goto_2
    return-object v0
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

    .line 101
    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 102
    :cond_0
    sget-object v0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    if-ne p1, v0, :cond_3

    .line 103
    sget-boolean p0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    if-eqz p0, :cond_1

    sget-object p1, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    if-eqz p0, :cond_2

    sget-object p1, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    :cond_2
    :goto_0
    return-object p1

    .line 106
    :cond_3
    if-eqz p0, :cond_6

    .line 107
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/CallLogController;->sModelRef:Ljava/lang/ref/WeakReference;

    .line 108
    sget-object v0, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    if-nez v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    .line 109
    :cond_4
    sget-object v0, Lcom/miku/tc/CallLogController;->sFieldB0Filter:Ljava/lang/reflect/Field;

    if-nez v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "b"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFieldB0Filter:Ljava/lang/reflect/Field;

    .line 110
    :cond_5
    sget-object v0, Lcom/miku/tc/CallLogController;->sFieldB0Filter:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 111
    if-eqz p0, :cond_6

    const-string v0, "NONE"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 112
    return-object p1

    .line 115
    :cond_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 117
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 118
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_c

    .line 119
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 120
    if-nez v3, :cond_7

    goto :goto_2

    .line 121
    :cond_7
    sget-object v4, Lcom/miku/tc/CallLogController;->sFieldItemEvent:Ljava/lang/reflect/Field;

    if-nez v4, :cond_8

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "a"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Lcom/miku/tc/CallLogController;->sFieldItemEvent:Ljava/lang/reflect/Field;

    .line 122
    :cond_8
    sget-object v4, Lcom/miku/tc/CallLogController;->sFieldItemEvent:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 123
    if-nez v4, :cond_9

    goto :goto_2

    .line 124
    :cond_9
    sget-object v5, Lcom/miku/tc/CallLogController;->sFieldEventType:Ljava/lang/reflect/Field;

    if-nez v5, :cond_a

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "t"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    sput-object v5, Lcom/miku/tc/CallLogController;->sFieldEventType:Ljava/lang/reflect/Field;

    .line 125
    :cond_a
    sget-object v5, Lcom/miku/tc/CallLogController;->sFieldEventType:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_b

    .line 126
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    :cond_b
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 130
    :cond_c
    sget-boolean v1, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    if-eqz v1, :cond_e

    sget-object v1, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    if-eqz v1, :cond_e

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v1, v2, :cond_e

    sget-object v1, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v1, v2, :cond_e

    .line 131
    sget-object p0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    if-eqz p0, :cond_d

    sget-object v0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    :cond_d
    return-object v0

    .line 133
    :cond_e
    sput-object p0, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    .line 134
    sput-object v0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    .line 135
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 136
    sget-boolean p1, Lcom/miku/tc/CallLogController;->sMissedOnly:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_f

    move-object p0, v0

    :cond_f
    return-object p0

    .line 137
    :catchall_0
    move-exception p0

    .line 138
    return-object p1
.end method

.method private static resolveItemFields(Ljava/lang/Object;)V
    .locals 1

    .line 426
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sItemFieldsResolved:Z

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_1

    .line 427
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/CallLogController;->sItemFieldsResolved:Z

    .line 429
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 430
    const-string v0, "d"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFldTitle:Ljava/lang/reflect/Field;

    .line 431
    const-string v0, "e"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFldSearchKey:Ljava/lang/reflect/Field;

    .line 432
    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFldNormNumber:Ljava/lang/reflect/Field;

    .line 433
    const-string v0, "k"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Lcom/miku/tc/CallLogController;->sFldTs:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 434
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 435
    return-void

    .line 426
    :cond_1
    :goto_1
    return-void
.end method

.method private static runBulkQuery(Landroid/content/Context;)V
    .locals 11

    .line 224
    new-instance v1, Ljava/util/HashMap;

    const/16 v0, 0x400

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 225
    nop

    .line 227
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    const-string p0, "number"

    const-string v0, "date"

    const-string v6, "features"

    const-string v7, "type"

    filled-new-array {p0, v0, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v9, "date DESC"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 234
    move p0, v2

    .line 235
    :goto_0
    if-eqz v3, :cond_6

    const/16 v0, 0x7d0

    if-ge p0, v0, :cond_6

    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 236
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->normalizeNumberKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 237
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 238
    const/4 v4, 0x1

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    const-wide/32 v7, 0xea60

    div-long/2addr v5, v7

    .line 239
    const/4 v7, 0x2

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 240
    const/4 v9, 0x3

    invoke-interface {v3, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 241
    and-int/lit8 v10, v8, 0x4

    if-eqz v10, :cond_0

    goto :goto_1

    :cond_0
    move v4, v2

    .line 242
    :goto_1
    and-int/lit8 v10, v8, 0x8

    if-eqz v10, :cond_1

    goto :goto_2

    :cond_1
    move v7, v2

    :goto_2
    or-int/2addr v4, v7

    .line 243
    and-int/lit8 v7, v8, 0x40

    if-eqz v7, :cond_2

    const/4 v7, 0x4

    goto :goto_3

    :cond_2
    move v7, v2

    :goto_3
    or-int/2addr v4, v7

    .line 244
    const/high16 v7, 0x1000000

    and-int/2addr v7, v8

    const/16 v8, 0x8

    if-eqz v7, :cond_3

    move v7, v8

    goto :goto_4

    :cond_3
    move v7, v2

    :goto_4
    or-int/2addr v4, v7

    .line 245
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

    .line 246
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 247
    if-nez v5, :cond_4

    .line 248
    const v5, 0xffff

    and-int/2addr v5, v9

    shl-int/2addr v5, v8

    or-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 251
    :cond_4
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    and-int/lit16 v6, v6, -0x100

    .line 252
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v5, v6

    or-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 255
    :cond_5
    :goto_5
    add-int/lit8 p0, p0, 0x1

    .line 256
    goto/16 :goto_0

    .line 259
    :cond_6
    if-eqz v3, :cond_7

    .line 260
    :goto_6
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_7

    .line 257
    :catchall_1
    move-exception v0

    .line 259
    if-eqz v3, :cond_7

    .line 260
    goto :goto_6

    .line 263
    :cond_7
    :goto_7
    sput-object v1, Lcom/miku/tc/CallLogController;->sMetaMap:Ljava/util/Map;

    .line 264
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/miku/tc/CallLogController;->sLastLoadMs:J

    .line 265
    sput-boolean v2, Lcom/miku/tc/CallLogController;->sLoading:Z

    .line 266
    sget-object p0, Lcom/miku/tc/CallLogController;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v0, Lcom/miku/tc/CallLogController$2;

    invoke-direct {v0}, Lcom/miku/tc/CallLogController$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 272
    return-void
.end method

.method private static setConstraintVertCenter(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 3

    .line 728
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 729
    const-string v1, "topToTop"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 730
    const-string v1, "bottomToBottom"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 731
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 732
    return-void
.end method

.method static setMissedOnly(Z)V
    .locals 6

    .line 143
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    if-ne v0, p0, :cond_0

    return-void

    .line 144
    :cond_0
    sput-boolean p0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    .line 145
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 147
    :try_start_0
    sget-object v1, Lcom/miku/tc/CallLogController;->sModelRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/miku/tc/CallLogController;->sModelRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 148
    :goto_0
    if-eqz p0, :cond_2

    sget-object p0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    goto :goto_1

    :cond_2
    sget-object p0, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    .line 149
    :goto_1
    if-eqz v1, :cond_3

    sget-object v2, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_3

    if-eqz p0, :cond_3

    .line 150
    sget-object v2, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 152
    :catchall_0
    move-exception p0

    :cond_3
    :goto_2
    nop

    .line 154
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getHistoryList()Landroid/view/ViewGroup;

    move-result-object p0

    .line 155
    if-nez p0, :cond_4

    return-void

    .line 157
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

    .line 158
    if-eqz v1, :cond_5

    .line 159
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "notifyDataSetChanged"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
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

    .line 162
    :catchall_1
    move-exception p0

    :goto_3
    nop

    .line 163
    return-void
.end method

.method static styleInfoButton(Landroid/widget/ImageView;)V
    .locals 9

    .line 393
    if-nez p0, :cond_0

    return-void

    .line 394
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 395
    invoke-static {v0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v1

    .line 396
    if-eqz v1, :cond_1

    const v2, -0x747475

    goto :goto_0

    :cond_1
    const v2, -0x94918b

    .line 397
    :goto_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-virtual {p0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 398
    :cond_2
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    instance-of v3, v3, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;

    const v5, 0x5f4d4ba4

    if-eqz v3, :cond_3

    .line 399
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v5}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 400
    :cond_3
    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 401
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 402
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 403
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 404
    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 405
    new-instance v6, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;

    invoke-direct {v6, v0, v2}, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 407
    const/high16 v6, 0x42800000    # 64.0f

    invoke-static {v0, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v0

    .line 408
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 409
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 410
    const/4 v8, -0x1

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 411
    new-instance v8, Landroid/graphics/drawable/LayerDrawable;

    new-array v7, v7, [Landroid/graphics/drawable/Drawable;

    aput-object v6, v7, v4

    invoke-direct {v8, v7}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 412
    const/16 v6, 0x11

    invoke-virtual {v8, v4, v6}, Landroid/graphics/drawable/LayerDrawable;->setLayerGravity(II)V

    .line 413
    invoke-virtual {v8, v4, v0, v0}, Landroid/graphics/drawable/LayerDrawable;->setLayerSize(III)V

    .line 414
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    .line 415
    if-eqz v1, :cond_4

    const v1, 0x1affffff

    goto :goto_1

    :cond_4
    const/high16 v1, 0x12000000

    :goto_1
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-direct {v4, v1, v3, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 419
    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v4, v0}, Landroid/graphics/drawable/RippleDrawable;->setRadius(I)V

    .line 420
    invoke-virtual {p0, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 421
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v5, v0}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 423
    :cond_5
    return-void
.end method
