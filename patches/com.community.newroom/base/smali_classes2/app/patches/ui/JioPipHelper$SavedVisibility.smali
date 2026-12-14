.class final Lapp/patches/ui/JioPipHelper$SavedVisibility;
.super Ljava/lang/Object;
.source "JioPipHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SavedVisibility"
.end annotation


# instance fields
.field final view:Landroid/view/View;

.field final visibility:I


# direct methods
.method constructor <init>(Landroid/view/View;I)V
    .registers 3

    .line 839
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/JioPipHelper$SavedVisibility;->view:Landroid/view/View;

    iput p2, p0, Lapp/patches/ui/JioPipHelper$SavedVisibility;->visibility:I

    return-void
.end method
