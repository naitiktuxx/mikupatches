.class final Lapp/patches/ui/NotificationsActivity$SwitchRow;
.super Ljava/lang/Object;
.source "NotificationsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/NotificationsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SwitchRow"
.end annotation


# instance fields
.field final clickRow:Landroid/view/View;

.field final iconView:Landroid/view/View;

.field final root:Landroid/view/View;

.field final textColumn:Landroid/view/View;

.field final toggle:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    .line 36
    iput-object p2, p0, Lapp/patches/ui/NotificationsActivity$SwitchRow;->clickRow:Landroid/view/View;

    .line 37
    iput-object p3, p0, Lapp/patches/ui/NotificationsActivity$SwitchRow;->iconView:Landroid/view/View;

    .line 38
    iput-object p4, p0, Lapp/patches/ui/NotificationsActivity$SwitchRow;->textColumn:Landroid/view/View;

    .line 39
    iput-object p5, p0, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    .line 40
    return-void
.end method
