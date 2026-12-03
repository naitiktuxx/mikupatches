.class Lapp/patches/ui/JioPlayerSettingsHelper$10;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->bindHeaderSubject(Landroid/view/View;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clickTarget:Landroid/view/View;

.field final synthetic val$infoBtn:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 877
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$clickTarget:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$infoBtn:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 879
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$clickTarget:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$clickTarget:Landroid/view/View;

    if-eq v0, p1, :cond_0

    .line 880
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$clickTarget:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 881
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$infoBtn:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$infoBtn:Landroid/view/View;

    if-eq v0, p1, :cond_1

    .line 882
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$10;->val$infoBtn:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 884
    :cond_1
    :goto_0
    return-void
.end method
