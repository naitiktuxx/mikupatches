.class final Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;
.super Landroid/widget/FrameLayout;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NativeHeaderView"
.end annotation


# instance fields
.field private activeTab:I

.field private final activity:Landroid/app/Activity;

.field private final allLabel:Landroid/widget/TextView;

.field private countTick:I

.field private final countTv:Landroid/widget/TextView;

.field private displayP:F

.field private final filterMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

.field private final filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

.field private final filterThumb:Landroid/view/View;

.field private lastCollapse:F

.field private lastCount:I

.field private lastFrameNs:J

.field private lastTitleH:I

.field private final missedLabel:Landroid/widget/TextView;

.field private missedSelected:Z

.field private final moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

.field private final moreMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

.field private pillProgress:F

.field private final searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

.field private final searchMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

.field private segDownRawX:F

.field private segDragging:Z

.field private segSwitchedDuringDrag:Z

.field private final thumbPosSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final thumbScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private thumbShiftPx:I

.field private final titleTv:Landroid/widget/TextView;

.field private final touchSlop:I


# direct methods
.method static bridge synthetic -$$Nest$fgetactiveTab(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)I
    .locals 0

    iget p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activeTab:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetfilterMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfilterPill(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfilterThumb(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterThumb:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmissedSelected(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedSelected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmoreBtn(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmoreMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchBtn(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsegDownRawX(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)F
    .locals 0

    iget p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->segDownRawX:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->segDragging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbPosSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettouchSlop(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)I
    .locals 0

    iget p0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->touchSlop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputsegDownRawX(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;F)V
    .locals 0

    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->segDownRawX:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->segDragging:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsegSwitchedDuringDrag(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->segSwitchedDuringDrag:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyThumbVisual(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->applyThumbVisual(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenMoreMenu(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->openMoreMenu()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchCallsFilter(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->switchCallsFilter(Z)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .locals 25

    .line 69
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v9, p2

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 55
    const/4 v10, -0x1

    iput v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activeTab:I

    .line 56
    iput v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCount:I

    .line 58
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCollapse:F

    .line 59
    iput v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastTitleH:I

    .line 60
    iput v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    .line 70
    iput-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    .line 71
    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setClipChildren(Z)V

    .line 72
    invoke-virtual {v0, v11}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setClipToPadding(Z)V

    .line 74
    invoke-static {v2}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v12

    .line 75
    if-eqz v12, :cond_0

    const v1, -0xc0c0d

    goto :goto_0

    :cond_0
    const v1, -0xebe9e6

    .line 76
    :goto_0
    if-eqz v12, :cond_1

    const v3, -0x19000001

    goto :goto_1

    :cond_1
    const/high16 v3, -0x1a000000

    :goto_1
    move v13, v3

    .line 77
    if-eqz v12, :cond_2

    const v3, -0x6d6d6e

    goto :goto_2

    :cond_2
    const v3, -0xa39c90

    .line 78
    :goto_2
    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v4

    iput v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->touchSlop:I

    .line 80
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    .line 81
    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    const/16 v4, 0x2bc

    invoke-static {v4}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 83
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    const/high16 v4, 0x42a40000    # 82.0f

    invoke-static {v2, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 84
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    const v4, -0x435c28f6    # -0.02f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 85
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    const/4 v14, 0x1

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 86
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 87
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    .line 90
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    const/16 v3, 0x190

    invoke-static {v3}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 92
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    const/high16 v3, 0x41e80000    # 29.0f

    invoke-static {v2, v3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v11, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 93
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 94
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    const/16 v15, 0x8

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 95
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    const/high16 v1, 0x42c80000    # 100.0f

    invoke-static {v2, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v1

    .line 99
    const/high16 v3, 0x439c0000    # 312.0f

    invoke-static {v2, v3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    .line 100
    new-instance v4, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    int-to-float v5, v1

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v8, v5, v16

    invoke-direct {v4, v2, v9, v11, v8}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    iput-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    .line 101
    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSurface(I)V

    .line 102
    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move v6, v1

    new-instance v1, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    move v7, v6

    const/high16 v6, 0x42c80000    # 100.0f

    move/from16 v17, v7

    const/high16 v7, 0x43fa0000    # 500.0f

    move/from16 v18, v3

    const/4 v3, 0x1

    move-object/from16 v19, v4

    const v4, 0x3e19999a    # 0.15f

    move/from16 v20, v5

    const v5, 0x3e19999a    # 0.15f

    move/from16 v10, v17

    move/from16 v11, v18

    move-object/from16 v14, v19

    invoke-direct/range {v1 .. v8}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;-><init>(Landroid/content/Context;ZFFFFF)V

    invoke-virtual {v14, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSpotlight(Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;)V

    .line 104
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterThumb:Landroid/view/View;

    .line 105
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 107
    if-eqz v12, :cond_3

    const v3, 0x33ffffff

    goto :goto_3

    :cond_3
    const v3, -0x4d000001

    :goto_3
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 108
    invoke-static {v2, v15}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v3

    sub-int v3, v10, v3

    int-to-float v3, v3

    mul-float v3, v3, v16

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 109
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterThumb:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 110
    const/4 v12, 0x4

    invoke-static {v2, v12}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 111
    mul-int/lit8 v3, v1, 0x2

    sub-int v4, v11, v3

    const/4 v14, 0x2

    div-int/2addr v4, v14

    .line 112
    iput v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbShiftPx:I

    .line 113
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    sub-int v3, v10, v3

    const v6, 0x800013

    invoke-direct {v5, v4, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 114
    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 115
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iget-object v7, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterThumb:Landroid/view/View;

    invoke-virtual {v3, v7, v5}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    const-string v3, "All"

    const/4 v5, 0x1

    invoke-direct {v0, v2, v3, v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->makeSegLabel(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->allLabel:Landroid/widget/TextView;

    .line 118
    const-string v3, "Missed"

    const/4 v5, 0x0

    invoke-direct {v0, v2, v3, v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->makeSegLabel(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedLabel:Landroid/widget/TextView;

    .line 119
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 120
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 121
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800015

    invoke-direct {v6, v4, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 122
    iput v1, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 123
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->allLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v6}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    new-instance v19, Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 129
    const v1, 0x3ecccccd    # 0.4f

    invoke-static {v1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v21

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v22

    new-instance v1, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$1;

    invoke-direct {v1, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$1;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    const/16 v20, 0x0

    const v23, 0x3a83126f    # 0.001f

    move-object/from16 v24, v1

    invoke-direct/range {v19 .. v24}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    move-object/from16 v1, v19

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbPosSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 133
    new-instance v19, Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 134
    const/high16 v1, 0x3e800000    # 0.25f

    invoke-static {v1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v21

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v22

    new-instance v1, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$2;

    invoke-direct {v1, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$2;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    const/high16 v20, 0x3f800000    # 1.0f

    move-object/from16 v24, v1

    invoke-direct/range {v19 .. v24}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    move-object/from16 v1, v19

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 142
    new-instance v1, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;

    invoke-direct {v4, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 148
    new-instance v1, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;

    invoke-direct {v1, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    .line 213
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v3, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 214
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->allLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 215
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 216
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    const/4 v5, 0x1

    invoke-direct {v1, v2, v9, v5, v8}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    .line 220
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v1, v12}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSurface(I)V

    .line 221
    iget-object v11, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v1, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    const/high16 v6, 0x42c80000    # 100.0f

    const/high16 v7, 0x43fa0000    # 500.0f

    const/4 v3, 0x1

    const v4, 0x3e19999a    # 0.15f

    const v5, 0x3e19999a    # 0.15f

    invoke-direct/range {v1 .. v8}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;-><init>(Landroid/content/Context;ZFFFFF)V

    invoke-virtual {v11, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSpotlight(Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;)V

    .line 223
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 224
    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;

    const/4 v5, 0x0

    invoke-direct {v3, v5, v13}, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 225
    const/high16 v3, 0x42380000    # 46.0f

    invoke-static {v2, v3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v11

    .line 226
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v15, 0x11

    invoke-direct {v4, v11, v11, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v1, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClickable(Z)V

    .line 228
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;

    invoke-direct {v3, v0, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    new-instance v1, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;

    invoke-direct {v4, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 237
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;

    invoke-direct {v3, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    invoke-virtual {v1, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 247
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    const/4 v5, 0x1

    invoke-direct {v1, v2, v9, v5, v8}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    .line 251
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v1, v12}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSurface(I)V

    .line 252
    iget-object v9, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v1, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    const/4 v3, 0x1

    const v4, 0x3e19999a    # 0.15f

    const v5, 0x3e19999a    # 0.15f

    invoke-direct/range {v1 .. v8}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;-><init>(Landroid/content/Context;ZFFFFF)V

    invoke-virtual {v9, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSpotlight(Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;)V

    .line 254
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 255
    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;

    const/4 v5, 0x1

    invoke-direct {v3, v5, v13}, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 256
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v11, v11, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v1, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {v1}, Lcom/miku/tc/GlassPopupMenu;->setHeaderMoreAnchor(Landroid/view/View;)V

    .line 258
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClickable(Z)V

    .line 259
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$8;

    invoke-direct {v3, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$8;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    invoke-virtual {v1, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    new-instance v1, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$9;

    invoke-direct {v4, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$9;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    iput-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 271
    new-array v1, v14, [F

    .line 272
    const/4 v5, 0x1

    new-array v2, v5, [Z

    .line 273
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;

    invoke-direct {v4, v0, v1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;[F[Z)V

    invoke-virtual {v3, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 302
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    invoke-direct {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->layoutHeaderControls()V

    .line 305
    return-void
.end method

.method private applyThumbVisual(F)V
    .locals 4

    .line 357
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 358
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->pillProgress:F

    .line 359
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterThumb:Landroid/view/View;

    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbShiftPx:I

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 360
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->allLabel:Landroid/widget/TextView;

    const v1, -0xb0b0c

    const v2, -0x2f2f2c

    invoke-static {v1, v2, p1}, Lcom/miku/tc/HeaderAndDockViews;->-$$Nest$smblendColor(IIF)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 361
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedLabel:Landroid/widget/TextView;

    invoke-static {v2, v1, p1}, Lcom/miku/tc/HeaderAndDockViews;->-$$Nest$smblendColor(IIF)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 362
    return-void
.end method

.method private layoutHeaderControls()V
    .locals 8

    .line 327
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v0

    .line 328
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-static {v1, v2}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v1

    .line 329
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const v4, 0x442d4000    # 693.0f

    invoke-static {v3, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    div-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    .line 330
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const v6, 0x444cc000    # 819.0f

    invoke-static {v5, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v5, v4

    .line 331
    iget-object v4, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v6, 0x439c0000    # 312.0f

    invoke-static {v4, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    .line 332
    sub-int v4, v3, v4

    iget-object v6, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v7, 0x41e00000    # 28.0f

    invoke-static {v6, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr v4, v6

    .line 334
    iget-object v6, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v6}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 335
    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 336
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v3, v6}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 339
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 340
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v5, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 343
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 344
    iget-object v4, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v4, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v3, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    .line 347
    iget-object v4, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 348
    iput v3, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v1, v5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 349
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 352
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v1, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    invoke-static {v3, v2}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 353
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    return-void
.end method

.method private makeSegLabel(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 1

    .line 316
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 317
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 319
    const/16 p2, 0x1f4

    invoke-static {p2}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 320
    const/high16 p2, 0x42040000    # 33.0f

    invoke-static {p1, p2}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 321
    if-eqz p3, :cond_0

    const p1, -0xb0b0c

    goto :goto_0

    :cond_0
    const p1, -0x2f2f2c

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 322
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 323
    return-object v0
.end method

.method private openMoreMenu()V
    .locals 3

    .line 308
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activeTab:I

    .line 311
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    .line 308
    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 309
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {v1, v0}, Lcom/miku/tc/GlassPopupMenu;->triggerContactsMoreMenu(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_0

    .line 311
    :cond_0
    const/4 v0, 0x0

    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {v1, v0, v2}, Lcom/miku/tc/GlassPopupMenu;->triggerCallsMoreMenu(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 313
    :goto_0
    return-void
.end method

.method private switchCallsFilter(Z)V
    .locals 3

    .line 365
    iget-boolean v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedSelected:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 366
    :cond_0
    iput-boolean p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->missedSelected:Z

    .line 367
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbPosSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v1, 0x3ecccccd    # 0.4f

    const v2, 0x3dcccccd    # 0.1f

    invoke-virtual {v0, v1, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 368
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->thumbPosSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-eqz p1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 370
    new-instance v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$11;

    invoke-direct {v0, p0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$11;-><init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    invoke-virtual {p0, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->post(Ljava/lang/Runnable;)Z

    .line 373
    return-void
.end method

.method private updateContactsCount(Landroid/view/ViewGroup;)V
    .locals 4

    .line 495
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getAdapter"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 496
    if-eqz p1, :cond_0

    .line 497
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getItemCount"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 498
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCount:I

    if-eq p1, v0, :cond_0

    if-lez p1, :cond_0

    .line 499
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCount:I

    .line 500
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " contacts"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    const/4 p1, 0x1

    invoke-static {p1}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 504
    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    .line 505
    return-void
.end method


# virtual methods
.method animateTabTransition(FF)V
    .locals 4

    .line 413
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 414
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    mul-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 415
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 416
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v1, 0xc8

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    sget-object v3, Lcom/miku/tc/UiTheme;->TAB_IN_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p2, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 417
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_0

    .line 418
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 419
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 420
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lcom/miku/tc/UiTheme;->TAB_IN_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 422
    :cond_0
    return-void
.end method

.method invalidateGlass()V
    .locals 1

    .line 508
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 509
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->searchBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 510
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->moreBtn:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 511
    return-void
.end method

.method setSwipeAlpha(F)V
    .locals 2

    .line 407
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activeTab:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 408
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 409
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getAlpha()F

    move-result v0

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ba3d70a    # 0.005f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setAlpha(F)V

    .line 410
    :cond_1
    return-void
.end method

.method setTab(I)V
    .locals 6

    .line 376
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activeTab:I

    if-ne v0, p1, :cond_0

    return-void

    .line 377
    :cond_0
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activeTab:I

    .line 378
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setTranslationX(F)V

    .line 379
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 380
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 381
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 382
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 383
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setScaleX(F)V

    .line 384
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setScaleY(F)V

    .line 385
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 386
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 387
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 388
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    const/4 v3, 0x2

    if-ne p1, v3, :cond_1

    move v4, v0

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 389
    const/4 v1, 0x1

    const/16 v4, 0x8

    if-ne p1, v1, :cond_2

    .line 390
    invoke-virtual {p0, v4}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setVisibility(I)V

    .line 391
    invoke-virtual {p0, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setAlpha(F)V

    .line 392
    return-void

    .line 394
    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setVisibility(I)V

    .line 395
    invoke-virtual {p0, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setAlpha(F)V

    .line 396
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    if-ne p1, v3, :cond_3

    const-string v2, "Contacts"

    goto :goto_1

    :cond_3
    const-string v2, "Calls"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 397
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    if-ne p1, v3, :cond_4

    move v2, v0

    goto :goto_2

    :cond_4
    move v2, v4

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 398
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->filterPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    if-nez p1, :cond_5

    move v4, v0

    :cond_5
    invoke-virtual {v1, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setVisibility(I)V

    .line 399
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCollapse:F

    .line 400
    const/4 v1, -0x1

    iput v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastTitleH:I

    .line 401
    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    .line 402
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastFrameNs:J

    .line 403
    if-ne p1, v3, :cond_6

    iput v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCount:I

    .line 404
    :cond_6
    return-void
.end method

.method updateForScroll(IFLandroid/view/ViewGroup;)F
    .locals 17

    .line 425
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    return v3

    .line 426
    :cond_0
    const/4 v5, 0x2

    if-ne v1, v5, :cond_2

    if-eqz v2, :cond_2

    iget v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTick:I

    add-int/lit8 v7, v6, 0x1

    iput v7, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTick:I

    rem-int/lit8 v6, v6, 0x18

    if-eqz v6, :cond_1

    iget v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCount:I

    if-gtz v6, :cond_2

    .line 427
    :cond_1
    invoke-direct {v0, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->updateContactsCount(Landroid/view/ViewGroup;)V

    .line 429
    :cond_2
    iget-object v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v7, 0x42ea0000    # 117.0f

    invoke-static {v6, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 430
    div-float v6, p2, v6

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 432
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    .line 433
    iget v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    cmpg-float v10, v10, v3

    if-ltz v10, :cond_5

    iget-wide v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastFrameNs:J

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-nez v10, :cond_3

    goto :goto_0

    .line 436
    :cond_3
    iget-wide v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastFrameNs:J

    sub-long v10, v8, v10

    long-to-float v10, v10

    const v11, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v10, v11

    const v11, 0x3a83126f    # 0.001f

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const v11, 0x3d4ccccd    # 0.05f

    invoke-static {v11, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 437
    iget v11, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    iget v12, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    sub-float v12, v6, v12

    neg-float v10, v10

    float-to-double v13, v10

    const-wide/high16 v15, 0x402d000000000000L    # 14.5

    mul-double/2addr v13, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v10, v13

    sub-float v10, v7, v10

    mul-float/2addr v12, v10

    add-float/2addr v11, v12

    iput v11, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    .line 438
    iget v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    sub-float v10, v6, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x3ac49ba6    # 0.0015f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_4

    .line 439
    iput v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    goto :goto_1

    .line 441
    :cond_4
    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->postInvalidateOnAnimation()V

    goto :goto_1

    .line 434
    :cond_5
    :goto_0
    iput v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    .line 444
    :goto_1
    iput-wide v8, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastFrameNs:J

    .line 445
    iget v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->displayP:F

    .line 446
    iget-object v8, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getHeight()I

    move-result v8

    .line 447
    if-ne v1, v5, :cond_a

    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_a

    .line 448
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v1

    goto :goto_2

    :cond_6
    move v1, v3

    .line 449
    :goto_2
    neg-float v1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float v1, p2, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 450
    iget-object v9, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v10, 0x41e00000    # 28.0f

    invoke-static {v9, v10}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 451
    div-float/2addr v1, v9

    sub-float v1, v7, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 454
    if-eqz v2, :cond_9

    iget-object v9, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v9}, Landroid/widget/TextView;->getHeight()I

    move-result v9

    if-lez v9, :cond_9

    cmpl-float v9, v1, v3

    if-lez v9, :cond_9

    .line 455
    new-array v9, v5, [I

    .line 456
    iget-object v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 457
    aget v9, v9, v4

    int-to-float v9, v9

    iget-object v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/TextView;->getTranslationY()F

    move-result v10

    sub-float/2addr v9, v10

    iget-object v10, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/TextView;->getHeight()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v9, v10

    .line 458
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    const/4 v11, 0x4

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 459
    new-array v5, v5, [I

    .line 460
    const/4 v11, 0x0

    :goto_3
    if-ge v11, v10, :cond_9

    .line 461
    invoke-virtual {v2, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 462
    if-eqz v12, :cond_8

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    if-nez v13, :cond_8

    invoke-virtual {v12}, Landroid/view/View;->getHeight()I

    move-result v13

    if-gtz v13, :cond_7

    goto :goto_4

    .line 463
    :cond_7
    invoke-virtual {v12, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 464
    aget v2, v5, v4

    int-to-float v2, v2

    sub-float/2addr v2, v9

    .line 465
    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {v4, v5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    .line 466
    iget-object v5, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v9, 0x42080000    # 34.0f

    invoke-static {v5, v9}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 467
    sub-float/2addr v2, v4

    div-float/2addr v2, v5

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 468
    cmpg-float v4, v2, v1

    if-gez v4, :cond_9

    move v1, v2

    goto :goto_5

    .line 460
    :cond_8
    :goto_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 472
    :cond_9
    :goto_5
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 473
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->countTv:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    sub-float v1, v7, v1

    mul-float/2addr v4, v1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 475
    :cond_a
    iget v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCollapse:F

    sub-float v1, v6, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3a03126f    # 5.0E-4f

    cmpl-float v1, v1, v2

    if-gez v1, :cond_b

    iget v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastTitleH:I

    if-eq v8, v1, :cond_d

    .line 476
    :cond_b
    iput v6, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastCollapse:F

    .line 477
    iput v8, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->lastTitleH:I

    .line 478
    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v6

    sub-float/2addr v7, v1

    .line 479
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-static {v2, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    .line 480
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v2

    iget-object v9, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    invoke-static {v9, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v2, v4

    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-static {v4, v9}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v2, v4

    int-to-float v2, v2

    .line 481
    if-lez v8, :cond_c

    int-to-float v4, v8

    goto :goto_6

    :cond_c
    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->activity:Landroid/app/Activity;

    const/high16 v8, 0x42980000    # 76.0f

    invoke-static {v4, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    .line 482
    :goto_6
    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    .line 483
    sub-float/2addr v1, v2

    mul-float/2addr v1, v6

    .line 484
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setPivotX(F)V

    .line 485
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setPivotY(F)V

    .line 486
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setScaleX(F)V

    .line 487
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setScaleY(F)V

    .line 488
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 490
    :cond_d
    return v6
.end method
