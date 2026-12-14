.class Lapp/patches/ui/MeUiHelper$2;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->setupMeFragment(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 292
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 295
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$2;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->openOfficialWebsite(Landroid/content/Context;)V

    .line 296
    return-void
.end method
