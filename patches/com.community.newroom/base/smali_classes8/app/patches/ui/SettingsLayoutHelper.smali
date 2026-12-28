.class public final Lapp/patches/ui/SettingsLayoutHelper;
.super Ljava/lang/Object;
.source "SettingsLayoutHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SettingsLayoutHelper"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method private static addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;IIII)V"
        }
    .end annotation

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 149
    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    :cond_0
    goto :goto_0

    .line 151
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    return-void

    .line 153
    :cond_2
    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 154
    if-eqz p1, :cond_3

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    .line 157
    const/4 p2, 0x0

    :goto_1
    if-ge p2, p1, :cond_7

    .line 158
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 160
    const/4 v2, 0x1

    if-ne p1, v2, :cond_4

    move v2, p3

    goto :goto_2

    .line 161
    :cond_4
    if-nez p2, :cond_5

    move v2, p4

    goto :goto_2

    .line 162
    :cond_5
    add-int/lit8 v2, p1, -0x1

    if-ne p2, v2, :cond_6

    move v2, p6

    goto :goto_2

    .line 163
    :cond_6
    move v2, p5

    .line 164
    :goto_2
    invoke-static {v1, v2}, Lapp/patches/ui/SettingsLayoutHelper;->setBg(Ljava/lang/Object;I)V

    .line 165
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 167
    :cond_7
    return-void
.end method

.method private static findExistingNotificationsItem(Ljava/util/List;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 110
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 111
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 112
    if-nez v1, :cond_1

    goto :goto_0

    .line 114
    :cond_1
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "k"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 115
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "g"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 116
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    instance-of v2, v3, Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 117
    check-cast v3, Ljava/lang/String;

    .line 118
    const-string v2, "Notifications"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "\u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    .line 119
    :cond_2
    return-object v1

    .line 123
    :cond_3
    goto :goto_1

    .line 122
    :catchall_0
    move-exception v1

    .line 124
    :goto_1
    goto :goto_0

    .line 125
    :cond_4
    return-object v0
.end method

.method private static findLanguageItem(Ljava/util/List;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 99
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 100
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 101
    invoke-static {v1}, Lapp/patches/ui/SettingsLayoutHelper;->getSettingType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 102
    if-eqz v2, :cond_1

    const-string v3, "LANGUAGE"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 103
    return-object v1

    .line 105
    :cond_1
    goto :goto_0

    .line 106
    :cond_2
    return-object v0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 39
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 40
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 41
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getNotificationsSummary(Landroid/content/Context;)Ljava/lang/String;
    .locals 11

    .line 129
    invoke-static {}, Lapp/patches/ui/SettingsLayoutHelper;->isHindi()Z

    move-result v0

    .line 131
    :try_start_0
    const-string v1, "app.patches.ui.PermissionsHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 132
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isSystemNotificationsEnabled"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v4, [Ljava/lang/Object;

    aput-object p0, v5, v7

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    const-string v3, "\u092c\u0902\u0926"

    const-string v5, "Off"

    if-nez v2, :cond_1

    .line 134
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    return-object v3

    .line 136
    :cond_1
    :try_start_1
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v8, "isMasterNotificationsEnabled"

    new-array v9, v4, [Ljava/lang/Class;

    const-class v10, Landroid/content/Context;

    aput-object v10, v9, v7

    invoke-virtual {v1, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v7

    invoke-virtual {v1, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 137
    if-nez p0, :cond_3

    .line 138
    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v5

    :goto_1
    return-object v3

    .line 140
    :cond_3
    if-eqz v0, :cond_4

    const-string p0, "\u091a\u093e\u0932\u0942"

    goto :goto_2

    :cond_4
    const-string p0, "On"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    return-object p0

    .line 141
    :catchall_0
    move-exception p0

    .line 142
    const-string p0, ""

    return-object p0
.end method

.method private static getSettingType(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 90
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 92
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "j"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 93
    :catchall_0
    move-exception p0

    .line 94
    return-object v0
.end method

.method private static isHindi()Z
    .locals 1

    .line 22
    :try_start_0
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 23
    :catchall_0
    move-exception v0

    .line 24
    const/4 v0, 0x0

    return v0
.end method

.method private static newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;
    .locals 19

    .line 58
    :try_start_0
    const-string v0, "vw.b"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 59
    const-string v1, "com.transsion.usercenter.setting.bean.UserSettingType"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 60
    const/16 v2, 0xa

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v6, 0x1

    aput-object v1, v3, v6

    const-class v1, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v1, v3, v7

    const-class v8, Ljava/lang/Integer;

    const/4 v9, 0x3

    aput-object v8, v3, v9

    const/4 v8, 0x4

    aput-object v4, v3, v8

    const/4 v4, 0x5

    aput-object v1, v3, v4

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x6

    aput-object v1, v3, v10

    const/4 v11, 0x7

    aput-object v1, v3, v11

    const/16 v12, 0x8

    aput-object v1, v3, v12

    const/16 v13, 0x9

    aput-object v1, v3, v13

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 64
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v18

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v5

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    aput-object v3, v2, v9

    aput-object v14, v2, v8

    aput-object p5, v2, v4

    aput-object v15, v2, v10

    aput-object v16, v2, v11

    aput-object v17, v2, v12

    aput-object v18, v2, v13

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 65
    :catchall_0
    move-exception v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to construct vw.b: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsLayoutHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    const/4 v0, 0x0

    return-object v0
.end method

.method public static openNotificationsActivity(Landroid/content/Context;)V
    .locals 2

    .line 275
    if-nez p0, :cond_0

    return-void

    .line 277
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "app.patches.ui.NotificationsActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 278
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 279
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 281
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    goto :goto_0

    .line 282
    :catchall_0
    move-exception p0

    .line 283
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "openNotificationsActivity failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SettingsLayoutHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :goto_0
    return-void
.end method

.method public static reorganize(Landroid/app/Activity;)V
    .locals 25

    .line 171
    move-object/from16 v0, p0

    const-string v1, "notificationsItem"

    const-string v2, "drawable"

    if-nez v0, :cond_0

    return-void

    .line 173
    :cond_0
    :try_start_0
    const-string v3, "c"

    invoke-static {v0, v3}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 174
    instance-of v4, v3, Ljava/util/List;

    if-nez v4, :cond_1

    return-void

    .line 175
    :cond_1
    check-cast v3, Ljava/util/List;

    .line 177
    const-string v4, "bg_radius_6_color_white_6p"

    invoke-static {v0, v4, v2}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 178
    const-string v4, "bg_radius_top_6_color_white_6p"

    invoke-static {v0, v4, v2}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    .line 179
    const-string v4, "white_6"

    const-string v5, "color"

    invoke-static {v0, v4, v5}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 180
    const-string v4, "bg_radius_bottom_6_color_white_6p"

    invoke-static {v0, v4, v2}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 182
    const-string v2, "currentVersionItem"

    invoke-static {v0, v2}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 183
    const-string v4, "officialWebsiteItem"

    invoke-static {v0, v4}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 184
    const-string v5, "oledModeItem"

    invoke-static {v0, v5}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 185
    invoke-static {v3}, Lapp/patches/ui/SettingsLayoutHelper;->findLanguageItem(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    .line 186
    const-string v7, "pipModeItem"

    invoke-static {v0, v7}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 187
    const-string v12, "mediaControlsItem"

    invoke-static {v0, v12}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 188
    const-string v13, "nsfwContentItem"

    invoke-static {v0, v13}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 189
    const-string v14, "permissionsItem"

    invoke-static {v0, v14}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 190
    const-string v15, "hapticsItem"

    invoke-static {v0, v15}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .line 191
    move-object/from16 v17, v5

    const-string v5, "batterySaverItem"

    invoke-static {v0, v5}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 192
    move-object/from16 v18, v5

    const-string v5, "clearCacheItem"

    invoke-static {v0, v5}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 194
    invoke-static {v0, v1}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 195
    if-nez v16, :cond_2

    .line 196
    invoke-static {v3}, Lapp/patches/ui/SettingsLayoutHelper;->findExistingNotificationsItem(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v19, v5

    move-object/from16 v5, v16

    goto :goto_0

    .line 195
    :cond_2
    move-object/from16 v19, v5

    move-object/from16 v5, v16

    .line 198
    :goto_0
    invoke-static {}, Lapp/patches/ui/SettingsLayoutHelper;->isHindi()Z

    move-result v20

    .line 199
    if-nez v5, :cond_4

    .line 200
    move-object v5, v13

    invoke-static {v0}, Lapp/patches/ui/SettingsLayoutHelper;->getNotificationsSummary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    .line 201
    if-eqz v20, :cond_3

    const-string v16, "\u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    goto :goto_1

    :cond_3
    const-string v16, "Notifications"

    .line 200
    :goto_1
    move-object/from16 v21, v14

    move v14, v11

    const/4 v11, 0x0

    move-object/from16 v22, v12

    const/4 v12, 0x0

    move-object/from16 v23, v15

    const/4 v15, 0x1

    move-object/from16 v24, v21

    move-object/from16 v21, v3

    move-object/from16 v3, v24

    move-object/from16 v24, v23

    invoke-static/range {v11 .. v16}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 202
    invoke-static {v0, v1, v11}, Lapp/patches/ui/SettingsLayoutHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    move-object v12, v5

    move-object v13, v11

    move-object/from16 v1, v22

    goto :goto_2

    .line 204
    :cond_4
    move-object/from16 v21, v3

    move-object v1, v12

    move-object v12, v13

    move-object v3, v14

    move-object/from16 v24, v15

    move v14, v11

    invoke-static {v0}, Lapp/patches/ui/SettingsLayoutHelper;->getNotificationsSummary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v11}, Lapp/patches/ui/SettingsLayoutHelper;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v13, v5

    .line 207
    :goto_2
    if-eqz v2, :cond_5

    .line 208
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->getInstalledVersionPillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lapp/patches/ui/SettingsLayoutHelper;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    .line 210
    :cond_5
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->isUpdateAvailable(Landroid/content/Context;)Z

    move-result v5

    .line 211
    if-eqz v4, :cond_6

    .line 212
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->getSettingRightText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v11}, Lapp/patches/ui/SettingsLayoutHelper;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    :cond_6
    move v11, v5

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 218
    move-object v15, v7

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 219
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    if-eqz v11, :cond_7

    if-eqz v4, :cond_7

    .line 221
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    :cond_7
    if-eqz v20, :cond_8

    const-string v2, "\u0910\u092a \u0914\u0930 \u0905\u092a\u0921\u0947\u091f"

    goto :goto_3

    :cond_8
    const-string v2, "App & Updates"

    :goto_3
    move-object v4, v6

    move v11, v14

    move-object/from16 v14, v18

    move-object/from16 v0, v19

    move-object v6, v2

    move-object/from16 v2, v17

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 227
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 228
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    if-eqz v20, :cond_9

    const-string v2, "\u0921\u093f\u0938\u094d\u092a\u094d\u0932\u0947"

    goto :goto_4

    :cond_9
    const-string v2, "Display"

    :goto_4
    move-object v6, v2

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 234
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 235
    invoke-interface {v7, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 236
    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    if-eqz v20, :cond_a

    const-string v1, "\u092a\u094d\u0932\u0947\u092c\u0948\u0915"

    goto :goto_5

    :cond_a
    const-string v1, "Playback"

    :goto_5
    move-object v6, v1

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 241
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 242
    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    if-eqz v20, :cond_b

    const-string v1, "\u0938\u093e\u092e\u0917\u094d\u0930\u0940"

    goto :goto_6

    :cond_b
    const-string v1, "Content"

    :goto_6
    move-object v6, v1

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 247
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 248
    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    invoke-interface {v7, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    if-eqz v20, :cond_c

    const-string v1, "\u0910\u092a \u090f\u0915\u094d\u0938\u0947\u0938"

    goto :goto_7

    :cond_c
    const-string v1, "App access"

    :goto_7
    move-object v6, v1

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 254
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 255
    move-object/from16 v1, v24

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 256
    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    if-eqz v20, :cond_d

    const-string v0, "\u0921\u093f\u0935\u093e\u0907\u0938 \u0914\u0930 \u0938\u094d\u091f\u094b\u0930\u0947\u091c"

    goto :goto_8

    :cond_d
    const-string v0, "Device & storage"

    :goto_8
    move-object v6, v0

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 261
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->clear()V

    .line 262
    move-object/from16 v3, v21

    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 264
    const-string v0, "a"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 265
    if-eqz v0, :cond_e

    .line 266
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "notifyDataSetChanged"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 267
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 271
    :cond_e
    goto :goto_9

    .line 269
    :catchall_0
    move-exception v0

    .line 270
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reorganize failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsLayoutHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :goto_9
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 29
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 31
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 32
    :catchall_0
    move-exception p0

    .line 33
    return v0
.end method

.method private static setBg(Ljava/lang/Object;I)V
    .locals 6

    .line 72
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 74
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "l"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Integer;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 75
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    goto :goto_0

    .line 76
    :catchall_0
    move-exception p0

    .line 78
    :goto_0
    return-void

    .line 72
    :cond_1
    :goto_1
    return-void
.end method

.method private static setContent(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 6

    .line 81
    if-nez p0, :cond_0

    return-void

    .line 83
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "m"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 84
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    goto :goto_0

    .line 85
    :catchall_0
    move-exception p0

    .line 87
    :goto_0
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 49
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 50
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 51
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    goto :goto_0

    .line 52
    :catchall_0
    move-exception p0

    .line 54
    :goto_0
    return-void
.end method
