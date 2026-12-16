.class public final Lapp/patches/ui/PredictiveBackHelper;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;,
        Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;,
        Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;,
        Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper;,
        Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;
    }
.end annotation


# static fields
.field private static final DIALOG_CALLBACKS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/fragment/app/DialogFragment;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final FRAGMENT_CALLBACKS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/fragment/app/Fragment;",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/activity/u;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final MAIN_CALLBACKS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/activity/ComponentActivity;",
            "Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final PLAYER_CALLBACKS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/activity/ComponentActivity;",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/activity/u;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final PLAYER_HOSTS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/activity/ComponentActivity;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SEARCH_CALLBACKS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/fragment/app/Fragment;",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/activity/u;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SEARCH_IME_LISTENERS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/fragment/app/Fragment;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SEARCH_IME_VISIBLE:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/fragment/app/Fragment;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEARCH_IS_HOT:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroidx/fragment/app/Fragment;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->MAIN_CALLBACKS:Ljava/util/WeakHashMap;

    .line 36
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_CALLBACKS:Ljava/util/WeakHashMap;

    .line 37
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_HOSTS:Ljava/util/WeakHashMap;

    .line 38
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->FRAGMENT_CALLBACKS:Ljava/util/WeakHashMap;

    .line 39
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_CALLBACKS:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IS_HOT:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IME_VISIBLE:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IME_LISTENERS:Ljava/util/WeakHashMap;

    .line 40
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PredictiveBackHelper;->DIALOG_CALLBACKS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .line 28
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->getDialogContentTarget(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/view/View;Z)V
    .registers 2

    .line 28
    invoke-static {p0, p1}, Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V

    return-void
.end method

.method private static applyPreviewTransform(Landroid/view/View;FIFFFF)V
    .registers 10

    .line 253
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 254
    sub-float p1, v0, p1

    mul-float/2addr p1, p1

    sub-float p1, v0, p1

    .line 255
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 256
    mul-float/2addr p3, p1

    sub-float p3, v0, p3

    .line 257
    if-nez p2, :cond_21

    move p2, v0

    goto :goto_23

    :cond_21
    const/high16 p2, -0x40800000    # -1.0f

    .line 258
    :goto_23
    mul-float/2addr p2, p4

    mul-float/2addr p2, v2

    mul-float/2addr p2, p1

    .line 260
    invoke-virtual {p0, p3}, Landroid/view/View;->setScaleX(F)V

    .line 261
    invoke-virtual {p0, p3}, Landroid/view/View;->setScaleY(F)V

    .line 262
    invoke-virtual {p0, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 263
    cmpl-float p2, p5, v1

    if-lez p2, :cond_38

    .line 264
    mul-float/2addr p5, p1

    sub-float/2addr v0, p5

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 266
    :cond_38
    cmpl-float p2, p6, v1

    if-lez p2, :cond_51

    const p2, 0x3ca3d70a    # 0.02f

    cmpl-float p2, p1, p2

    if-lez p2, :cond_51

    .line 267
    mul-float/2addr p6, v2

    mul-float/2addr p6, p1

    .line 268
    new-instance p1, Lapp/patches/ui/PredictiveBackHelper$1;

    invoke-direct {p1, p6}, Lapp/patches/ui/PredictiveBackHelper$1;-><init>(F)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 278
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 280
    :cond_51
    return-void
.end method

.method public static attachDialogPredictiveBack(Landroidx/fragment/app/DialogFragment;)V
    .registers 5

    .line 187
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_45

    if-eqz p0, :cond_45

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.transsnet.downloader."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_45

    const-string v1, "Download"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_dl_ok

    goto :goto_45

    :cond_dl_ok
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->isCancelable()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_45

    .line 188
    :cond_f
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    .line 189
    if-nez v0, :cond_16

    return-void

    .line 190
    :cond_16
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 191
    if-nez v1, :cond_1d

    return-void

    .line 192
    :cond_1d
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 193
    if-nez v1, :cond_24

    return-void

    .line 195
    :cond_24
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->detachDialogPredictiveBack(Landroidx/fragment/app/DialogFragment;)V

    .line 196
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v2, v3, :cond_39

    .line 197
    invoke-static {v0, v1}, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->register(Landroid/app/Dialog;Landroid/view/View;)Ljava/lang/Object;

    move-result-object v0

    .line 198
    if-eqz v0, :cond_38

    .line 199
    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->DIALOG_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    :cond_38
    goto :goto_44

    .line 202
    :cond_39
    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper;->register(Landroid/app/Dialog;)Ljava/lang/Object;

    move-result-object v0

    .line 203
    if-eqz v0, :cond_44

    .line 204
    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->DIALOG_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    :cond_44
    :goto_44
    return-void

    .line 187
    :cond_45
    :goto_45
    return-void
.end method

.method public static detachDialogPredictiveBack(Landroidx/fragment/app/DialogFragment;)V
    .registers 3

    .line 210
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_3e

    if-nez p0, :cond_9

    goto :goto_3e

    .line 211
    :cond_9
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->DIALOG_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 212
    if-nez v0, :cond_12

    return-void

    .line 213
    :cond_12
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    .line 214
    if-nez p0, :cond_19

    return-void

    .line 215
    :cond_19
    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper;->unregister(Landroid/app/Dialog;Ljava/lang/Object;)V

    .line 216
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 217
    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_28

    :cond_27
    const/4 p0, 0x0

    .line 218
    :goto_28
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->getDialogContentTarget(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 219
    if-eqz p0, :cond_3d

    .line 220
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 221
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 222
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 223
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 225
    :cond_3d
    return-void

    .line 210
    :cond_3e
    :goto_3e
    return-void
.end method

.method private static findComponentActivity(Landroid/content/Context;)Landroidx/activity/ComponentActivity;
    .registers 3

    .line 242
    const/4 v0, 0x0

    .line 243
    :goto_1
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_16

    instance-of v1, p0, Landroidx/activity/ComponentActivity;

    if-nez v1, :cond_16

    const/16 v1, 0x8

    if-ge v0, v1, :cond_16

    .line 244
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    .line 245
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 247
    :cond_16
    instance-of v0, p0, Landroidx/activity/ComponentActivity;

    if-eqz v0, :cond_1d

    check-cast p0, Landroidx/activity/ComponentActivity;

    goto :goto_1e

    :cond_1d
    const/4 p0, 0x0

    :goto_1e
    return-object p0
.end method

.method private static getDialogContentTarget(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 232
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_13

    .line 233
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 234
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_13

    .line 235
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 238
    :cond_13
    return-object p0
.end method

.method private static getSearchPreviewTarget(Landroidx/fragment/app/Fragment;)Landroid/view/View;
    .registers 1

    .line 228
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static installMainBack(Landroidx/activity/ComponentActivity;Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;)V
    .registers 3

    .line 45
    if-eqz p0, :cond_17

    if-nez p1, :cond_5

    goto :goto_17

    .line 46
    :cond_5
    new-instance v0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;

    invoke-direct {v0, p0, p1}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;-><init>(Landroidx/activity/ComponentActivity;Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;)V

    .line 47
    sget-object p1, Lapp/patches/ui/PredictiveBackHelper;->MAIN_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->i(Landroidx/lifecycle/u;Landroidx/activity/u;)V

    .line 49
    return-void

    .line 45
    :cond_17
    :goto_17
    return-void
.end method

.method public static onMainTabSelected(Landroidx/activity/ComponentActivity;IZ)V
    .registers 4

    .line 52
    if-nez p0, :cond_3

    return-void

    .line 53
    :cond_3
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->MAIN_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;

    .line 54
    if-eqz p0, :cond_10

    .line 55
    invoke-virtual {p0, p1, p2}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->onTabSelected(IZ)V

    .line 57
    :cond_10
    return-void
.end method

.method public static onPlayerBackCancelled(Landroidx/fragment/app/Fragment;)V
    .registers 2

    .line 129
    if-nez p0, :cond_3

    return-void

    .line 130
    :cond_3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V

    .line 131
    return-void
.end method

.method public static onPlayerBackCommitted(Landroidx/fragment/app/Fragment;)V
    .registers 2

    .line 134
    if-nez p0, :cond_3

    return-void

    .line 135
    :cond_3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V

    .line 136
    return-void
.end method

.method public static onPlayerBackProgressed(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V
    .registers 9

    .line 122
    if-eqz p0, :cond_22

    if-nez p1, :cond_5

    goto :goto_22

    .line 123
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->hasOpenChildDialogOrOverlay(Landroidx/fragment/app/Fragment;)Z

    move-result v0

    if-eqz v0, :cond_no_overlay_prog

    return-void

    :cond_no_overlay_prog
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    .line 124
    if-nez v0, :cond_c

    return-void

    .line 125
    :cond_c
    invoke-virtual {p1}, Landroidx/activity/b;->a()F

    move-result v1

    invoke-virtual {p1}, Landroidx/activity/b;->b()I

    move-result v2

    const v5, 0x3da3d70a    # 0.08f

    const/high16 v6, 0x41900000    # 18.0f

    const v3, 0x3dae147b    # 0.085f

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static/range {v0 .. v6}, Lapp/patches/ui/PredictiveBackHelper;->applyPreviewTransform(Landroid/view/View;FIFFFF)V

    .line 126
    return-void

    .line 122
    :cond_22
    :goto_22
    return-void
.end method

.method public static onPlayerBackStarted(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V
    .registers 9

    .line 108
    if-eqz p0, :cond_46

    if-nez p1, :cond_5

    goto :goto_46

    .line 109
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->hasOpenChildDialogOrOverlay(Landroidx/fragment/app/Fragment;)Z

    move-result v0

    if-eqz v0, :cond_no_overlay_prog

    return-void

    :cond_no_overlay_prog
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    .line 110
    if-nez v0, :cond_c

    return-void

    .line 111
    :cond_c
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 112
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p0, p0

    .line 113
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 114
    const/4 v2, 0x0

    cmpl-float v3, p0, v2

    if-lez v3, :cond_30

    cmpl-float v2, v1, v2

    if-lez v2, :cond_30

    .line 115
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p0, v2

    invoke-virtual {v0, p0}, Landroid/view/View;->setPivotX(F)V

    .line 116
    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    .line 118
    :cond_30
    invoke-virtual {p1}, Landroidx/activity/b;->a()F

    move-result v1

    invoke-virtual {p1}, Landroidx/activity/b;->b()I

    move-result v2

    const v5, 0x3da3d70a    # 0.08f

    const/high16 v6, 0x41900000    # 18.0f

    const v3, 0x3dae147b    # 0.085f

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static/range {v0 .. v6}, Lapp/patches/ui/PredictiveBackHelper;->applyPreviewTransform(Landroid/view/View;FIFFFF)V

    .line 119
    return-void

    .line 108
    :cond_46
    :goto_46
    return-void
.end method

.method public static onSearchBackCancelled(Landroidx/fragment/app/Fragment;)V
    .registers 2

    .line 177
    if-nez p0, :cond_3

    return-void

    .line 178
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->getSearchPreviewTarget(Landroidx/fragment/app/Fragment;)Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V

    .line 179
    return-void
.end method

.method private static attachSearchImeObserver(Landroidx/fragment/app/Fragment;)V
    .registers 5

    if-nez p0, :cond_has_frag

    return-void

    :cond_has_frag
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_has_view

    return-void

    :cond_has_view
    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IME_LISTENERS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_attach

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_attach

    return-void

    :cond_attach
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;

    invoke-direct {v2, p0}, Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;-><init>(Landroidx/fragment/app/Fragment;)V

    invoke-static {v0, v2}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    if-eqz v1, :cond_done

    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_done

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_done
    return-void
.end method

.method private static isImeVisible(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Z
    .registers 4

    if-eqz p1, :cond_check_root

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->isVisible(I)Z

    move-result v0

    return v0

    :cond_check_root
    const/4 v0, 0x0

    if-nez p0, :cond_has_view

    return v0

    :cond_has_view
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getRootWindowInsets(Landroid/view/View;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object v1

    if-eqz v1, :cond_fallback

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {v1, v0}, Landroidx/core/view/WindowInsetsCompat;->isVisible(I)Z

    move-result v0

    return v0

    :cond_fallback
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PredictiveBackHelper;->findComponentActivity(Landroid/content/Context;)Landroidx/activity/ComponentActivity;

    move-result-object v1

    if-eqz v1, :cond_ret

    invoke-static {v1}, Lcom/blankj/utilcode/util/KeyboardUtils;->g(Landroid/app/Activity;)Z

    move-result v0

    :cond_ret
    return v0
.end method

.method private static updateSearchCallbackEnabled(Landroidx/fragment/app/Fragment;)V
    .registers 4

    if-nez p0, :cond_has_frag

    return-void

    :cond_has_frag
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_ret

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/activity/u;

    if-eqz v0, :cond_ret

    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IS_HOT:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    const/4 v2, 0x0

    if-eqz v1, :cond_chk_ime

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_chk_ime

    goto :cond_apply

    :cond_chk_ime
    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IME_VISIBLE:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    if-eqz v1, :cond_enable

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_enable

    goto :cond_apply

    :cond_enable
    const/4 v2, 0x1

    :cond_apply
    invoke-virtual {v0}, Landroidx/activity/u;->isEnabled()Z

    move-result v1

    if-eq v1, v2, :cond_ret

    invoke-virtual {v0, v2}, Landroidx/activity/u;->setEnabled(Z)V

    :cond_ret
    return-void
.end method

.method public static onSearchInsetsChanged(Landroidx/fragment/app/Fragment;Landroidx/core/view/WindowInsetsCompat;)V
    .registers 4

    if-nez p0, :cond_has_frag

    return-void

    :cond_has_frag
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->isImeVisible(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Z

    move-result v0

    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IME_VISIBLE:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->updateSearchCallbackEnabled(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public static refreshSearchImeState(Landroidx/fragment/app/Fragment;)V
    .registers 3

    if-nez p0, :cond_has_frag

    return-void

    :cond_has_frag
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_has_view

    return-void

    :cond_has_view
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/patches/ui/PredictiveBackHelper;->isImeVisible(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Z

    move-result v0

    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IME_VISIBLE:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->updateSearchCallbackEnabled(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public static onSearchBackCommittedAndConsumeIme(Landroidx/fragment/app/Fragment;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_has_frag

    return v0

    :cond_has_frag
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->onSearchBackCommitted(Landroidx/fragment/app/Fragment;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lapp/patches/ui/PredictiveBackHelper;->isImeVisible(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Z

    move-result v2

    if-nez v2, :cond_hide_ime

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-eqz v2, :cond_ret_false

    invoke-static {v2}, Lcom/blankj/utilcode/util/KeyboardUtils;->g(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_ret_false

    :cond_hide_ime
    if-eqz v1, :cond_hide_act

    invoke-static {v1}, Lcom/blankj/utilcode/util/KeyboardUtils;->e(Landroid/view/View;)V

    :cond_hide_act
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_ret_true

    invoke-static {v1}, Lcom/blankj/utilcode/util/KeyboardUtils;->d(Landroid/app/Activity;)V

    :cond_ret_true
    const/4 v0, 0x1

    return v0

    :cond_ret_false
    return v0
.end method

.method public static onSearchBackCommitted(Landroidx/fragment/app/Fragment;)V
    .registers 2

    .line 182
    if-nez p0, :cond_3

    return-void

    .line 183
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->getSearchPreviewTarget(Landroidx/fragment/app/Fragment;)Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V

    .line 184
    return-void
.end method

.method public static onSearchBackProgressed(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V
    .registers 9

    .line 170
    if-eqz p0, :cond_20

    if-nez p1, :cond_5

    goto :goto_20

    .line 171
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->getSearchPreviewTarget(Landroidx/fragment/app/Fragment;)Landroid/view/View;

    move-result-object v0

    .line 172
    if-nez v0, :cond_c

    return-void

    .line 173
    :cond_c
    invoke-virtual {p1}, Landroidx/activity/b;->a()F

    move-result v1

    invoke-virtual {p1}, Landroidx/activity/b;->b()I

    move-result v2

    const/4 v5, 0x0

    const/high16 v6, 0x41900000    # 18.0f

    const v3, 0x3d75c28f    # 0.06f

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static/range {v0 .. v6}, Lapp/patches/ui/PredictiveBackHelper;->applyPreviewTransform(Landroid/view/View;FIFFFF)V

    .line 174
    return-void

    .line 170
    :cond_20
    :goto_20
    return-void
.end method

.method public static onSearchBackStarted(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V
    .registers 9

    .line 156
    if-eqz p0, :cond_44

    if-nez p1, :cond_5

    goto :goto_44

    .line 157
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->getSearchPreviewTarget(Landroidx/fragment/app/Fragment;)Landroid/view/View;

    move-result-object v0

    .line 158
    if-nez v0, :cond_c

    return-void

    .line 159
    :cond_c
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 160
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p0, p0

    .line 161
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 162
    const/4 v2, 0x0

    cmpl-float v3, p0, v2

    if-lez v3, :cond_30

    cmpl-float v2, v1, v2

    if-lez v2, :cond_30

    .line 163
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p0, v2

    invoke-virtual {v0, p0}, Landroid/view/View;->setPivotX(F)V

    .line 164
    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    .line 166
    :cond_30
    invoke-virtual {p1}, Landroidx/activity/b;->a()F

    move-result v1

    invoke-virtual {p1}, Landroidx/activity/b;->b()I

    move-result v2

    const/4 v5, 0x0

    const/high16 v6, 0x41900000    # 18.0f

    const v3, 0x3d75c28f    # 0.06f

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static/range {v0 .. v6}, Lapp/patches/ui/PredictiveBackHelper;->applyPreviewTransform(Landroid/view/View;FIFFFF)V

    .line 167
    return-void

    .line 156
    :cond_44
    :goto_44
    return-void
.end method

.method public static registerPlayerCallback(Landroidx/fragment/app/Fragment;Landroidx/activity/u;Landroid/view/View;Z)V
    .registers 6

    .line 60
    if-eqz p0, :cond_33

    if-nez p1, :cond_5

    goto :goto_33

    .line 61
    :cond_5
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->FRAGMENT_CALLBACKS:Ljava/util/WeakHashMap;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    .line 63
    instance-of v0, p0, Landroidx/activity/ComponentActivity;

    if-eqz v0, :cond_2f

    .line 64
    check-cast p0, Landroidx/activity/ComponentActivity;

    .line 65
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_CALLBACKS:Ljava/util/WeakHashMap;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    if-eqz p2, :cond_2f

    .line 67
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_HOSTS:Ljava/util/WeakHashMap;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p2, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    :cond_2f
    invoke-virtual {p1, p3}, Landroidx/activity/u;->setEnabled(Z)V

    .line 71
    return-void

    .line 60
    :cond_33
    :goto_33
    return-void
.end method

.method public static registerSearchCallback(Landroidx/fragment/app/Fragment;Landroidx/activity/u;Z)V
    .registers 5

    .line 139
    if-eqz p0, :cond_15

    if-nez p1, :cond_5

    goto :goto_15

    .line 140
    :cond_5
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_CALLBACKS:Ljava/util/WeakHashMap;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IS_HOT:Ljava/util/WeakHashMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->attachSearchImeObserver(Landroidx/fragment/app/Fragment;)V

    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->refreshSearchImeState(Landroidx/fragment/app/Fragment;)V

    .line 142
    return-void

    .line 139
    :cond_15
    :goto_15
    return-void
.end method

.method private static resetViewPreview(Landroid/view/View;Z)V
    .registers 4

    .line 283
    if-nez p0, :cond_3

    return-void

    .line 284
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 285
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_40

    .line 286
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 287
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 288
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 289
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 290
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 291
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 292
    const-wide/16 v0, 0xb4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lapp/patches/ui/GpuUiCompat;->DECEL:Landroid/view/animation/Interpolator;

    .line 293
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lapp/patches/ui/PredictiveBackHelper$2;

    invoke-direct {v0, p0}, Lapp/patches/ui/PredictiveBackHelper$2;-><init>(Landroid/view/View;)V

    .line 294
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 301
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_58

    .line 303
    :cond_40
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 304
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 305
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 306
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 307
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 308
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 309
    sget-object p1, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 311
    :goto_58
    return-void
.end method

.method public static syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V
    .registers 3

    .line 74
    if-nez p0, :cond_3

    return-void

    .line 75
    :cond_3
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->FRAGMENT_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    .line 76
    if-eqz p0, :cond_1e

    .line 77
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/activity/u;

    .line 78
    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Landroidx/activity/u;->isEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_1e

    .line 79
    invoke-virtual {p0, p1}, Landroidx/activity/u;->setEnabled(Z)V

    .line 82
    :cond_1e
    return-void
.end method

.method public static syncPlayerState(Landroid/view/View;Z)V
    .registers 5

    .line 85
    if-nez p0, :cond_3

    return-void

    .line 86
    :cond_3
    nop

    .line 87
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_HOSTS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 88
    if-eqz v0, :cond_15

    .line 89
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/activity/ComponentActivity;

    goto :goto_16

    .line 88
    :cond_15
    const/4 v0, 0x0

    .line 91
    :goto_16
    if-nez v0, :cond_2c

    .line 92
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->findComponentActivity(Landroid/content/Context;)Landroidx/activity/ComponentActivity;

    move-result-object v0

    .line 93
    if-eqz v0, :cond_2c

    .line 94
    sget-object v1, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_HOSTS:Ljava/util/WeakHashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    :cond_2c
    if-nez v0, :cond_2f

    return-void

    .line 98
    :cond_2f
    if-nez p1, :cond_keep_open

    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasOpenOverlayOrDialog(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_keep_open

    const/4 p1, 0x1

    :cond_keep_open
    sget-object p0, Lapp/patches/ui/PredictiveBackHelper;->PLAYER_CALLBACKS:Ljava/util/WeakHashMap;

    invoke-virtual {p0, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    .line 99
    if-eqz p0, :cond_4a

    .line 100
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/activity/u;

    .line 101
    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Landroidx/activity/u;->isEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_4a

    .line 102
    invoke-virtual {p0, p1}, Landroidx/activity/u;->setEnabled(Z)V

    .line 105
    :cond_4a
    return-void
.end method

.method public static syncSearchState(Landroidx/fragment/app/Fragment;Z)V
    .registers 4

    .line 145
    if-nez p0, :cond_3

    return-void

    .line 146
    :cond_3
    sget-object v0, Lapp/patches/ui/PredictiveBackHelper;->SEARCH_IS_HOT:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->attachSearchImeObserver(Landroidx/fragment/app/Fragment;)V

    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->refreshSearchImeState(Landroidx/fragment/app/Fragment;)V

    return-void
.end method
