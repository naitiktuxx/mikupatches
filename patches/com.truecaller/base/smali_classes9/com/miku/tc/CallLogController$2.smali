.class Lcom/miku/tc/CallLogController$2;
.super Ljava/lang/Object;
.source "CallLogController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/CallLogController;->runBulkQuery(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 230
    invoke-static {}, Lcom/miku/tc/CallLogController;->-$$Nest$smapplyToVisibleRows()V

    .line 231
    return-void
.end method
