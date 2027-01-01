.class Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$1;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Lcom/miku/tc/ColorOsPhysics$Spring$Out;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;-><init>(ZFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;


# direct methods
.method constructor <init>(Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 748
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$1;->this$0:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(F)V
    .locals 0

    .line 749
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$1;->this$0:Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;

    invoke-virtual {p1}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->invalidateSelf()V

    return-void
.end method
