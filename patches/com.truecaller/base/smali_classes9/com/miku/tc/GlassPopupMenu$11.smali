.class Lcom/miku/tc/GlassPopupMenu$11;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 564
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$card:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iput p2, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$width:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 566
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$sfgetsActiveCardMotion()Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 567
    :cond_0
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$card:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iget v1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$width:I

    invoke-static {v0, v1}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smapplyCardTransform(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V

    .line 568
    return-void
.end method
