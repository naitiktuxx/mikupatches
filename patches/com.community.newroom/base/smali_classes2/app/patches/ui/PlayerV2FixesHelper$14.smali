.class Lapp/patches/ui/PlayerV2FixesHelper$14;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->hideLocalSkipVisuals(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/view/View;

.field final synthetic val$isLandRef:Z

.field final synthetic val$rootRef:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;ZLandroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2283
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$a:Landroid/view/View;

    iput-boolean p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$isLandRef:Z

    iput-object p3, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$rootRef:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2286
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$a:Landroid/view/View;

    iget-boolean v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$isLandRef:Z

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2287
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$a:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2288
    iget-boolean v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$isLandRef:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$rootRef:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->access$1200(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 2289
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$rootRef:Landroid/view/View;

    const-string v1, "centerControlLayout"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2290
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$14;->val$rootRef:Landroid/view/View;

    const-string v3, "progressBar"

    invoke-static {v1, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 2291
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 2292
    :goto_1
    if-eqz v0, :cond_2

    if-nez v1, :cond_2

    .line 2293
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2296
    :cond_2
    return-void
.end method
