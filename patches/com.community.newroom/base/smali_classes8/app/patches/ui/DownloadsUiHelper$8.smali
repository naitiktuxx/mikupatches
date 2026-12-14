.class Lapp/patches/ui/DownloadsUiHelper$8;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->createDownloadsEmptyView(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$retryFn:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1059
    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$8;->val$retryFn:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1062
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$8;->val$retryFn:Ljava/lang/Object;

    if-nez p1, :cond_0

    .line 1063
    return-void

    .line 1066
    :cond_0
    :try_start_0
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$8;->val$retryFn:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "invoke"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1067
    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$8;->val$retryFn:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1069
    goto :goto_0

    .line 1068
    :catchall_0
    move-exception p1

    .line 1070
    :goto_0
    return-void
.end method
