.class final Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerV2FixesHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SeasonTabClickListener"
.end annotation


# instance fields
.field private final fragRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final seasonNum:I

.field private final tabBars:[Landroid/view/View;

.field private final tabIndex:I

.field private final tabTexts:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/lang/Object;II[Landroid/widget/TextView;[Landroid/view/View;)V
    .locals 1

    .line 1132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1133
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->fragRef:Ljava/lang/ref/WeakReference;

    .line 1134
    iput p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabIndex:I

    .line 1135
    iput p3, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->seasonNum:I

    .line 1136
    iput-object p4, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabTexts:[Landroid/widget/TextView;

    .line 1137
    iput-object p5, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabBars:[Landroid/view/View;

    .line 1138
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1142
    const/4 p1, 0x0

    move v0, p1

    :goto_0
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabTexts:[Landroid/widget/TextView;

    array-length v1, v1

    if-ge v0, v1, :cond_5

    .line 1143
    iget v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabIndex:I

    if-ne v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    move v1, p1

    .line 1144
    :goto_1
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabTexts:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    if-eqz v2, :cond_2

    .line 1145
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabTexts:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    if-eqz v1, :cond_1

    const/4 v3, -0x1

    goto :goto_2

    :cond_1
    const v3, -0x73000001

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1147
    :cond_2
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabBars:[Landroid/view/View;

    aget-object v2, v2, v0

    if-eqz v2, :cond_4

    .line 1148
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->tabBars:[Landroid/view/View;

    aget-object v2, v2, v0

    if-eqz v1, :cond_3

    move v1, p1

    goto :goto_3

    :cond_3
    const/4 v1, 0x4

    :goto_3
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1142
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1151
    :cond_5
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->fragRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 1152
    if-eqz p1, :cond_6

    .line 1154
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "switchSeasonFromTab"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1155
    iget v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;->seasonNum:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 1156
    :catchall_0
    move-exception p1

    :goto_4
    nop

    .line 1158
    :cond_6
    return-void
.end method
