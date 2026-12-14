.class Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->onBindViewHolder(Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/MeUiHelper$WatchlistAdapter;

.field final synthetic val$itemCtx:Landroid/content/Context;

.field final synthetic val$ops:Ljava/lang/String;

.field final synthetic val$subjectId:Ljava/lang/String;

.field final synthetic val$subjectType:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lapp/patches/ui/MeUiHelper$WatchlistAdapter;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1719
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->this$0:Lapp/patches/ui/MeUiHelper$WatchlistAdapter;

    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$itemCtx:Landroid/content/Context;

    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$subjectId:Ljava/lang/String;

    iput-object p4, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$subjectType:Ljava/lang/Integer;

    iput-object p5, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$ops:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1722
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$itemCtx:Landroid/content/Context;

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$subjectId:Ljava/lang/String;

    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$subjectType:Ljava/lang/Integer;

    iget-object v2, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;->val$ops:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smopenMovieDetail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 1723
    return-void
.end method
