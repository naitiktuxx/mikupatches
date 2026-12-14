.class Lapp/patches/ui/DownloadsUiHelper$10;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->attachBlurInvalidator(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$blurView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1186
    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$10;->val$blurView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChanged()V
    .locals 1

    .line 1189
    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$10;->val$blurView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1190
    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$10;->val$blurView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 1192
    :cond_0
    return-void
.end method
