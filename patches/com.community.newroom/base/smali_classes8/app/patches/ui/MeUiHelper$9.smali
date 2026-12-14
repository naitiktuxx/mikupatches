.class Lapp/patches/ui/MeUiHelper$9;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->bindContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$item:Ljava/lang/Object;

.field final synthetic val$itemView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 933
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$9;->val$itemView:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$9;->val$item:Ljava/lang/Object;

    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$9;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 936
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$9;->val$itemView:Landroid/view/View;

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$9;->val$item:Ljava/lang/Object;

    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$9;->val$ctx:Landroid/content/Context;

    invoke-static {p1, v0, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smremoveContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V

    .line 937
    return-void
.end method
