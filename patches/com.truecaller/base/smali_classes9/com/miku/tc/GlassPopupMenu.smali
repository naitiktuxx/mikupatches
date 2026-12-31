.class final Lcom/miku/tc/GlassPopupMenu;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/GlassPopupMenu$Entry;
    }
.end annotation


# static fields
.field private static sActiveDismissCb:Ljava/lang/Runnable;

.field private static sActiveOverlayRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field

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
.method static bridge synthetic -$$Nest$smdismissActive()V
    .locals 0

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissActive()V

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

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addFavoritesMenuItem(Landroid/content/Context;Landroid/view/Menu;)V
    .locals 5

    .line 69
    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 71
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 72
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

    .line 73
    :cond_1
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, -0x1c1a16

    goto :goto_0

    :cond_2
    const v0, -0xe0dcd7

    .line 74
    :goto_0
    const v1, 0xf4d4b77

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_4

    .line 75
    const-string v2, "Favorites"

    invoke-interface {p1, v3, v1, v3, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    const v2, 0x7f080833

    :try_start_1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 78
    if-eqz v2, :cond_3

    .line 79
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 80
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 81
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 83
    :catchall_0
    move-exception v2

    :cond_3
    :goto_1
    nop

    .line 84
    :try_start_2
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$1;

    invoke-direct {v2, p0}, Lcom/miku/tc/GlassPopupMenu$1;-><init>(Landroid/app/Activity;)V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 91
    :cond_4
    const v1, 0xf4d4b78

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    if-nez v2, :cond_5

    .line 92
    const-string v2, "Profile"

    const/4 v4, 0x1

    invoke-interface {p1, v3, v1, v4, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 93
    new-instance v1, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;

    invoke-direct {v1, v0}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;-><init>(I)V

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 94
    new-instance v0, Lcom/miku/tc/GlassPopupMenu$2;

    invoke-direct {v0, p0}, Lcom/miku/tc/GlassPopupMenu$2;-><init>(Landroid/app/Activity;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 103
    :cond_5
    goto :goto_3

    .line 72
    :cond_6
    :goto_2
    return-void

    .line 101
    :catchall_1
    move-exception p0

    .line 102
    const-string p1, "MikuTCUI"

    const-string v0, "addFavoritesMenuItem failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    :goto_3
    return-void

    .line 69
    :cond_7
    :goto_4
    return-void
.end method

.method private static dismissActive()V
    .locals 3

    .line 52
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

    .line 53
    :goto_0
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    .line 54
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveDismissCb:Ljava/lang/Runnable;

    .line 55
    sput-object v1, Lcom/miku/tc/GlassPopupMenu;->sActiveDismissCb:Ljava/lang/Runnable;

    .line 56
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 57
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 59
    :cond_1
    if-eqz v2, :cond_2

    .line 60
    :try_start_0
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 62
    :cond_2
    :goto_1
    return-void
.end method

.method static dismissIfShowing()Z
    .locals 1

    .line 46
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 47
    :cond_0
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissActive()V

    .line 48
    const/4 v0, 0x1

    return v0
.end method

.method private static invokeContactsToolbarItem(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V
    .locals 16

    .line 202
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-interface/range {p3 .. p3}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    .line 203
    const v0, 0x7f0a009f

    if-ne v3, v0, :cond_0

    .line 204
    const/4 v0, 0x2

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/miku/tc/ModernUiHelper;->triggerSearch(Landroid/app/Activity;I)V

    .line 205
    return-void

    .line 207
    :cond_0
    const/4 v4, 0x0

    if-eqz v1, :cond_8

    .line 208
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object v5, v0

    :goto_0
    if-eqz v5, :cond_6

    const-class v0, Landroid/view/View;

    if-eq v5, v0, :cond_6

    const-class v0, Ljava/lang/Object;

    if-eq v5, v0, :cond_6

    .line 209
    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6

    array-length v7, v6

    move v8, v4

    :goto_1
    if-ge v8, v7, :cond_5

    aget-object v0, v6, v8

    .line 211
    const/4 v9, 0x1

    :try_start_0
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 212
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 213
    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_4

    if-eq v0, v2, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->isPrimitive()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_3

    .line 214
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

    .line 215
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

    .line 216
    invoke-virtual {v13, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 217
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

    .line 214
    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 220
    :catchall_0
    move-exception v0

    :cond_3
    nop

    .line 209
    :cond_4
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 208
    :cond_5
    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    goto :goto_0

    .line 224
    :cond_6
    :try_start_1
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 225
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_7

    return-void

    .line 226
    :catchall_1
    move-exception v0

    :cond_7
    nop

    .line 229
    :cond_8
    :try_start_2
    invoke-interface {v2, v3, v4}, Landroid/view/Menu;->performIdentifierAction(II)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 230
    :goto_4
    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_4

    .line 231
    :goto_5
    return-void
.end method

.method private static invokeDismissCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    .line 320
    const-string v0, "onDismiss"

    if-nez p0, :cond_0

    return-void

    .line 323
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 324
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    return-void

    .line 326
    :catchall_0
    move-exception v2

    .line 327
    if-eqz p1, :cond_1

    .line 329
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

    .line 330
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 331
    :catchall_1
    move-exception p0

    :goto_0
    nop

    .line 333
    :cond_1
    return-void
.end method

.method static isShowing()Z
    .locals 1

    .line 41
    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 42
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private static loadTintedDrawable(Landroid/app/Activity;II)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 235
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 236
    if-eqz p0, :cond_0

    .line 237
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 238
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    return-object p0

    .line 241
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 242
    const/4 p0, 0x0

    return-object p0
.end method

.method static openFavoritesTab(Landroid/app/Activity;)Z
    .locals 7

    .line 107
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 109
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 110
    const-string v2, "com.truecaller.bottombar.BottomBarButtonType"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 111
    const-string v3, "com.truecaller.floatingtoolbar.api.CallHistoryTab$Type"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 112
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

    .line 114
    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v5, "Favorite"

    .line 115
    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 112
    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    return v6

    .line 118
    :catchall_0
    move-exception p0

    .line 119
    const-string v1, "MikuTCUI"

    const-string v2, "openFavoritesTab failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 120
    return v0
.end method

.method static openProfile(Landroid/app/Activity;)Z
    .locals 5

    .line 125
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 127
    :cond_0
    :try_start_0
    const-string v1, "com.truecaller.ui.y1"

    invoke-virtual {p0}, Landroid/app/Activity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 128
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

    .line 129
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

    .line 130
    return v4

    .line 131
    :catchall_0
    move-exception p0

    .line 132
    const-string v1, "MikuTCUI"

    const-string v2, "openProfile failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    return v0
.end method

.method static setHeaderMoreAnchor(Landroid/view/View;)V
    .locals 1

    .line 65
    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/GlassPopupMenu;->sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;

    .line 66
    :cond_0
    return-void
.end method

.method private static showFallback(Landroid/app/Activity;Landroid/view/View;)V
    .locals 7

    .line 246
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 247
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 248
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, -0x1c1a16

    goto :goto_0

    :cond_1
    const v1, -0xe0dcd7

    .line 249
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

    .line 252
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$Entry;

    new-instance v3, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;

    invoke-direct {v3, v1}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;-><init>(I)V

    new-instance v1, Lcom/miku/tc/GlassPopupMenu$7;

    invoke-direct {v1, p0}, Lcom/miku/tc/GlassPopupMenu$7;-><init>(Landroid/app/Activity;)V

    const-string v4, "Profile"

    invoke-direct {v2, v4, v3, v6, v1}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 255
    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z

    .line 256
    return-void

    .line 246
    :cond_2
    :goto_1
    return-void
.end method

.method private static showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z
    .locals 21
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

    .line 336
    move-object/from16 v0, p0

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissActive()V

    .line 337
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getOverlayHost()Landroid/widget/FrameLayout;

    move-result-object v1

    .line 338
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eq v3, v0, :cond_2

    .line 339
    :cond_0
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 340
    instance-of v3, v1, Landroid/widget/FrameLayout;

    if-nez v3, :cond_1

    return v2

    .line 341
    :cond_1
    check-cast v1, Landroid/widget/FrameLayout;

    .line 343
    :cond_2
    const v3, 0x7f0a08a7

    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 344
    if-nez v4, :cond_3

    return v2

    .line 347
    :cond_3
    nop

    .line 350
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getActiveTab()I

    move-result v6

    .line 351
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getLastBlurScrollKey()F

    move-result v7

    .line 347
    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-static/range {v4 .. v9}, Lcom/miku/tc/BlurEngine;->refreshSnapshot(Landroid/view/View;Landroid/view/View;IFFZ)Z

    .line 356
    invoke-static {v0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v3

    .line 357
    const/16 v5, 0x14

    invoke-static {v0, v5}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    int-to-float v6, v6

    .line 358
    sget v7, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    const/16 v8, 0x20

    invoke-static {v0, v8}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v8

    sub-int/2addr v7, v8

    const/16 v8, 0x100

    invoke-static {v0, v8}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 360
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 361
    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 362
    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 363
    invoke-virtual {v8, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 364
    new-instance v10, Lcom/miku/tc/GlassPopupMenu$10;

    invoke-direct {v10}, Lcom/miku/tc/GlassPopupMenu$10;-><init>()V

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 371
    new-instance v10, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-direct {v10, v0, v4, v2, v6}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    .line 372
    const/16 v4, 0xe

    invoke-static {v0, v4}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v10, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setElevation(F)V

    .line 373
    invoke-virtual {v10, v9}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClickable(Z)V

    .line 374
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 375
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 376
    const/4 v6, 0x6

    invoke-static {v0, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v11

    .line 377
    invoke-virtual {v4, v2, v11, v2, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 379
    if-eqz v3, :cond_4

    const v11, -0xd0b08

    goto :goto_0

    :cond_4
    const v11, -0xebe9e6

    .line 380
    :goto_0
    if-eqz v3, :cond_5

    const v12, 0x26ffffff

    goto :goto_1

    :cond_5
    const/high16 v12, 0x18000000

    .line 381
    :goto_1
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v13

    if-eqz v13, :cond_6

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v13

    goto :goto_2

    :cond_6
    const/4 v13, 0x0

    .line 383
    :goto_2
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const/4 v5, -0x1

    if-eqz v16, :cond_a

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v14, v16

    check-cast v14, Lcom/miku/tc/GlassPopupMenu$Entry;

    .line 384
    iget-boolean v6, v14, Lcom/miku/tc/GlassPopupMenu$Entry;->dividerBefore:Z

    if-eqz v6, :cond_8

    .line 385
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 386
    if-eqz v3, :cond_7

    const v19, 0x18ffffff

    goto :goto_4

    :cond_7
    const/high16 v19, 0x12000000

    :goto_4
    move/from16 v2, v19

    invoke-virtual {v6, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 387
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 388
    const/16 v9, 0x10

    invoke-static {v0, v9}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 389
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 390
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 391
    const/4 v5, 0x4

    invoke-static {v0, v5}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 392
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 393
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 394
    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    :cond_8
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 397
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 398
    const/16 v9, 0x10

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 399
    invoke-static {v0, v9}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 400
    const/16 v6, 0xc

    invoke-static {v0, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v9

    .line 401
    invoke-virtual {v2, v5, v9, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 402
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 403
    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 404
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    move/from16 v20, v3

    const/4 v3, 0x0

    invoke-direct {v6, v9, v3, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 406
    iget-object v5, v14, Lcom/miku/tc/GlassPopupMenu$Entry;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_9

    .line 407
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 408
    iget-object v6, v14, Lcom/miku/tc/GlassPopupMenu$Entry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 409
    const/16 v6, 0x14

    invoke-static {v0, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v9

    .line 410
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 411
    const/16 v9, 0xc

    invoke-static {v0, v9}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 412
    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 406
    :cond_9
    const/16 v6, 0x14

    .line 415
    :goto_5
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 416
    iget-object v5, v14, Lcom/miku/tc/GlassPopupMenu$Entry;->title:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 418
    const/high16 v5, 0x41700000    # 15.0f

    const/4 v9, 0x2

    invoke-virtual {v3, v9, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 419
    const/16 v5, 0x1f4

    invoke-static {v5}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 420
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 421
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v17, v11

    const/4 v6, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct {v5, v11, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    new-instance v3, Lcom/miku/tc/GlassPopupMenu$11;

    invoke-direct {v3, v14, v13}, Lcom/miku/tc/GlassPopupMenu$11;-><init>(Lcom/miku/tc/GlassPopupMenu$Entry;Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 433
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    move/from16 v11, v17

    move/from16 v3, v20

    const/4 v2, 0x0

    const/16 v5, 0x14

    const/4 v6, 0x6

    const/4 v9, 0x1

    goto/16 :goto_3

    .line 438
    :cond_a
    const/4 v6, -0x2

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v4, v2}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    nop

    .line 443
    if-eqz p1, :cond_b

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gtz v2, :cond_d

    .line 444
    :cond_b
    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_c

    sget-object v2, Lcom/miku/tc/GlassPopupMenu;->sHeaderMoreAnchorRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/view/View;

    goto :goto_6

    :cond_c
    const/4 v14, 0x0

    .line 445
    :goto_6
    if-eqz v14, :cond_d

    invoke-virtual {v14}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v14}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_d

    .line 446
    goto :goto_7

    .line 449
    :cond_d
    move-object/from16 v14, p1

    :goto_7
    const/16 v6, 0xc

    invoke-static {v0, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 452
    if-eqz v14, :cond_e

    invoke-virtual {v14}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 453
    const/4 v9, 0x2

    new-array v3, v9, [I

    .line 454
    invoke-virtual {v14, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 455
    const/16 v18, 0x0

    aget v4, v3, v18

    invoke-virtual {v14}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    sub-int/2addr v4, v7

    .line 456
    const/16 v19, 0x1

    aget v3, v3, v19

    invoke-virtual {v14}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v3, v5

    const/4 v5, 0x6

    invoke-static {v0, v5}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v5

    add-int/2addr v3, v5

    .line 457
    goto :goto_8

    .line 458
    :cond_e
    sget v3, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    sub-int/2addr v3, v7

    sub-int v4, v3, v2

    .line 459
    invoke-static {v0}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v3

    const/high16 v5, 0x42c80000    # 100.0f

    invoke-static {v0, v5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v3, v5

    const/4 v5, 0x6

    invoke-static {v0, v5}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v5

    add-int/2addr v3, v5

    .line 461
    :goto_8
    sget v5, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    sub-int/2addr v5, v7

    sub-int/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 462
    sget v5, Lcom/miku/tc/UiTheme;->sStatusBarPx:I

    const/16 v6, 0x8

    invoke-static {v0, v6}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v5, v6

    sget v6, Lcom/miku/tc/UiTheme;->sScreenHeightPx:I

    sub-int/2addr v6, v2

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 464
    const/4 v9, 0x2

    new-array v3, v9, [I

    .line 465
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 466
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800033

    const/4 v9, -0x2

    invoke-direct {v5, v7, v9, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 467
    const/4 v11, 0x0

    aget v6, v3, v11

    sub-int/2addr v4, v6

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 468
    const/16 v19, 0x1

    aget v3, v3, v19

    sub-int/2addr v2, v3

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 469
    invoke-virtual {v8, v10, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/miku/tc/GlassPopupMenu;->sActiveOverlayRef:Ljava/lang/ref/WeakReference;

    .line 472
    sput-object p3, Lcom/miku/tc/GlassPopupMenu;->sActiveDismissCb:Ljava/lang/Runnable;

    .line 473
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v2, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    invoke-virtual {v8}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 478
    const/16 v1, 0x18

    invoke-static {v0, v1}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    sub-int/2addr v7, v0

    int-to-float v0, v7

    invoke-virtual {v10, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setPivotX(F)V

    .line 479
    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setPivotY(F)V

    .line 480
    invoke-virtual {v10, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setAlpha(F)V

    .line 481
    const v0, 0x3f6b851f    # 0.92f

    invoke-virtual {v10, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setScaleX(F)V

    .line 482
    invoke-virtual {v10, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setScaleY(F)V

    .line 483
    invoke-virtual {v10}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/miku/tc/UiTheme;->EASE_OUT:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 484
    const/16 v19, 0x1

    return v19
.end method

.method static triggerCallsMoreMenu(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 138
    if-nez p0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-static {p2}, Lcom/miku/tc/GlassPopupMenu;->setHeaderMoreAnchor(Landroid/view/View;)V

    .line 140
    if-nez p1, :cond_1

    const p1, 0x7f0a1186

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 141
    :cond_1
    if-eqz p1, :cond_4

    .line 143
    const v0, 0x7f0a0dbf

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 144
    if-nez v0, :cond_2

    .line 145
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "menu"

    const-string v3, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 146
    if-lez v1, :cond_2

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 148
    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_3

    return-void

    .line 149
    :catchall_0
    move-exception p1

    :cond_3
    nop

    .line 151
    :cond_4
    invoke-static {p0, p2}, Lcom/miku/tc/GlassPopupMenu;->showFallback(Landroid/app/Activity;Landroid/view/View;)V

    .line 152
    return-void
.end method

.method static triggerContactsMoreMenu(Landroid/app/Activity;Landroid/view/View;)V
    .locals 11

    .line 155
    if-eqz p0, :cond_d

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 156
    :cond_0
    invoke-static {p1}, Lcom/miku/tc/GlassPopupMenu;->setHeaderMoreAnchor(Landroid/view/View;)V

    .line 157
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, -0x1c1a16

    goto :goto_0

    :cond_1
    const v0, -0xe0dcd7

    .line 158
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 159
    const v2, 0x7f0a14bf

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 160
    const/4 v3, 0x0

    if-eqz v2, :cond_c

    .line 162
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

    .line 163
    instance-of v5, v4, Landroid/view/Menu;

    if-eqz v5, :cond_b

    .line 164
    check-cast v4, Landroid/view/Menu;

    .line 165
    move v5, v3

    :goto_1
    invoke-interface {v4}, Landroid/view/Menu;->size()I

    move-result v6

    if-ge v5, v6, :cond_b

    .line 166
    invoke-interface {v4, v5}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    .line 167
    if-eqz v6, :cond_a

    invoke-interface {v6}, Landroid/view/MenuItem;->isVisible()Z

    move-result v7

    if-nez v7, :cond_2

    goto/16 :goto_4

    .line 168
    :cond_2
    invoke-interface {v6}, Landroid/view/MenuItem;->getItemId()I

    move-result v7

    .line 169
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

    .line 170
    :goto_2
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v6}, Landroid/view/MenuItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 171
    invoke-interface {v6}, Landroid/view/MenuItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 173
    :cond_4
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 174
    const v9, 0x7f0a009f

    if-ne v7, v9, :cond_5

    const-string v8, "Search"

    goto :goto_3

    .line 175
    :cond_5
    const v9, 0x7f0a008a

    if-ne v7, v9, :cond_6

    const-string v8, "Sort contacts"

    goto :goto_3

    .line 176
    :cond_6
    const v9, 0x7f0a0077

    if-ne v7, v9, :cond_7

    const-string v8, "New contact"

    .line 178
    :cond_7
    :goto_3
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_4

    .line 179
    :cond_8
    invoke-interface {v6}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 180
    if-eqz v7, :cond_9

    .line 181
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 182
    invoke-virtual {v7, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 184
    :cond_9
    new-instance v9, Lcom/miku/tc/GlassPopupMenu$Entry;

    new-instance v10, Lcom/miku/tc/GlassPopupMenu$3;

    invoke-direct {v10, p0, v2, v4, v6}, Lcom/miku/tc/GlassPopupMenu$3;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V

    invoke-direct {v9, v8, v7, v3, v10}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    :cond_a
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 189
    :catchall_0
    move-exception v2

    :cond_b
    nop

    .line 191
    :cond_c
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    .line 192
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

    .line 195
    new-instance v2, Lcom/miku/tc/GlassPopupMenu$Entry;

    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;

    invoke-direct {v4, v0}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;-><init>(I)V

    new-instance v0, Lcom/miku/tc/GlassPopupMenu$5;

    invoke-direct {v0, p0}, Lcom/miku/tc/GlassPopupMenu$5;-><init>(Landroid/app/Activity;)V

    const-string v5, "Profile"

    invoke-direct {v2, v5, v4, v3, v0}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v0}, Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z

    .line 199
    return-void

    .line 155
    :cond_d
    :goto_5
    return-void
.end method

.method static tryShowGlassPopupMenu(Ljava/lang/Object;)Z
    .locals 13

    .line 259
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 261
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 262
    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 263
    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 264
    const-string v4, "c"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 265
    const-string v5, "e"

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 266
    const-string v6, "f"

    invoke-virtual {v1, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 267
    instance-of v6, v2, Landroid/content/Context;

    if-eqz v6, :cond_b

    instance-of v6, v3, Landroid/view/Menu;

    if-eqz v6, :cond_b

    instance-of v6, v4, Landroid/view/View;

    if-nez v6, :cond_1

    goto/16 :goto_5

    .line 270
    :cond_1
    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/miku/tc/UiTheme;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    .line 271
    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_4

    .line 272
    :cond_2
    check-cast v3, Landroid/view/Menu;

    .line 273
    check-cast v4, Landroid/view/View;

    .line 275
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 276
    move v7, v0

    :goto_0
    invoke-interface {v3}, Landroid/view/Menu;->size()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 277
    invoke-interface {v3, v7}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v8

    .line 278
    if-eqz v8, :cond_6

    invoke-interface {v8}, Landroid/view/MenuItem;->isVisible()Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_2

    .line 279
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

    .line 280
    :goto_1
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_2

    .line 281
    :cond_5
    new-instance v10, Lcom/miku/tc/GlassPopupMenu$Entry;

    invoke-interface {v8}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    new-instance v12, Lcom/miku/tc/GlassPopupMenu$8;

    invoke-direct {v12, v8, v2, v5, v3}, Lcom/miku/tc/GlassPopupMenu$8;-><init>(Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/view/Menu;)V

    invoke-direct {v10, v9, v11, v0, v12}, Lcom/miku/tc/GlassPopupMenu$Entry;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    :cond_6
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 304
    :cond_7
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    return v0

    .line 306
    :cond_8
    nop

    .line 307
    if-eqz v1, :cond_9

    new-instance v3, Lcom/miku/tc/GlassPopupMenu$9;

    invoke-direct {v3, v1, p0}, Lcom/miku/tc/GlassPopupMenu$9;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 312
    :cond_9
    const/4 v3, 0x0

    .line 313
    :goto_3
    invoke-static {v2, v4, v6, v3}, Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 271
    :cond_a
    :goto_4
    return v0

    .line 268
    :cond_b
    :goto_5
    return v0

    .line 314
    :catchall_0
    move-exception p0

    .line 315
    return v0
.end method
