.class final Lcom/miku/tc/GlassPopupMenu;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;,
        Lcom/miku/tc/GlassPopupMenu$RowHolder;,
        Lcom/miku/tc/GlassPopupMenu$Entry;
    }
.end annotation


# static fields
.field private static sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private static sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

.field private static sActiveCardRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/miku/tc/BlurEngine$BackdropGlassFrame;",
            ">;"
        }
    .end annotation
.end field

.field private static sActiveDismissCb:Ljava/lang/Runnable;

.field private static sActiveHighlight:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

.field private static sActiveHoveredIdx:I

.field private static sActiveOverlayRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static sActivePostTarget:Landroid/view/View;

.field private static sActiveRows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/miku/tc/GlassPopupMenu$RowHolder;",
            ">;"
        }
    .end annotation
.end field

.field private static sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private static sActiveStretching:Z

.field private static sClosing:Z

.field private static sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsActiveCardMotion()Lcom/miku/tc/ColorOsPhysics$TouchMotionController;
    .locals 1

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsActiveStretching(Z)V
    .locals 0

    sput-boolean p0, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyCardTransform(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/GlassPopupMenu;->applyCardTransform(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdismissActive()V
    .locals 0

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissActive()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfireRow(I)V
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/GlassPopupMenu;->fireRow(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhandleCardPointer(Landroid/view/MotionEvent;)V
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/GlassPopupMenu;->handleCardPointer(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvokeContactsToolbarItem(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/miku/tc/GlassPopupMenu;->invokeContactsToolbarItem(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvokeDismissCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/GlassPopupMenu;->invokeDismissCallback(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smreleaseCardFeedback(Landroid/view/MotionEvent;)V
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/GlassPopupMenu;->releaseCardFeedback(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrowIndexAt(FF)I
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/GlassPopupMenu;->rowIndexAt(FF)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 49
    const/4 v0, -0x1

    sput v0, Lcom/miku/tc/GlassPopupMenu;->sActiveHoveredIdx:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addFavoritesMenuItem(Landroid/content/Context;Landroid/view/Menu;)V
    .locals 5

    .line 254
    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 256
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 257
    if-eqz p0, :cond_6

    const-string v0, "com.truecaller.ui.TruecallerInit"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 258
    :cond_1
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, -0x1c1a16

    goto :goto_0

    :cond_2
    const v0, -0xe0dcd7

    .line 259
    :goto_0
    const v1, 0xf4d4b77

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_4

    .line 260
    const-string v2, "Favorites"

    invoke-interface {p1, v3, v1, v3, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 262
    const v2, 0x7f080833

    :try_start_1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 263
    if-eqz v2, :cond_3

    .line 264
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 265
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 266
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 268
    :catchall_0
    move-exception v2

    :cond_3
    :goto_1
    nop

    .line 269
    :try_start_2
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$1;

    invoke-direct {v2, p0}, Lcom/miku/tc/GlassPopupMenu$1;-><init>(Landroid/app/Activity;)V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 276
    :cond_4
    const v1, 0xf4d4b78

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    if-nez v2, :cond_5

    .line 277
    const-string v2, "Profile"

    const/4 v4, 0x1

    invoke-interface {p1, v3, v1, v4, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 278
    new-instance v1, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;

    invoke-direct {v1, v0}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;-><init>(I)V

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 279
    new-instance v0, Lcom/miku/tc/GlassPopupMenu$2;

    invoke-direct {v0, p0}, Lcom/miku/tc/GlassPopupMenu$2;-><init>(Landroid/app/Activity;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 288
    :cond_5
    goto :goto_3

    .line 257
    :cond_6
    :goto_2
    return-void

    .line 286
    :catchall_1
    move-exception p0

    .line 287
    const-string p1, "MikuTCUI"

    const-string v0, "addFavoritesMenuItem failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 289
    :goto_3
    return-void

    .line 254
    :cond_7
    :goto_4
    return-void
.end method

.method private static applyCardTransform(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V
    .locals 6

    .line 111
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v0, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    .line 112
    :goto_0
    sget-object v3, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-eqz v3, :cond_1

    sget-object v3, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v3, v3, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    goto :goto_1

    :cond_1
    move v3, v2

    .line 113
    :goto_1
    sget-object v4, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    if-eqz v4, :cond_2

    .line 114
    sget-object v4, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    invoke-virtual {v4, p0, v0, v1, v3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->applyTo(Landroid/view/View;FFF)V

    goto :goto_2

    .line 116
    :cond_2
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setScaleX(F)V

    .line 117
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setScaleY(F)V

    .line 118
    invoke-virtual {p0, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setAlpha(F)V

    .line 121
    :goto_2
    sget-boolean v4, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    const v5, 0x3ca3d70a    # 0.02f

    if-nez v4, :cond_3

    sget-object v4, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-eqz v4, :cond_4

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v5

    if-lez v2, :cond_4

    sget-boolean v2, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    if-nez v2, :cond_4

    .line 122
    :cond_3
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v4, 0x18

    invoke-static {v2, v4}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setPivotX(F)V

    .line 123
    invoke-virtual {p0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setPivotY(F)V

    .line 125
    :cond_4
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 126
    sget-boolean p0, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    if-eqz p0, :cond_6

    cmpg-float p0, v3, v5

    if-lez p0, :cond_5

    const p0, 0x3d23d70a    # 0.04f

    cmpg-float p0, v0, p0

    if-gtz p0, :cond_6

    .line 127
    :cond_5
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->removeOverlayImmediate()V

    .line 129
    :cond_6
    return-void
.end method

.method private static dismissActive()V
    .locals 3

    .line 93
    sget-boolean v0, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    if-eqz v0, :cond_0

    return-void

    .line 94
    :cond_0
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 95
    :goto_0
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_2

    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    .line 96
    :cond_2
    if-eqz v0, :cond_5

    if-eqz v1, :cond_5

    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-eqz v1, :cond_5

    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-nez v1, :cond_3

    goto :goto_1

    .line 100
    :cond_3
    const/4 v1, 0x1

    sput-boolean v1, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    .line 101
    const/4 v1, -0x1

    sput v1, Lcom/miku/tc/GlassPopupMenu;->sActiveHoveredIdx:I

    .line 102
    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveHighlight:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    if-eqz v1, :cond_4

    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveHighlight:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    invoke-virtual {v1}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->hide()V

    .line 103
    :cond_4
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 104
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v1, 0x3e99999a    # 0.3f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 105
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/high16 v1, 0x3e800000    # 0.25f

    invoke-virtual {v0, v1, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 106
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 107
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 108
    return-void

    .line 97
    :cond_5
    :goto_1
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->removeOverlayImmediate()V

    .line 98
    return-void
.end method

.method static dismissIfShowing()Z
    .locals 1

    .line 63
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 64
    :cond_0
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissActive()V

    .line 65
    const/4 v0, 0x1

    return v0
.end method

.method private static fireRow(I)V
    .locals 2

    .line 171
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveRows:Ljava/util/ArrayList;

    .line 172
    if-eqz v0, :cond_3

    if-ltz p0, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p0, v1, :cond_0

    goto :goto_1

    .line 173
    :cond_0
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/miku/tc/GlassPopupMenu$RowHolder;

    iget-object p0, p0, Lcom/miku/tc/GlassPopupMenu$RowHolder;->action:Ljava/lang/Runnable;

    .line 174
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActivePostTarget:Landroid/view/View;

    .line 175
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissActive()V

    .line 176
    if-eqz p0, :cond_2

    .line 177
    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 178
    :cond_1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 180
    :cond_2
    :goto_0
    return-void

    .line 172
    :cond_3
    :goto_1
    return-void
.end method

.method private static handleCardPointer(Landroid/view/MotionEvent;)V
    .locals 15

    .line 183
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 184
    :goto_0
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v1

    if-lez v1, :cond_8

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v1

    if-gtz v1, :cond_1

    goto/16 :goto_5

    .line 185
    :cond_1
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v7

    .line 186
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v8

    .line 187
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 188
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v2, :cond_2

    .line 189
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 190
    aget v2, v1, v11

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLeft()I

    move-result v3

    add-int/2addr v2, v3

    aput v2, v1, v11

    .line 191
    aget v2, v1, v10

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getTop()I

    move-result v3

    add-int/2addr v2, v3

    aput v2, v1, v10

    goto :goto_1

    .line 193
    :cond_2
    invoke-virtual {v0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLocationOnScreen([I)V

    .line 195
    :goto_1
    aget v2, v1, v11

    int-to-float v12, v2

    .line 196
    aget v1, v1, v10

    int-to-float v1, v1

    .line 197
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v12

    .line 198
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v1

    .line 199
    cmpl-float v4, v7, v12

    if-ltz v4, :cond_3

    cmpg-float v2, v7, v2

    if-gtz v2, :cond_3

    cmpl-float v2, v8, v1

    if-ltz v2, :cond_3

    cmpg-float v2, v8, v3

    if-gtz v2, :cond_3

    move v13, v10

    goto :goto_2

    :cond_3
    move v13, v11

    .line 200
    :goto_2
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getSpotlight()Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    move-result-object v14

    .line 204
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    if-eqz v2, :cond_5

    .line 205
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 206
    sget-boolean v2, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    if-nez v2, :cond_4

    .line 207
    sput-boolean v10, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    .line 208
    nop

    .line 209
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    .line 208
    const/4 v6, 0x0

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p0

    .line 210
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    invoke-virtual {v2, p0}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 211
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 212
    goto :goto_3

    .line 213
    :cond_4
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    invoke-virtual {v2, p0}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 217
    :cond_5
    :goto_3
    if-eqz v14, :cond_7

    .line 218
    if-eqz v13, :cond_6

    .line 219
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getScaleX()F

    move-result p0

    const v2, 0x3c23d70a    # 0.01f

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 220
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getScaleY()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 221
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getPivotX()F

    move-result v3

    .line 222
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getPivotY()F

    move-result v4

    .line 223
    sub-float v5, v7, v12

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getTranslationX()F

    move-result v6

    sub-float/2addr v5, v6

    sub-float/2addr v5, v3

    div-float/2addr v5, p0

    add-float/2addr v3, v5

    .line 224
    sub-float p0, v8, v1

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getTranslationY()F

    move-result v1

    sub-float/2addr p0, v1

    sub-float/2addr p0, v4

    div-float/2addr p0, v2

    add-float/2addr v4, p0

    .line 225
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result p0

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v0

    invoke-virtual {v14, v11, v11, p0, v0}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->setBounds(IIII)V

    .line 226
    invoke-virtual {v14, v3, v4, v10}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->setActivePoint(FFZ)V

    .line 227
    goto :goto_4

    .line 228
    :cond_6
    sub-float p0, v7, v12

    sub-float v0, v8, v1

    invoke-virtual {v14, p0, v0, v11}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->setActivePoint(FFZ)V

    .line 231
    :cond_7
    :goto_4
    invoke-static {v7, v8}, Lcom/miku/tc/GlassPopupMenu;->rowIndexAt(FF)I

    move-result p0

    invoke-static {p0}, Lcom/miku/tc/GlassPopupMenu;->setHoveredRow(I)V

    .line 232
    return-void

    .line 184
    :cond_8
    :goto_5
    return-void
.end method

.method private static invokeContactsToolbarItem(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V
    .locals 16

    .line 387
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-interface/range {p3 .. p3}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    .line 388
    const v0, 0x7f0a009f

    if-ne v3, v0, :cond_0

    .line 389
    const/4 v0, 0x2

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/miku/tc/ModernUiHelper;->triggerSearch(Landroid/app/Activity;I)V

    .line 390
    return-void

    .line 392
    :cond_0
    const/4 v4, 0x0

    if-eqz v1, :cond_8

    .line 393
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object v5, v0

    :goto_0
    if-eqz v5, :cond_6

    const-class v0, Landroid/view/View;

    if-eq v5, v0, :cond_6

    const-class v0, Ljava/lang/Object;

    if-eq v5, v0, :cond_6

    .line 394
    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6

    array-length v7, v6

    move v8, v4

    :goto_1
    if-ge v8, v7, :cond_5

    aget-object v0, v6, v8

    .line 396
    const/4 v9, 0x1

    :try_start_0
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 398
    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_4

    if-eq v0, v2, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->isPrimitive()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_3

    .line 399
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v10

    array-length v11, v10

    move v12, v4

    :goto_2
    if-ge v12, v11, :cond_3

    aget-object v13, v10, v12

    .line 400
    const-string v14, "onMenuItemClick"

    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2

    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v14

    array-length v14, v14

    if-ne v14, v9, :cond_2

    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v14

    aget-object v14, v14, v4

    const-class v15, Landroid/view/MenuItem;

    if-ne v14, v15, :cond_2

    .line 401
    invoke-virtual {v13, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 402
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array/range {p3 .. p3}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v13, v0, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v13, :cond_2

    return-void

    .line 399
    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 405
    :catchall_0
    move-exception v0

    :cond_3
    nop

    .line 394
    :cond_4
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 393
    :cond_5
    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    goto :goto_0

    .line 409
    :cond_6
    :try_start_1
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 410
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_7

    return-void

    .line 411
    :catchall_1
    move-exception v0

    :cond_7
    nop

    .line 414
    :cond_8
    :try_start_2
    invoke-interface {v2, v3, v4}, Landroid/view/Menu;->performIdentifierAction(II)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 415
    :goto_4
    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_4

    .line 416
    :goto_5
    return-void
.end method

.method private static invokeDismissCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    .line 505
    const-string v0, "onDismiss"

    if-nez p0, :cond_0

    return-void

    .line 508
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 509
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 510
    return-void

    .line 511
    :catchall_0
    move-exception v2

    .line 512
    if-eqz p1, :cond_1

    .line 514
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 515
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 516
    :catchall_1
    move-exception p0

    :goto_0
    nop

    .line 518
    :cond_1
    return-void
.end method

.method static isShowing()Z
    .locals 1

    .line 58
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 59
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private static loadTintedDrawable(Landroid/app/Activity;II)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 420
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 421
    if-eqz p0, :cond_0

    .line 422
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 423
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 424
    return-object p0

    .line 426
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 427
    const/4 p0, 0x0

    return-object p0
.end method

.method static openFavoritesTab(Landroid/app/Activity;)Z
    .locals 7

    .line 292
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 294
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 295
    const-string v2, "com.truecaller.bottombar.BottomBarButtonType"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 296
    const-string v3, "com.truecaller.floatingtoolbar.api.CallHistoryTab$Type"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 297
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "Y0"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    aput-object v2, v5, v0

    const/4 v6, 0x1

    aput-object v1, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "CALLS"

    .line 299
    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v5, "Favorite"

    .line 300
    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 297
    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    return v6

    .line 303
    :catchall_0
    move-exception p0

    .line 304
    const-string v1, "MikuTCUI"

    const-string v2, "openFavoritesTab failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    return v0
.end method

.method static openProfile(Landroid/app/Activity;)Z
    .locals 5

    .line 310
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 312
    :cond_0
    :try_start_0
    const-string v1, "com.truecaller.ui.y1"

    invoke-virtual {p0}, Landroid/app/Activity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 313
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v2, v0

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 314
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "invoke"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    return v4

    .line 316
    :catchall_0
    move-exception p0

    .line 317
    const-string v1, "MikuTCUI"

    const-string v2, "openProfile failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 318
    return v0
.end method

.method private static releaseCardFeedback(Landroid/view/MotionEvent;)V
    .locals 3

    .line 235
    const/4 v0, -0x1

    invoke-static {v0}, Lcom/miku/tc/GlassPopupMenu;->setHoveredRow(I)V

    .line 236
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 237
    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getSpotlight()Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 238
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getSpotlight()Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->setActivePoint(FFZ)V

    .line 240
    :cond_1
    sget-boolean v0, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    if-eqz v0, :cond_3

    .line 241
    invoke-static {p0}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 242
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p0

    const/4 v2, 0x3

    if-ne p0, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->setAction(I)V

    .line 243
    sget-object p0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    invoke-virtual {p0, v0}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 244
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 245
    sput-boolean v1, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    .line 247
    :cond_3
    return-void
.end method

.method private static removeOverlayImmediate()V
    .locals 4

    .line 69
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 70
    :goto_0
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveDismissCb:Ljava/lang/Runnable;

    .line 71
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    .line 72
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    .line 73
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 74
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 75
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 76
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveHighlight:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    .line 77
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveRows:Ljava/util/ArrayList;

    .line 78
    const/4 v3, -0x1

    sput v3, Lcom/miku/tc/GlassPopupMenu;->sActiveHoveredIdx:I

    .line 79
    const/4 v3, 0x0

    sput-boolean v3, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    .line 80
    sput-boolean v3, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    .line 81
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActivePostTarget:Landroid/view/View;

    .line 82
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveDismissCb:Ljava/lang/Runnable;

    .line 83
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 84
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 86
    :cond_1
    if-eqz v2, :cond_2

    .line 87
    :try_start_0
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 89
    :cond_2
    :goto_1
    return-void
.end method

.method private static rowIndexAt(FF)I
    .locals 11

    .line 132
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveRows:Ljava/util/ArrayList;

    .line 133
    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 134
    :goto_0
    const/4 v2, -0x1

    if-eqz v0, :cond_6

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 135
    :cond_1
    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getScaleX()F

    move-result v3

    const v4, 0x3c23d70a    # 0.01f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 136
    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getScaleY()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 137
    const/4 v5, 0x2

    new-array v6, v5, [I

    .line 138
    invoke-virtual {v1, v6}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLocationOnScreen([I)V

    .line 139
    const/4 v7, 0x0

    aget v8, v6, v7

    int-to-float v8, v8

    cmpg-float v8, p0, v8

    if-ltz v8, :cond_5

    aget v8, v6, v7

    int-to-float v8, v8

    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v3

    add-float/2addr v8, v9

    cmpl-float v8, p0, v8

    if-gtz v8, :cond_5

    const/4 v8, 0x1

    aget v9, v6, v8

    int-to-float v9, v9

    cmpg-float v9, p1, v9

    if-ltz v9, :cond_5

    aget v6, v6, v8

    int-to-float v6, v6

    .line 140
    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    add-float/2addr v6, v1

    cmpl-float v1, p1, v6

    if-lez v1, :cond_2

    goto :goto_2

    .line 143
    :cond_2
    new-array v1, v5, [I

    .line 144
    move v5, v7

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 145
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/miku/tc/GlassPopupMenu$RowHolder;

    .line 146
    iget-object v6, v6, Lcom/miku/tc/GlassPopupMenu$RowHolder;->view:Landroid/view/View;

    .line 147
    invoke-virtual {v6, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 148
    aget v9, v1, v7

    int-to-float v9, v9

    cmpl-float v9, p0, v9

    if-ltz v9, :cond_3

    aget v9, v1, v7

    int-to-float v9, v9

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v3

    add-float/2addr v9, v10

    cmpg-float v9, p0, v9

    if-gez v9, :cond_3

    aget v9, v1, v8

    int-to-float v9, v9

    cmpl-float v9, p1, v9

    if-ltz v9, :cond_3

    aget v9, v1, v8

    int-to-float v9, v9

    .line 149
    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v9, v6

    cmpg-float v6, p1, v9

    if-gez v6, :cond_3

    .line 150
    return v5

    .line 144
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 153
    :cond_4
    return v2

    .line 141
    :cond_5
    :goto_2
    return v2

    .line 134
    :cond_6
    :goto_3
    return v2
.end method

.method static setHeaderMoreAnchor(Landroid/view/View;)V
    .locals 1

    .line 250
    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/GlassPopupMenu;->sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;

    .line 251
    :cond_0
    return-void
.end method

.method private static setHoveredRow(I)V
    .locals 3

    .line 157
    sget v0, Lcom/miku/tc/GlassPopupMenu;->sActiveHoveredIdx:I

    if-ne v0, p0, :cond_0

    return-void

    .line 158
    :cond_0
    sput p0, Lcom/miku/tc/GlassPopupMenu;->sActiveHoveredIdx:I

    .line 159
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveHighlight:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    .line 160
    sget-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveRows:Ljava/util/ArrayList;

    .line 161
    if-nez v0, :cond_1

    return-void

    .line 162
    :cond_1
    if-ltz p0, :cond_2

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p0, v2, :cond_2

    .line 163
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/miku/tc/GlassPopupMenu$RowHolder;

    iget-object p0, p0, Lcom/miku/tc/GlassPopupMenu$RowHolder;->view:Landroid/view/View;

    .line 164
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, v1, p0}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->moveTo(FF)V

    .line 165
    goto :goto_0

    .line 166
    :cond_2
    invoke-virtual {v0}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->hide()V

    .line 168
    :goto_0
    return-void
.end method

.method private static showFallback(Landroid/app/Activity;Landroid/view/View;)V
    .locals 7

    .line 431
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 432
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 433
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, -0x1c1a16

    goto :goto_0

    :cond_1
    const v1, -0xe0dcd7

    .line 434
    :goto_0
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$Entry;

    const v3, 0x7f080833

    invoke-static {p0, v3, v1}, Lcom/miku/tc/GlassPopupMenu;->loadTintedDrawable(Landroid/app/Activity;II)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    new-instance v4, Lcom/miku/tc/GlassPopupMenu$6;

    invoke-direct {v4, p0}, Lcom/miku/tc/GlassPopupMenu$6;-><init>(Landroid/app/Activity;)V

    const-string v5, "Favorites"

    const/4 v6, 0x0

    invoke-direct {v2, v5, v3, v6, v4}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 437
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$Entry;

    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;

    invoke-direct {v3, v1}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;-><init>(I)V

    new-instance v1, Lcom/miku/tc/GlassPopupMenu$7;

    invoke-direct {v1, p0}, Lcom/miku/tc/GlassPopupMenu$7;-><init>(Landroid/app/Activity;)V

    const-string v4, "Profile"

    invoke-direct {v2, v4, v3, v6, v1}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 440
    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z

    .line 441
    return-void

    .line 431
    :cond_2
    :goto_1
    return-void
.end method

.method private static showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/miku/tc/GlassPopupMenu$Entry;",
            ">;",
            "Ljava/lang/Runnable;",
            ")Z"
        }
    .end annotation

    .line 521
    move-object/from16 v1, p0

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->removeOverlayImmediate()V

    .line 522
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getOverlayHost()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 523
    const/4 v8, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eq v2, v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v9, v0

    goto :goto_1

    .line 524
    :cond_1
    :goto_0
    const v0, 0x1020002

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 525
    instance-of v2, v0, Landroid/widget/FrameLayout;

    if-nez v2, :cond_2

    return v8

    .line 526
    :cond_2
    check-cast v0, Landroid/widget/FrameLayout;

    move-object v9, v0

    .line 528
    :goto_1
    const v0, 0x7f0a08a7

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 529
    if-nez v2, :cond_3

    return v8

    .line 532
    :cond_3
    nop

    .line 535
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getActiveTab()I

    move-result v4

    .line 536
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getLastBlurScrollKey()F

    move-result v5

    .line 532
    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static/range {v2 .. v7}, Lcom/miku/tc/BlurEngine;->refreshSnapshot(Landroid/view/View;Landroid/view/View;IFFZ)Z

    .line 541
    invoke-static {v1}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v10

    .line 542
    const/16 v11, 0x14

    invoke-static {v1, v11}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    int-to-float v7, v0

    .line 543
    sget v0, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    const/16 v3, 0x20

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v3

    sub-int/2addr v0, v3

    const/16 v3, 0x100

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 545
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 546
    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 547
    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 548
    invoke-virtual {v13, v8}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 549
    invoke-virtual {v13, v8}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 550
    new-instance v0, Lcom/miku/tc/GlassPopupMenu$10;

    invoke-direct {v0}, Lcom/miku/tc/GlassPopupMenu$10;-><init>()V

    invoke-virtual {v13, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 557
    new-instance v15, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-direct {v15, v1, v2, v8, v7}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    .line 558
    const/4 v0, 0x3

    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSurface(I)V

    .line 559
    const/16 v0, 0xe

    invoke-static {v1, v0}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setElevation(F)V

    .line 560
    invoke-virtual {v15, v14}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClickable(Z)V

    .line 562
    new-instance v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    const/high16 v5, 0x42c80000    # 100.0f

    const/high16 v6, 0x44480000    # 800.0f

    const/4 v2, 0x0

    const v3, 0x3dcccccd    # 0.1f

    const v4, 0x3f19999a    # 0.6f

    invoke-direct/range {v0 .. v7}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;-><init>(Landroid/content/Context;ZFFFFF)V

    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSpotlight(Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;)V

    .line 564
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    new-instance v2, Lcom/miku/tc/GlassPopupMenu$11;

    invoke-direct {v2, v15, v12}, Lcom/miku/tc/GlassPopupMenu$11;-><init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V

    invoke-direct {v0, v1, v15, v2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 570
    new-instance v16, Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 571
    const v2, 0x3ecccccd    # 0.4f

    invoke-static {v2}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v18

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {v2}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v19

    new-instance v2, Lcom/miku/tc/GlassPopupMenu$12;

    invoke-direct {v2, v15, v12}, Lcom/miku/tc/GlassPopupMenu$12;-><init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V

    const/16 v17, 0x0

    const v20, 0x3b03126f    # 0.002f

    move-object/from16 v21, v2

    invoke-direct/range {v16 .. v21}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    .line 575
    move-object/from16 v2, v16

    new-instance v16, Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 576
    const v3, 0x3e99999a    # 0.3f

    invoke-static {v3}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v18

    const/4 v3, 0x0

    invoke-static {v3}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v19

    new-instance v4, Lcom/miku/tc/GlassPopupMenu$13;

    invoke-direct {v4, v15, v12}, Lcom/miku/tc/GlassPopupMenu$13;-><init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V

    move-object/from16 v21, v4

    invoke-direct/range {v16 .. v21}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    .line 580
    move-object/from16 v4, v16

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 581
    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 582
    const/16 v6, 0x8

    invoke-static {v1, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 583
    invoke-virtual {v5, v8, v7, v8, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 586
    if-eqz v10, :cond_4

    const v7, -0x19000001

    goto :goto_2

    :cond_4
    const/high16 v7, -0x1a000000

    .line 587
    :goto_2
    if-eqz v10, :cond_5

    const v16, 0x1fffffff

    goto :goto_3

    :cond_5
    const/high16 v16, 0x14000000

    :goto_3
    move/from16 v3, v16

    .line 588
    invoke-static {v1, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v8

    int-to-float v8, v8

    .line 589
    invoke-static {v1, v11}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    int-to-float v6, v6

    .line 590
    new-instance v11, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    invoke-direct {v11, v10, v8, v6}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;-><init>(ZFF)V

    .line 591
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 592
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v6

    if-eqz v6, :cond_6

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    goto :goto_4

    :cond_6
    const/4 v6, 0x0

    .line 593
    :goto_4
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 595
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_5
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_9

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v8, v21

    check-cast v8, Lcom/miku/tc/GlassPopupMenu$Entry;

    .line 596
    iget-boolean v14, v8, Lcom/miku/tc/GlassPopupMenu$Entry;->dividerBefore:Z

    if-eqz v14, :cond_7

    .line 597
    new-instance v14, Landroid/view/View;

    invoke-direct {v14, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 598
    invoke-virtual {v14, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 599
    move-object/from16 v23, v0

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    sget v24, Lcom/miku/tc/UiTheme;->sDensity:F

    const/high16 v25, 0x3f000000    # 0.5f

    mul-float v24, v24, v25

    .line 600
    move/from16 v25, v3

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v3

    move-object/from16 v24, v6

    const/4 v6, 0x1

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v6, -0x1

    invoke-direct {v0, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 601
    const/16 v3, 0x14

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 602
    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 603
    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 604
    const/4 v3, 0x6

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 605
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 606
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 607
    invoke-virtual {v5, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    .line 596
    :cond_7
    move-object/from16 v23, v0

    move/from16 v25, v3

    move-object/from16 v24, v6

    .line 609
    :goto_6
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 610
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 611
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 612
    const/16 v3, 0x14

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 613
    const/16 v3, 0x8

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v14

    .line 614
    invoke-virtual {v0, v6, v14, v6, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 615
    const/16 v3, 0x28

    invoke-static {v1, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 617
    iget-object v3, v8, Lcom/miku/tc/GlassPopupMenu$Entry;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_8

    .line 618
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 619
    iget-object v6, v8, Lcom/miku/tc/GlassPopupMenu$Entry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 620
    const/16 v6, 0x14

    invoke-static {v1, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v14

    .line 621
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 622
    const/16 v14, 0xc

    invoke-static {v1, v14}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 623
    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 626
    :cond_8
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 627
    iget-object v6, v8, Lcom/miku/tc/GlassPopupMenu$Entry;->title:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 628
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 629
    const/high16 v6, 0x41700000    # 15.0f

    const/4 v14, 0x2

    invoke-virtual {v3, v14, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 630
    const/16 v6, 0x190

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 631
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 632
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v22, v7

    move-object/from16 v26, v11

    const/4 v7, -0x2

    const/4 v11, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    new-instance v3, Lcom/miku/tc/GlassPopupMenu$RowHolder;

    iget-object v6, v8, Lcom/miku/tc/GlassPopupMenu$Entry;->action:Ljava/lang/Runnable;

    invoke-direct {v3, v0, v6}, Lcom/miku/tc/GlassPopupMenu$RowHolder;-><init>(Landroid/view/View;Ljava/lang/Runnable;)V

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 635
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    move/from16 v7, v22

    move-object/from16 v0, v23

    move-object/from16 v6, v24

    move/from16 v3, v25

    move-object/from16 v11, v26

    const/4 v14, 0x1

    goto/16 :goto_5

    .line 641
    :cond_9
    move-object/from16 v23, v0

    move-object/from16 v24, v6

    move-object/from16 v26, v11

    const/4 v6, -0x1

    const/4 v7, -0x2

    new-instance v0, Lcom/miku/tc/GlassPopupMenu$14;

    invoke-direct {v0}, Lcom/miku/tc/GlassPopupMenu$14;-><init>()V

    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 668
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v5, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 672
    nop

    .line 673
    if-eqz p1, :cond_a

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-gtz v0, :cond_c

    .line 674
    :cond_a
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/view/View;

    goto :goto_7

    :cond_b
    const/4 v8, 0x0

    .line 675
    :goto_7
    if-eqz v8, :cond_c

    invoke-virtual {v8}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_c

    .line 676
    goto :goto_8

    .line 679
    :cond_c
    move-object/from16 v8, p1

    :goto_8
    const/16 v14, 0xc

    invoke-static {v1, v14}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 682
    if-eqz v8, :cond_d

    invoke-virtual {v8}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 683
    const/4 v14, 0x2

    new-array v3, v14, [I

    .line 684
    invoke-virtual {v8, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 685
    const/16 v16, 0x0

    aget v5, v3, v16

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v5, v6

    sub-int/2addr v5, v12

    .line 686
    const/16 v21, 0x1

    aget v3, v3, v21

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v3, v6

    const/4 v6, 0x6

    invoke-static {v1, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v3, v6

    .line 687
    goto :goto_9

    .line 688
    :cond_d
    sget v3, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    sub-int/2addr v3, v12

    sub-int v5, v3, v0

    .line 689
    invoke-static {v1}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v3

    const/high16 v6, 0x42c80000    # 100.0f

    invoke-static {v1, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    add-int/2addr v3, v6

    const/4 v6, 0x6

    invoke-static {v1, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v3, v6

    .line 691
    :goto_9
    sget v6, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    sub-int/2addr v6, v12

    sub-int/2addr v6, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 692
    sget v6, Lcom/miku/tc/UiTheme;->sStatusBarPx:I

    const/16 v7, 0x8

    invoke-static {v1, v7}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v7

    add-int/2addr v6, v7

    sget v7, Lcom/miku/tc/UiTheme;->sScreenHeightPx:I

    sub-int/2addr v7, v0

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 694
    const/4 v14, 0x2

    new-array v3, v14, [I

    .line 695
    invoke-virtual {v9, v3}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 696
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800033

    const/4 v8, -0x2

    invoke-direct {v6, v12, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 697
    const/4 v11, 0x0

    aget v7, v3, v11

    sub-int/2addr v5, v7

    invoke-static {v11, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 698
    const/16 v21, 0x1

    aget v3, v3, v21

    sub-int/2addr v0, v3

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 699
    invoke-virtual {v13, v15, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 701
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v13}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    .line 702
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v15}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveCardRef:Ljava/lang/ref/WeakReference;

    .line 703
    sput-object v23, Lcom/miku/tc/GlassPopupMenu;->sActiveCardMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 704
    sput-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveScaleSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 705
    sput-object v4, Lcom/miku/tc/GlassPopupMenu;->sActiveAlphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 706
    sput-object v26, Lcom/miku/tc/GlassPopupMenu;->sActiveHighlight:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    .line 707
    sput-object v10, Lcom/miku/tc/GlassPopupMenu;->sActiveRows:Ljava/util/ArrayList;

    .line 708
    const/4 v6, -0x1

    sput v6, Lcom/miku/tc/GlassPopupMenu;->sActiveHoveredIdx:I

    .line 709
    const/16 v16, 0x0

    sput-boolean v16, Lcom/miku/tc/GlassPopupMenu;->sActiveStretching:Z

    .line 710
    sput-boolean v16, Lcom/miku/tc/GlassPopupMenu;->sClosing:Z

    .line 711
    sput-object v24, Lcom/miku/tc/GlassPopupMenu;->sActivePostTarget:Landroid/view/View;

    .line 712
    sput-object p3, Lcom/miku/tc/GlassPopupMenu;->sActiveDismissCb:Ljava/lang/Runnable;

    .line 713
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 716
    invoke-virtual {v13}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 719
    const/16 v0, 0x18

    invoke-static {v1, v0}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    sub-int/2addr v12, v0

    int-to-float v0, v12

    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setPivotX(F)V

    .line 720
    const/4 v0, 0x0

    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setPivotY(F)V

    .line 721
    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setAlpha(F)V

    .line 722
    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setScaleX(F)V

    .line 723
    invoke-virtual {v15, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setScaleY(F)V

    .line 724
    const/high16 v14, 0x3f800000    # 1.0f

    invoke-virtual {v2, v14}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 725
    invoke-virtual {v4, v14}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 726
    const/16 v21, 0x1

    return v21
.end method

.method static triggerCallsMoreMenu(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 323
    if-nez p0, :cond_0

    return-void

    .line 324
    :cond_0
    invoke-static {p2}, Lcom/miku/tc/GlassPopupMenu;->setHeaderMoreAnchor(Landroid/view/View;)V

    .line 325
    if-nez p1, :cond_1

    const p1, 0x7f0a1186

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 326
    :cond_1
    if-eqz p1, :cond_4

    .line 328
    const v0, 0x7f0a0dbf

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 329
    if-nez v0, :cond_2

    .line 330
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "menu"

    const-string v3, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 331
    if-lez v1, :cond_2

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 333
    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_3

    return-void

    .line 334
    :catchall_0
    move-exception p1

    :cond_3
    nop

    .line 336
    :cond_4
    invoke-static {p0, p2}, Lcom/miku/tc/GlassPopupMenu;->showFallback(Landroid/app/Activity;Landroid/view/View;)V

    .line 337
    return-void
.end method

.method static triggerContactsMoreMenu(Landroid/app/Activity;Landroid/view/View;)V
    .locals 11

    .line 340
    if-eqz p0, :cond_d

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 341
    :cond_0
    invoke-static {p1}, Lcom/miku/tc/GlassPopupMenu;->setHeaderMoreAnchor(Landroid/view/View;)V

    .line 342
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, -0x1c1a16

    goto :goto_0

    :cond_1
    const v0, -0xe0dcd7

    .line 343
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 344
    const v2, 0x7f0a14bf

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 345
    const/4 v3, 0x0

    if-eqz v2, :cond_c

    .line 347
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getMenu"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 348
    instance-of v5, v4, Landroid/view/Menu;

    if-eqz v5, :cond_b

    .line 349
    check-cast v4, Landroid/view/Menu;

    .line 350
    move v5, v3

    :goto_1
    invoke-interface {v4}, Landroid/view/Menu;->size()I

    move-result v6

    if-ge v5, v6, :cond_b

    .line 351
    invoke-interface {v4, v5}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    .line 352
    if-eqz v6, :cond_a

    invoke-interface {v6}, Landroid/view/MenuItem;->isVisible()Z

    move-result v7

    if-nez v7, :cond_2

    goto/16 :goto_4

    .line 353
    :cond_2
    invoke-interface {v6}, Landroid/view/MenuItem;->getItemId()I

    move-result v7

    .line 354
    invoke-interface {v6}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-interface {v6}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_3
    const-string v8, ""

    .line 355
    :goto_2
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v6}, Landroid/view/MenuItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 356
    invoke-interface {v6}, Landroid/view/MenuItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 358
    :cond_4
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 359
    const v9, 0x7f0a009f

    if-ne v7, v9, :cond_5

    const-string v8, "Search"

    goto :goto_3

    .line 360
    :cond_5
    const v9, 0x7f0a008a

    if-ne v7, v9, :cond_6

    const-string v8, "Sort contacts"

    goto :goto_3

    .line 361
    :cond_6
    const v9, 0x7f0a0077

    if-ne v7, v9, :cond_7

    const-string v8, "New contact"

    .line 363
    :cond_7
    :goto_3
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_4

    .line 364
    :cond_8
    invoke-interface {v6}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 365
    if-eqz v7, :cond_9

    .line 366
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 367
    invoke-virtual {v7, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 369
    :cond_9
    new-instance v9, Lcom/miku/tc/GlassPopupMenu$Entry;

    new-instance v10, Lcom/miku/tc/GlassPopupMenu$3;

    invoke-direct {v10, p0, v2, v4, v6}, Lcom/miku/tc/GlassPopupMenu$3;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V

    invoke-direct {v9, v8, v7, v3, v10}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 350
    :cond_a
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 374
    :catchall_0
    move-exception v2

    :cond_b
    nop

    .line 376
    :cond_c
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    .line 377
    xor-int/lit8 v2, v2, 0x1

    new-instance v4, Lcom/miku/tc/GlassPopupMenu$Entry;

    const v5, 0x7f080833

    invoke-static {p0, v5, v0}, Lcom/miku/tc/GlassPopupMenu;->loadTintedDrawable(Landroid/app/Activity;II)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    new-instance v6, Lcom/miku/tc/GlassPopupMenu$4;

    invoke-direct {v6, p0}, Lcom/miku/tc/GlassPopupMenu$4;-><init>(Landroid/app/Activity;)V

    const-string v7, "Favorites"

    invoke-direct {v4, v7, v5, v2, v6}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 380
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$Entry;

    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;

    invoke-direct {v4, v0}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;-><init>(I)V

    new-instance v0, Lcom/miku/tc/GlassPopupMenu$5;

    invoke-direct {v0, p0}, Lcom/miku/tc/GlassPopupMenu$5;-><init>(Landroid/app/Activity;)V

    const-string v5, "Profile"

    invoke-direct {v2, v5, v4, v3, v0}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 383
    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v0}, Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z

    .line 384
    return-void

    .line 340
    :cond_d
    :goto_5
    return-void
.end method

.method static tryShowGlassPopupMenu(Ljava/lang/Object;)Z
    .locals 13

    .line 444
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 446
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 447
    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 448
    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 449
    const-string v4, "c"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 450
    const-string v5, "e"

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 451
    const-string v6, "f"

    invoke-virtual {v1, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 452
    instance-of v6, v2, Landroid/content/Context;

    if-eqz v6, :cond_b

    instance-of v6, v3, Landroid/view/Menu;

    if-eqz v6, :cond_b

    instance-of v6, v4, Landroid/view/View;

    if-nez v6, :cond_1

    goto/16 :goto_5

    .line 455
    :cond_1
    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/miku/tc/UiTheme;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    .line 456
    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_4

    .line 457
    :cond_2
    check-cast v3, Landroid/view/Menu;

    .line 458
    check-cast v4, Landroid/view/View;

    .line 460
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 461
    move v7, v0

    :goto_0
    invoke-interface {v3}, Landroid/view/Menu;->size()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 462
    invoke-interface {v3, v7}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v8

    .line 463
    if-eqz v8, :cond_6

    invoke-interface {v8}, Landroid/view/MenuItem;->isVisible()Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_2

    .line 464
    :cond_3
    invoke-interface {v8}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_4
    const-string v9, ""

    .line 465
    :goto_1
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_2

    .line 466
    :cond_5
    new-instance v10, Lcom/miku/tc/GlassPopupMenu$Entry;

    invoke-interface {v8}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    new-instance v12, Lcom/miku/tc/GlassPopupMenu$8;

    invoke-direct {v12, v8, v2, v5, v3}, Lcom/miku/tc/GlassPopupMenu$8;-><init>(Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/view/Menu;)V

    invoke-direct {v10, v9, v11, v0, v12}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 461
    :cond_6
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 489
    :cond_7
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    return v0

    .line 491
    :cond_8
    nop

    .line 492
    if-eqz v1, :cond_9

    new-instance v3, Lcom/miku/tc/GlassPopupMenu$9;

    invoke-direct {v3, v1, p0}, Lcom/miku/tc/GlassPopupMenu$9;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 497
    :cond_9
    const/4 v3, 0x0

    .line 498
    :goto_3
    invoke-static {v2, v4, v6, v3}, Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 456
    :cond_a
    :goto_4
    return v0

    .line 453
    :cond_b
    :goto_5
    return v0

    .line 499
    :catchall_0
    move-exception p0

    .line 500
    return v0
.end method
