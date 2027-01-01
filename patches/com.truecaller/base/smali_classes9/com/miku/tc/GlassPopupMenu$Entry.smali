.class final Lcom/miku/tc/GlassPopupMenu$Entry;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/GlassPopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final action:Ljava/lang/Runnable;

.field final dividerBefore:Z

.field final icon:Landroid/graphics/drawable/Drawable;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZLjava/lang/Runnable;)V
    .locals 0

    .line 814
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 815
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$Entry;->title:Ljava/lang/String;

    .line 816
    iput-object p2, p0, Lcom/miku/tc/GlassPopupMenu$Entry;->icon:Landroid/graphics/drawable/Drawable;

    .line 817
    iput-boolean p3, p0, Lcom/miku/tc/GlassPopupMenu$Entry;->dividerBefore:Z

    .line 818
    iput-object p4, p0, Lcom/miku/tc/GlassPopupMenu$Entry;->action:Ljava/lang/Runnable;

    .line 819
    return-void
.end method
