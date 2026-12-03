.class Lapp/patches/ui/JioPlayerUiV2Helper$2;
.super Ljava/lang/Object;
.source "JioPlayerUiV2Helper.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerUiV2Helper;->attachLockGuard(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private internal:Z

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 279
    iput-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->val$tv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 284
    iget-boolean v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->internal:Z

    if-eqz v0, :cond_0

    return-void

    .line 285
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->val$tv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Tap to unlock"

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 286
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 287
    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->internal:Z

    .line 288
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->val$tv:Landroid/widget/TextView;

    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->val$tv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isSelected()Z

    move-result v0

    invoke-static {p1, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncLockPill(Landroid/view/View;Z)V

    .line 289
    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$2;->internal:Z

    .line 291
    :cond_2
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 281
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 282
    return-void
.end method
