.class final Lapp/patches/ui/JioPipHelper$SavedConstraint;
.super Ljava/lang/Object;
.source "JioPipHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SavedConstraint"
.end annotation


# instance fields
.field final bottomMargin:I

.field final bottomToBottom:I

.field final bottomToTop:I

.field final dimensionRatio:Ljava/lang/String;

.field final height:I

.field final topMargin:I

.field final topToBottom:I

.field final topToTop:I

.field final view:Landroid/view/View;

.field final width:I


# direct methods
.method constructor <init>(Landroid/view/View;IIIIIIIILjava/lang/String;)V
    .registers 11

    .line 847
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 848
    iput-object p1, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->view:Landroid/view/View;

    .line 849
    iput p2, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->width:I

    .line 850
    iput p3, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->height:I

    .line 851
    iput p4, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->topMargin:I

    .line 852
    iput p5, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->bottomMargin:I

    .line 853
    iput p6, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->topToTop:I

    .line 854
    iput p7, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->topToBottom:I

    .line 855
    iput p8, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->bottomToTop:I

    .line 856
    iput p9, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->bottomToBottom:I

    .line 857
    iput-object p10, p0, Lapp/patches/ui/JioPipHelper$SavedConstraint;->dimensionRatio:Ljava/lang/String;

    .line 858
    return-void
.end method
