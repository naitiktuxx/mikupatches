.class Lapp/patches/ui/MeUiHelper$11;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->removeContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapterRef:Ljava/lang/Object;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$item:Ljava/lang/Object;

.field final synthetic val$rvRef:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Context;Ljava/lang/Object;Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1008
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$11;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$11;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$11;->val$item:Ljava/lang/Object;

    iput-object p4, p0, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p5, p0, Lapp/patches/ui/MeUiHelper$11;->val$adapterRef:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1011
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11;->val$appCtx:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11;->val$appCtx:Landroid/content/Context;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11;->val$ctx:Landroid/content/Context;

    :goto_0
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11;->val$item:Ljava/lang/Object;

    invoke-static {v0, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smdeletePlayBeanFromDbSync(Landroid/content/Context;Ljava/lang/Object;)V

    .line 1012
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11;->val$appCtx:Landroid/content/Context;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11;->val$appCtx:Landroid/content/Context;

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11;->val$ctx:Landroid/content/Context;

    :goto_1
    const/16 v1, 0xa

    invoke-static {v0, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smqueryTopContinueWatchingSync(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v0

    .line 1013
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11;->val$adapterRef:Ljava/lang/Object;

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    .line 1016
    :cond_2
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lapp/patches/ui/MeUiHelper$11$1;

    invoke-direct {v2, p0, v0}, Lapp/patches/ui/MeUiHelper$11$1;-><init>(Lapp/patches/ui/MeUiHelper$11;Ljava/util/List;)V

    const-wide/16 v3, 0x118

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1076
    return-void

    .line 1014
    :cond_3
    :goto_2
    return-void
.end method
