.class final Lcom/miku/tc/CallLogController$CallRowRefs;
.super Ljava/lang/Object;
.source "CallLogController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/CallLogController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CallRowRefs"
.end annotation


# instance fields
.field arrowKey:I

.field detailTv:Landroid/widget/TextView;

.field dirIcon:Landroid/widget/ImageView;

.field fallbackMissed:Z

.field hdBadge:Landroid/widget/ImageView;

.field nameTv:Landroid/widget/TextView;

.field overlay:Landroid/view/View;

.field spamTv:Landroid/widget/TextView;

.field timeTv:Landroid/widget/TextView;

.field voBadge:Landroid/widget/ImageView;

.field voTag:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 751
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/miku/tc/CallLogController-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/CallLogController$CallRowRefs;-><init>()V

    return-void
.end method
