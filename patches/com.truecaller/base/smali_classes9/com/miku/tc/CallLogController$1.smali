.class Lcom/miku/tc/CallLogController$1;
.super Ljava/lang/Object;
.source "CallLogController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/CallLogController;->ensureLoaded(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 208
    iput-object p1, p0, Lcom/miku/tc/CallLogController$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/miku/tc/CallLogController$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->-$$Nest$smrunBulkQuery(Landroid/content/Context;)V

    .line 212
    return-void
.end method
