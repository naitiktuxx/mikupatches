.class Lapp/patches/ui/MyListHistoryUiHelper$2;
.super Ljava/lang/Object;
.source "MyListHistoryUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MyListHistoryUiHelper;->forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cardView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 705
    iput-object p1, p0, Lapp/patches/ui/MyListHistoryUiHelper$2;->val$cardView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 708
    iget-object p1, p0, Lapp/patches/ui/MyListHistoryUiHelper$2;->val$cardView:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 709
    iget-object p1, p0, Lapp/patches/ui/MyListHistoryUiHelper$2;->val$cardView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 711
    :cond_0
    return-void
.end method
