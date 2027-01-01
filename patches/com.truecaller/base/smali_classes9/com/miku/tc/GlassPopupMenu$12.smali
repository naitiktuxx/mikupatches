.class Lcom/miku/tc/GlassPopupMenu$12;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Lcom/miku/tc/ColorOsPhysics$Spring$Out;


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

    .line 572
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$12;->val$card:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iput p2, p0, Lcom/miku/tc/GlassPopupMenu$12;->val$width:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(F)V
    .locals 1

    .line 573
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$12;->val$card:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iget v0, p0, Lcom/miku/tc/GlassPopupMenu$12;->val$width:I

    invoke-static {p1, v0}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smapplyCardTransform(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;I)V

    return-void
.end method
