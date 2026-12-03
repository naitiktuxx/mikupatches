.class Lapp/patches/ui/PlayerV2FixesHelper$2;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$expectedPlaying:Z

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$morph:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$iv:Landroid/widget/ImageView;

    iput-object p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    iput-boolean p3, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$expectedPlaying:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 207
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    if-eq v0, v1, :cond_0

    goto :goto_2

    .line 209
    :cond_0
    :try_start_0
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isPlaying"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 210
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 211
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$expectedPlaying:Z

    .line 212
    :goto_0
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "setPlaying"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 213
    iget-object v3, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$iv:Landroid/widget/ImageView;

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$morph:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 215
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$2;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 216
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 217
    return-void

    .line 207
    :cond_2
    :goto_2
    return-void
.end method
