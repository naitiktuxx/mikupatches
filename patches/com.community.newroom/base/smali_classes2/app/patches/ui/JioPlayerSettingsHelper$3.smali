.class Lapp/patches/ui/JioPlayerSettingsHelper$3;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->attachControls(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$playerRoot:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 289
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$3;->val$playerRoot:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 291
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$3;->val$playerRoot:Landroid/view/View;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->openSettings(Landroid/view/View;I)V

    .line 292
    return-void
.end method
