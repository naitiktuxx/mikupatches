.class Lapp/patches/ui/DownloadsUiHelper$6;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->onDownloadedListSubmit(Ljava/lang/Object;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$rv:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 876
    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$6;->val$rv:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 8

    .line 880
    :try_start_0
    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$6;->val$rv:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 881
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 882
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 885
    :cond_0
    goto :goto_0

    .line 884
    :catchall_0
    move-exception v0

    .line 886
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$6;->val$rv:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 887
    const/4 v1, 0x1

    if-lez v0, :cond_3

    .line 888
    iget-object v2, p0, Lapp/patches/ui/DownloadsUiHelper$6;->val$rv:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 889
    const/16 v3, 0x16

    invoke-static {v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->access$300(Landroid/content/Context;I)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    .line 890
    iget-object v4, p0, Lapp/patches/ui/DownloadsUiHelper$6;->val$rv:Landroid/view/ViewGroup;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 891
    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 892
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 893
    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 894
    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 895
    const v3, 0x3f75c28f    # 0.96f

    invoke-virtual {v4, v3}, Landroid/view/View;->setScaleX(F)V

    .line 896
    invoke-virtual {v4, v3}, Landroid/view/View;->setScaleY(F)V

    .line 897
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 898
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 899
    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 900
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 901
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 902
    const-wide/16 v6, 0x154

    invoke-virtual {v3, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 903
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->access$400()Landroid/view/animation/PathInterpolator;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 904
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 906
    :cond_1
    const/4 v3, 0x6

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 907
    const/16 v3, 0x12

    invoke-static {v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->access$300(Landroid/content/Context;I)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    .line 908
    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_3

    .line 909
    iget-object v4, p0, Lapp/patches/ui/DownloadsUiHelper$6;->val$rv:Landroid/view/ViewGroup;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 910
    if-eqz v4, :cond_2

    .line 911
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 912
    invoke-virtual {v4, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 913
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 914
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 915
    const-wide/16 v6, 0x12c

    invoke-virtual {v4, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 916
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->access$400()Landroid/view/animation/PathInterpolator;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 917
    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 908
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 921
    :cond_3
    return v1
.end method
