.class Lapp/patches/ui/MikuUpdateHelper$1$1;
.super Ljava/lang/Object;
.source "MikuUpdateHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MikuUpdateHelper$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/MikuUpdateHelper$1;


# direct methods
.method constructor <init>(Lapp/patches/ui/MikuUpdateHelper$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 315
    iput-object p1, p0, Lapp/patches/ui/MikuUpdateHelper$1$1;->this$0:Lapp/patches/ui/MikuUpdateHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 318
    iget-object v0, p0, Lapp/patches/ui/MikuUpdateHelper$1$1;->this$0:Lapp/patches/ui/MikuUpdateHelper$1;

    iget-object v0, v0, Lapp/patches/ui/MikuUpdateHelper$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smnotifyUi(Landroid/content/Context;)V

    .line 319
    return-void
.end method
