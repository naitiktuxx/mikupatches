.class Lapp/patches/ui/MeUiHelper$1;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "MeUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->setupMeFragment(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$mainRv:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Landroid/content/Context;IZLandroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;)V
    .locals 0

    .line 233
    iput-object p4, p0, Lapp/patches/ui/MeUiHelper$1;->val$mainRv:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p5, p0, Lapp/patches/ui/MeUiHelper$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    return-void
.end method


# virtual methods
.method public canScrollVertically()Z
    .locals 6

    .line 236
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$1;->val$mainRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$1;->val$mainRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 239
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$1;->val$mainRv:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lapp/patches/ui/MeUiHelper$1;->val$mainRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 240
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    .line 241
    :goto_0
    iget-object v2, p0, Lapp/patches/ui/MeUiHelper$1;->val$mainRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I

    move-result v2

    iget-object v4, p0, Lapp/patches/ui/MeUiHelper$1;->val$ctx:Landroid/content/Context;

    const/16 v5, 0x4a

    invoke-static {v4, v5}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v2, v4

    .line 242
    if-le v0, v2, :cond_2

    move v1, v3

    :cond_2
    return v1

    .line 237
    :cond_3
    :goto_1
    return v1
.end method
