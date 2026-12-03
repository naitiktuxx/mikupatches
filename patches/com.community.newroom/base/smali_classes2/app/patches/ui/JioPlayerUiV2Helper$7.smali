.class Lapp/patches/ui/JioPlayerUiV2Helper$7;
.super Ljava/lang/Object;
.source "JioPlayerUiV2Helper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerUiV2Helper;->hookWatchlistClick(Landroid/widget/TextView;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$originalClick:Landroid/view/View$OnClickListener;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 797
    iput-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$7;->val$tv:Landroid/widget/TextView;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$7;->val$originalClick:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 800
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$7;->val$tv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isSelected()Z

    move-result v0

    .line 801
    nop

    .line 802
    xor-int/lit8 v1, v0, 0x1

    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$400()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 803
    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$500()Ljava/util/Map;

    move-result-object v2

    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$400()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 805
    :cond_0
    iget-object v1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$7;->val$tv:Landroid/widget/TextView;

    invoke-static {v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V

    .line 807
    nop

    .line 808
    if-eqz v0, :cond_2

    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$600()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 809
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$600()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 810
    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$500()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 811
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 812
    nop

    .line 813
    const/4 v1, 0x1

    goto :goto_1

    .line 815
    :cond_1
    goto :goto_0

    .line 817
    :cond_2
    const/4 v1, 0x0

    :goto_1
    iget-object v2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$7;->val$originalClick:Landroid/view/View$OnClickListener;

    if-eqz v2, :cond_4

    if-eqz v0, :cond_3

    if-nez v1, :cond_4

    .line 818
    :cond_3
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$7;->val$originalClick:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 820
    :cond_4
    return-void
.end method
