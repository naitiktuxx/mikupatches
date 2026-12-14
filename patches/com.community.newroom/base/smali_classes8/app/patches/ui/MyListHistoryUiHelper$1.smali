.class Lapp/patches/ui/MyListHistoryUiHelper$1;
.super Ljava/lang/Object;
.source "MyListHistoryUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MyListHistoryUiHelper;->applyHeaderChrome(Landroid/app/Activity;Landroid/view/View;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lapp/patches/ui/MyListHistoryUiHelper$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 418
    iget-object p1, p0, Lapp/patches/ui/MyListHistoryUiHelper$1;->val$activity:Landroid/app/Activity;

    if-eqz p1, :cond_0

    .line 419
    iget-object p1, p0, Lapp/patches/ui/MyListHistoryUiHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->onBackPressed()V

    .line 421
    :cond_0
    return-void
.end method
