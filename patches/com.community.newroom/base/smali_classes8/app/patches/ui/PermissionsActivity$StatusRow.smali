.class final Lapp/patches/ui/PermissionsActivity$StatusRow;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PermissionsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StatusRow"
.end annotation


# instance fields
.field final badge:Landroid/widget/TextView;

.field final root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    .line 829
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 830
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$StatusRow;->root:Landroid/view/View;

    .line 831
    iput-object p2, p0, Lapp/patches/ui/PermissionsActivity$StatusRow;->badge:Landroid/widget/TextView;

    .line 832
    return-void
.end method
