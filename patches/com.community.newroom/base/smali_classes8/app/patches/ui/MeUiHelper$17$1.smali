.class Lapp/patches/ui/MeUiHelper$17$1;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/MeUiHelper$17;

.field final synthetic val$loaded:Ljava/util/List;


# direct methods
.method constructor <init>(Lapp/patches/ui/MeUiHelper$17;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1514
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$17$1;->val$loaded:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1517
    const/4 v0, 0x0

    invoke-static {v0}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfputsWatchlistFetching(Z)V

    .line 1518
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfputsWatchlistLastFetchMs(J)V

    .line 1519
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfgetsWatchlistCache()Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    .line 1520
    :try_start_0
    iget-object v2, p0, Lapp/patches/ui/MeUiHelper$17$1;->val$loaded:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1521
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfgetsWatchlistCache()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1522
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfgetsWatchlistCache()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lapp/patches/ui/MeUiHelper$17$1;->val$loaded:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1524
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1525
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$17$1;->val$loaded:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v2, 0x8

    if-nez v1, :cond_1

    .line 1526
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$17;->val$adapter:Lapp/patches/ui/MeUiHelper$WatchlistAdapter;

    iget-object v3, p0, Lapp/patches/ui/MeUiHelper$17$1;->val$loaded:Ljava/util/List;

    invoke-virtual {v1, v3}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->setItems(Ljava/util/List;)V

    .line 1527
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$17;->val$wlRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1528
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$17;->val$emptyView:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 1529
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$17;->val$emptyView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1531
    :cond_1
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sfgetsWatchlistCache()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1532
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$17;->val$wlRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1533
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$17;->val$emptyView:Landroid/view/View;

    if-eqz v1, :cond_2

    .line 1534
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$17;->val$emptyView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1537
    :cond_2
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$17$1;->this$0:Lapp/patches/ui/MeUiHelper$17;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$17;->val$itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 1538
    return-void

    .line 1524
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
