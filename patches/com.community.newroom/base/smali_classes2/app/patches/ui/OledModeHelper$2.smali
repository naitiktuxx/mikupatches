.class Lapp/patches/ui/OledModeHelper$2;
.super Ljava/lang/Object;
.source "OledModeHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/OledModeHelper;->attachActivityHooks(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$decor:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lapp/patches/ui/OledModeHelper$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lapp/patches/ui/OledModeHelper$2;->val$decor:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 4

    .line 204
    iget-object v0, p0, Lapp/patches/ui/OledModeHelper$2;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/OledModeHelper$2;->val$decor:Landroid/view/View;

    iget-object v2, p0, Lapp/patches/ui/OledModeHelper$2;->val$act:Landroid/app/Activity;

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V

    .line 205
    return-void
.end method
