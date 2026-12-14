.class Lapp/patches/ui/MeUiHelper$11$1;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/MeUiHelper$11;

.field final synthetic val$freshTop10:Ljava/util/List;


# direct methods
.method constructor <init>(Lapp/patches/ui/MeUiHelper$11;Ljava/util/List;)V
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

    .line 1016
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$11$1;->val$freshTop10:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1021
    :try_start_0
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$11;->val$adapterRef:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getData"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$11;->val$adapterRef:Ljava/lang/Object;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1022
    instance-of v1, v0, Ljava/util/List;

    if-nez v1, :cond_0

    .line 1023
    return-void

    .line 1025
    :cond_0
    check-cast v0, Ljava/util/List;

    .line 1026
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0xa

    if-lt v1, v3, :cond_1

    .line 1027
    return-void

    .line 1029
    :cond_1
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1030
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1031
    invoke-static {v5}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smplayBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 1032
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 1033
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1035
    :cond_2
    goto :goto_0

    .line 1036
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 1037
    nop

    .line 1038
    iget-object v4, p0, Lapp/patches/ui/MeUiHelper$11$1;->val$freshTop10:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v2

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1039
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-lt v7, v3, :cond_4

    .line 1040
    goto :goto_2

    .line 1042
    :cond_4
    invoke-static {v6}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smplayBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 1043
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    invoke-interface {v1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 1044
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1045
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1046
    add-int/lit8 v5, v5, 0x1

    .line 1048
    :cond_5
    goto :goto_1

    .line 1049
    :cond_6
    :goto_2
    if-lez v5, :cond_b

    .line 1050
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1051
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_3

    :cond_7
    const/4 v0, 0x0

    .line 1052
    :goto_3
    if-eqz v0, :cond_a

    .line 1053
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$11;->val$ctx:Landroid/content/Context;

    const-string v3, "miku_cw_all_pill"

    invoke-static {v0, v1, v3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1054
    if-eqz v1, :cond_8

    .line 1055
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1057
    :cond_8
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$11;->val$ctx:Landroid/content/Context;

    const-string v3, "miku_cw_empty_card"

    invoke-static {v0, v1, v3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1058
    if-eqz v1, :cond_9

    .line 1059
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1061
    :cond_9
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v3, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v3, v3, Lapp/patches/ui/MeUiHelper$11;->val$ctx:Landroid/content/Context;

    const/4 v4, 0x1

    invoke-static {v0, v1, v3, v4}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smsyncContinueWatchingFooter(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Z)V

    .line 1063
    :cond_a
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$11;->val$adapterRef:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "notifyDataSetChanged"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v1, v1, Lapp/patches/ui/MeUiHelper$11;->val$adapterRef:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1064
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$11$1;->this$0:Lapp/patches/ui/MeUiHelper$11;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$11;->val$rvRef:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lapp/patches/ui/MeUiHelper$11$1$1;

    invoke-direct {v1, p0}, Lapp/patches/ui/MeUiHelper$11$1$1;-><init>(Lapp/patches/ui/MeUiHelper$11$1;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1073
    :cond_b
    goto :goto_4

    .line 1071
    :catchall_0
    move-exception v0

    .line 1072
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Backfill CW failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MikuMe"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    :goto_4
    return-void
.end method
