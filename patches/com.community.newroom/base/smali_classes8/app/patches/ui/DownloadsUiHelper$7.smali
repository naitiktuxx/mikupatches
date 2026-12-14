.class Lapp/patches/ui/DownloadsUiHelper$7;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->createDownloadsEmptyView(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 983
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 986
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->access$200(Landroid/view/View;)V

    .line 987
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 991
    return-void
.end method
