.class Lcom/miku/tc/GlassPopupMenu$9;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->tryShowGlassPopupMenu(Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dismissObj:Ljava/lang/Object;

.field final synthetic val$pp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 307
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$9;->val$dismissObj:Ljava/lang/Object;

    iput-object p2, p0, Lcom/miku/tc/GlassPopupMenu$9;->val$pp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$9;->val$dismissObj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$9;->val$pp:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$sminvokeDismissCallback(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 311
    return-void
.end method
