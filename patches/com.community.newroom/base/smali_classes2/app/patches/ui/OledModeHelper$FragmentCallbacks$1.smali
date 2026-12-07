.class Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;
.super Ljava/lang/Object;
.source "OledModeHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->applySurfaceForFragment(Landroidx/fragment/app/Fragment;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/OledModeHelper$FragmentCallbacks;

.field final synthetic val$decor:Landroid/view/View;

.field final synthetic val$dw:Landroid/view/Window;


# direct methods
.method constructor <init>(Lapp/patches/ui/OledModeHelper$FragmentCallbacks;Landroid/view/Window;Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 533
    iput-object p1, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;->this$0:Lapp/patches/ui/OledModeHelper$FragmentCallbacks;

    iput-object p2, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;->val$dw:Landroid/view/Window;

    iput-object p3, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;->val$decor:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 4

    .line 536
    iget-object v0, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;->val$dw:Landroid/view/Window;

    iget-object v1, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;->val$decor:Landroid/view/View;

    iget-object v2, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;->this$0:Lapp/patches/ui/OledModeHelper$FragmentCallbacks;

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->-$$Nest$fgetactivity(Lapp/patches/ui/OledModeHelper$FragmentCallbacks;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V

    .line 537
    return-void
.end method
