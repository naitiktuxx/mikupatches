.class final Lapp/patches/ui/JioPipHelper$SavedSubtitle;
.super Ljava/lang/Object;
.source "JioPipHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SavedSubtitle"
.end annotation


# instance fields
.field final textSizePx:F

.field final tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;F)V
    .registers 3

    .line 864
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/JioPipHelper$SavedSubtitle;->tv:Landroid/widget/TextView;

    iput p2, p0, Lapp/patches/ui/JioPipHelper$SavedSubtitle;->textSizePx:F

    return-void
.end method
