.class Lapp/patches/ui/PermissionsActivity$13;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PermissionsActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/PermissionsActivity;

.field final synthetic val$statusPx:I


# direct methods
.method constructor <init>(Lapp/patches/ui/PermissionsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 514
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    iput p2, p0, Lapp/patches/ui/PermissionsActivity$13;->val$statusPx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 6

    .line 517
    if-eqz p2, :cond_3

    .line 518
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result p1

    .line 519
    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lapp/patches/ui/PermissionsActivity$13;->val$statusPx:I

    .line 520
    :goto_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    .line 521
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$200(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    if-eqz v1, :cond_1

    .line 522
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$200(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v3

    iget-object v4, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v4, v2}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v3, p1, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 523
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$200(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 524
    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/high16 v4, 0x42500000    # 52.0f

    invoke-static {v3, v4}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v3

    add-int/2addr v3, p1

    .line 525
    if-eqz v1, :cond_1

    iget v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v3, :cond_1

    .line 526
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 527
    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v3}, Lapp/patches/ui/PermissionsActivity;->access$200(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    :cond_1
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$400(Lapp/patches/ui/PermissionsActivity;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 531
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$400(Lapp/patches/ui/PermissionsActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 532
    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/high16 v4, 0x42b00000    # 88.0f

    invoke-static {v3, v4}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v3

    add-int/2addr v3, p1

    .line 533
    if-eqz v1, :cond_2

    iget v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v3, :cond_2

    .line 534
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 535
    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v3}, Lapp/patches/ui/PermissionsActivity;->access$400(Lapp/patches/ui/PermissionsActivity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    :cond_2
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$500(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 539
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1}, Lapp/patches/ui/PermissionsActivity;->access$500(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v3, v2}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v3

    iget-object v4, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/high16 v5, 0x42700000    # 60.0f

    invoke-static {v4, v5}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v4

    add-int/2addr p1, v4

    iget-object v4, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v4, v2}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v2

    iget-object v4, p0, Lapp/patches/ui/PermissionsActivity$13;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v4, v5}, Lapp/patches/ui/PermissionsActivity;->access$300(Lapp/patches/ui/PermissionsActivity;F)I

    move-result v4

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, p1, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 542
    :cond_3
    return-object p2
.end method
