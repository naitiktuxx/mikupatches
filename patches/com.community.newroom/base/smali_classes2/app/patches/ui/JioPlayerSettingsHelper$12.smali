.class Lapp/patches/ui/JioPlayerSettingsHelper$12;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->showLandscapeOverlay(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeTab:[I

.field final synthetic val$contentList:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dismissAction:Ljava/lang/Runnable;

.field final synthetic val$playerRoot:Landroid/view/View;

.field final synthetic val$tabBars:[Landroid/view/View;

.field final synthetic val$tabTexts:[Landroid/widget/TextView;

.field final synthetic val$tabTitles:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;[I[Landroid/widget/TextView;[Landroid/view/View;Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1095
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabTitles:[Ljava/lang/String;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$activeTab:[I

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabTexts:[Landroid/widget/TextView;

    iput-object p4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabBars:[Landroid/view/View;

    iput-object p5, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$ctx:Landroid/content/Context;

    iput-object p7, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$playerRoot:Landroid/view/View;

    iput-object p8, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$dismissAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1097
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabTitles:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4

    .line 1098
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$activeTab:[I

    aget v2, v2, v0

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    move v3, v0

    .line 1099
    :goto_1
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$playerRoot:Landroid/view/View;

    invoke-static {v2}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_off_tab_color_ok

    if-nez v1, :cond_off_tab_color_ok

    const v4, -0x858179

    goto :goto_2

    :cond_off_tab_color_ok
    if-eqz v3, :cond_1

    const/4 v4, -0x1

    goto :goto_2

    :cond_1
    const v4, -0x615b4d

    :goto_2
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabTexts:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1100
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabTexts:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v3, :cond_2

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_2
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_3
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1101
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$tabBars:[Landroid/view/View;

    aget-object v2, v2, v1

    if-eqz v3, :cond_3

    move v3, v0

    goto :goto_4

    :cond_3
    const/4 v3, 0x4

    :goto_4
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1097
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1103
    :cond_4
    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1104
    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$activeTab:[I

    aget v1, v1, v0

    if-nez v1, :cond_5

    .line 1105
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$playerRoot:Landroid/view/View;

    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$dismissAction:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$300(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    goto :goto_5

    .line 1106
    :cond_5
    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$activeTab:[I

    aget v0, v1, v0

    .line 1110
    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$ctx:Landroid/content/Context;

    .line 1106
    if-ne v0, v3, :cond_6

    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$playerRoot:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_online_audio_sec

    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    invoke-static {v1, v2}, Lapp/patches/ui/OfflinePlayerBridge;->addOfflineAudioNote(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    goto :goto_after_audio_sec

    :cond_online_audio_sec
    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$dismissAction:Ljava/lang/Runnable;

    invoke-static {v1, v0, v2, v4, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$400(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V

    :goto_after_audio_sec
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$playerRoot:Landroid/view/View;

    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$dismissAction:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v4, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$500(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V

    goto :goto_5

    .line 1110
    :cond_6
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$playerRoot:Landroid/view/View;

    iget-object v2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$contentList:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$12;->val$dismissAction:Ljava/lang/Runnable;

    invoke-static {v1, v0, v2, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$600(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 1112
    :goto_5
    return-void
.end method
