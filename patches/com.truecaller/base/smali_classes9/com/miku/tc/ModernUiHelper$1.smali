.class Lcom/miku/tc/ModernUiHelper$1;
.super Ljava/lang/Object;
.source "ModernUiHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/ModernUiHelper;->requestBlurRebuild()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$frag:Landroid/view/View;

.field final synthetic val$host:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 194
    iput-object p1, p0, Lcom/miku/tc/ModernUiHelper$1;->val$frag:Landroid/view/View;

    iput-object p2, p0, Lcom/miku/tc/ModernUiHelper$1;->val$host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 197
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 198
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$1;->val$frag:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$1;->val$frag:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$1;->val$host:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->invalidate()V

    .line 200
    return-void
.end method
