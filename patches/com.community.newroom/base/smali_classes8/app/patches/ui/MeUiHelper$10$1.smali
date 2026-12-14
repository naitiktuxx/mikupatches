.class Lapp/patches/ui/MeUiHelper$10$1;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/MeUiHelper$10;


# direct methods
.method constructor <init>(Lapp/patches/ui/MeUiHelper$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 972
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$10$1;->this$0:Lapp/patches/ui/MeUiHelper$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 975
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$10$1;->this$0:Lapp/patches/ui/MeUiHelper$10;

    iget-object v0, v0, Lapp/patches/ui/MeUiHelper$10;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smapplyCarouselVisuals(Landroidx/recyclerview/widget/RecyclerView;Z)I

    .line 976
    return-void
.end method
