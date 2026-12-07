.class Lapp/patches/ui/OledModeHelper$1;
.super Ljava/lang/Object;
.source "OledModeHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/OledModeHelper;->setEnabled(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 116
    invoke-static {}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smrefreshAllActivities()V

    .line 117
    return-void
.end method
