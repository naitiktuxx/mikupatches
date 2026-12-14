.class Lapp/patches/ui/MeUiHelper$12;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->queryTopContinueWatchingSync(Landroid/content/Context;I)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 5

    .line 1166
    const-string v0, "getTimeStamp"

    const-wide/16 v1, 0x0

    invoke-static {p2, v0, v1, v2}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v3

    .line 1167
    invoke-static {p1, v0, v1, v2}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide p1

    .line 1168
    cmp-long p1, v3, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
