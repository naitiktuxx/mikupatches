.class Lcom/miku/tc/ModernUiHelper$2;
.super Ljava/lang/Object;
.source "ModernUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/ModernUiHelper;->setup(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$tabIdx:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 391
    iput-object p1, p0, Lcom/miku/tc/ModernUiHelper$2;->val$activity:Landroid/app/Activity;

    iput p2, p0, Lcom/miku/tc/ModernUiHelper$2;->val$tabIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 392
    iget-object p1, p0, Lcom/miku/tc/ModernUiHelper$2;->val$activity:Landroid/app/Activity;

    iget v0, p0, Lcom/miku/tc/ModernUiHelper$2;->val$tabIdx:I

    invoke-static {p1, v0}, Lcom/miku/tc/GestureController;->switchToDockTab(Landroid/app/Activity;I)Z

    return-void
.end method
