.class Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper$1;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper;->register(Landroid/app/Dialog;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 403
    iput-object p1, p0, Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .registers 2

    .line 406
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->onBackPressed()V

    .line 407
    return-void
.end method
