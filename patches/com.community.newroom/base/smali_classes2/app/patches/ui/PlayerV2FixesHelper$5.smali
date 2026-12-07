.class Lapp/patches/ui/PlayerV2FixesHelper$5;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->setupAllEpisodesSheet(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$focusTarget:Landroid/view/View;

.field final synthetic val$scroll:Landroid/widget/HorizontalScrollView;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/widget/HorizontalScrollView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1112
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$5;->val$focusTarget:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$5;->val$scroll:Landroid/widget/HorizontalScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1116
    :try_start_0
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$5;->val$focusTarget:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$5;->val$scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$5;->val$focusTarget:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 1117
    if-lez v0, :cond_0

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$5;->val$scroll:Landroid/widget/HorizontalScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1118
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 1119
    return-void
.end method
