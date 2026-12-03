.class Lapp/patches/ui/JioPlayerSettingsHelper$16;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->showPortraitBottomSheet(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeTab:[I

.field final synthetic val$idx:I

.field final synthetic val$refreshContent:Ljava/lang/Runnable;


# direct methods
.method constructor <init>([IILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1273
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$16;->val$activeTab:[I

    iput p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$16;->val$idx:I

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$16;->val$refreshContent:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1275
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$16;->val$activeTab:[I

    const/4 v0, 0x0

    iget v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$16;->val$idx:I

    aput v1, p1, v0

    .line 1276
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$16;->val$refreshContent:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1277
    return-void
.end method
