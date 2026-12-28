.class public final Lapp/patches/ui/SettingsLayoutHelper;
.super Ljava/lang/Object;
.source "SettingsLayoutHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SettingsLayoutHelper"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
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

    .line 151
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 152
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 153
    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    :cond_0
    goto :goto_0

    .line 155
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    return-void

    .line 157
    :cond_2
    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 158
    if-eqz p1, :cond_3

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    .line 161
    const/4 p2, 0x0

    :goto_1
    if-ge p2, p1, :cond_7

    .line 162
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 164
    const/4 v2, 0x1

    if-ne p1, v2, :cond_4

    move v2, p3

    goto :goto_2

    .line 165
    :cond_4
    if-nez p2, :cond_5

    move v2, p4

    goto :goto_2

    .line 166
    :cond_5
    add-int/lit8 v2, p1, -0x1

    if-ne p2, v2, :cond_6

    move v2, p6

    goto :goto_2

    .line 167
    :cond_6
    move v2, p5

    .line 168
    :goto_2
    invoke-static {v1, v2}, Lapp/patches/ui/SettingsLayoutHelper;->setBg(Ljava/lang/Object;I)V

    .line 169
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 171
    :cond_7
    return-void
.end method

.method private static findExistingByTitle(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 317
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 318
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 319
    if-nez v1, :cond_1

    goto :goto_0

    .line 321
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

    .line 322
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "g"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 323
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    instance-of v2, v3, Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 324
    check-cast v3, Ljava/lang/String;

    .line 325
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    .line 326
    :cond_2
    return-object v1

    .line 330
    :cond_3
    goto :goto_1

    .line 329
    :catchall_0
    move-exception v1

    .line 331
    :goto_1
    goto :goto_0

    .line 332
    :cond_4
    return-object v0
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

    .line 114
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 115
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 116
    if-nez v1, :cond_1

    goto :goto_0

    .line 118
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

    .line 119
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "g"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 120
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    instance-of v2, v3, Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 121
    check-cast v3, Ljava/lang/String;

    .line 122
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

    .line 123
    :cond_2
    return-object v1

    .line 127
    :cond_3
    goto :goto_1

    .line 126
    :catchall_0
    move-exception v1

    .line 128
    :goto_1
    goto :goto_0

    .line 129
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

    .line 103
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 104
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 105
    invoke-static {v1}, Lapp/patches/ui/SettingsLayoutHelper;->getSettingType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 106
    if-eqz v2, :cond_1

    const-string v3, "LANGUAGE"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 107
    return-object v1

    .line 109
    :cond_1
    goto :goto_0

    .line 110
    :cond_2
    return-object v0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 43
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 44
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 45
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 46
    :catchall_0
    move-exception p0

    .line 47
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getNotificationsSummary(Landroid/content/Context;)Ljava/lang/String;
    .locals 11

    .line 133
    invoke-static {}, Lapp/patches/ui/SettingsLayoutHelper;->isHindi()Z

    move-result v0

    .line 135
    :try_start_0
    const-string v1, "app.patches.ui.PermissionsHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 136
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

    .line 137
    const-string v3, "\u092c\u0902\u0926"

    const-string v5, "Off"

    if-nez v2, :cond_1

    .line 138
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    return-object v3

    .line 140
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

    .line 141
    if-nez p0, :cond_3

    .line 142
    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v5

    :goto_1
    return-object v3

    .line 144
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

    .line 145
    :catchall_0
    move-exception p0

    .line 146
    const-string p0, ""

    return-object p0
.end method

.method private static getSettingType(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 94
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 96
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

    .line 97
    :catchall_0
    move-exception p0

    .line 98
    return-object v0
.end method

.method private static isHindi()Z
    .locals 1

    .line 26
    :try_start_0
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 27
    :catchall_0
    move-exception v0

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method private static newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;
    .locals 19

    .line 62
    :try_start_0
    const-string v0, "vw.b"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 63
    const-string v1, "com.transsion.usercenter.setting.bean.UserSettingType"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 64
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

    .line 68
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

    .line 69
    :catchall_0
    move-exception v0

    .line 70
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

    .line 71
    const/4 v0, 0x0

    return-object v0
.end method

.method public static openNotificationsActivity(Landroid/content/Context;)V
    .locals 2

    .line 336
    if-nez p0, :cond_0

    return-void

    .line 338
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "app.patches.ui.NotificationsActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 339
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 340
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 342
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    goto :goto_0

    .line 343
    :catchall_0
    move-exception p0

    .line 344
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

    .line 346
    :goto_0
    return-void
.end method

.method public static openReportIssue(Landroid/content/Context;)V
    .locals 6

    .line 349
    const-string v0, ""

    if-nez p0, :cond_0

    return-void

    .line 351
    :cond_0
    nop

    .line 353
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 354
    if-eqz v1, :cond_1

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 356
    :cond_1
    move-object v1, v0

    :goto_0
    goto :goto_1

    .line 355
    :catchall_0
    move-exception v1

    move-object v1, v0

    .line 357
    :goto_1
    :try_start_1
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    if-eqz v2, :cond_2

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v2, v0

    .line 358
    :goto_2
    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    if-eqz v3, :cond_3

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_3
    move-object v3, v0

    .line 359
    :goto_3
    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-eqz v4, :cond_4

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 361
    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 362
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 364
    :cond_5
    nop

    .line 366
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Miku version: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nAndroid version: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nPhone model: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 370
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://github.com/naitiktuxx/miku-release/issues/new?body="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 372
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 373
    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_6

    .line 374
    const/high16 v0, 0x10000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 376
    :cond_6
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 379
    goto :goto_5

    .line 377
    :catchall_1
    move-exception p0

    .line 378
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "openReportIssue failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SettingsLayoutHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :goto_5
    return-void
.end method

.method public static openTelegramUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 383
    const-string v0, "android.intent.action.VIEW"

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 384
    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 386
    const/high16 v1, 0x10000000

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 387
    const-string v3, "org.telegram.messenger"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 388
    instance-of v3, p0, Landroid/app/Activity;

    if-nez v3, :cond_1

    .line 389
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 391
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 392
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 393
    return-void

    .line 396
    :cond_2
    goto :goto_0

    .line 395
    :catchall_0
    move-exception v2

    .line 398
    :goto_0
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 399
    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_3

    .line 400
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 402
    :cond_3
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 405
    goto :goto_1

    .line 403
    :catchall_1
    move-exception p0

    .line 404
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "openTelegramUrl failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsLayoutHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    :goto_1
    return-void

    .line 383
    :cond_4
    :goto_2
    return-void
.end method

.method public static reorganize(Landroid/app/Activity;)V
    .locals 28

    .line 175
    move-object/from16 v0, p0

    const-string v1, "supportGroupItem"

    const-string v2, "communityItem"

    const-string v3, "reportIssueItem"

    const-string v4, "notificationsItem"

    const-string v5, "drawable"

    if-nez v0, :cond_0

    return-void

    .line 177
    :cond_0
    :try_start_0
    const-string v6, "c"

    invoke-static {v0, v6}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 178
    instance-of v7, v6, Ljava/util/List;

    if-nez v7, :cond_1

    return-void

    .line 179
    :cond_1
    check-cast v6, Ljava/util/List;

    .line 181
    const-string v7, "bg_radius_6_color_white_6p"

    invoke-static {v0, v7, v5}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 182
    const-string v7, "bg_radius_top_6_color_white_6p"

    invoke-static {v0, v7, v5}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 183
    const-string v7, "white_6"

    const-string v8, "color"

    invoke-static {v0, v7, v8}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    .line 184
    const-string v7, "bg_radius_bottom_6_color_white_6p"

    invoke-static {v0, v7, v5}, Lapp/patches/ui/SettingsLayoutHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    .line 186
    const-string v5, "currentVersionItem"

    invoke-static {v0, v5}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 187
    const-string v7, "officialWebsiteItem"

    invoke-static {v0, v7}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 188
    const-string v8, "oledModeItem"

    invoke-static {v0, v8}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 189
    invoke-static {v6}, Lapp/patches/ui/SettingsLayoutHelper;->findLanguageItem(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v9

    .line 190
    const-string v10, "pipModeItem"

    invoke-static {v0, v10}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 191
    const-string v15, "mediaControlsItem"

    invoke-static {v0, v15}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .line 192
    move-object/from16 v20, v8

    const-string v8, "nsfwContentItem"

    invoke-static {v0, v8}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 193
    move-object/from16 v21, v8

    const-string v8, "permissionsItem"

    invoke-static {v0, v8}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 194
    move-object/from16 v22, v8

    const-string v8, "hapticsItem"

    invoke-static {v0, v8}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 195
    move-object/from16 v23, v8

    const-string v8, "batterySaverItem"

    invoke-static {v0, v8}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 196
    move-object/from16 v24, v8

    const-string v8, "clearCacheItem"

    invoke-static {v0, v8}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 198
    invoke-static {v0, v4}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 199
    if-nez v16, :cond_2

    .line 200
    invoke-static {v6}, Lapp/patches/ui/SettingsLayoutHelper;->findExistingNotificationsItem(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v25, v8

    move-object/from16 v8, v16

    goto :goto_0

    .line 199
    :cond_2
    move-object/from16 v25, v8

    move-object/from16 v8, v16

    .line 202
    :goto_0
    invoke-static {}, Lapp/patches/ui/SettingsLayoutHelper;->isHindi()Z

    move-result v26

    .line 203
    if-nez v8, :cond_4

    .line 204
    invoke-static {v0}, Lapp/patches/ui/SettingsLayoutHelper;->getNotificationsSummary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v16

    .line 205
    if-eqz v26, :cond_3

    const-string v8, "\u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    goto :goto_1

    :cond_3
    const-string v8, "Notifications"

    :goto_1
    move-object/from16 v19, v8

    .line 204
    move/from16 v17, v14

    const/4 v14, 0x0

    move-object v8, v15

    const/4 v15, 0x0

    const/16 v18, 0x1

    invoke-static/range {v14 .. v19}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 206
    invoke-static {v0, v4, v14}, Lapp/patches/ui/SettingsLayoutHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    move-object v4, v8

    move-object v15, v14

    goto :goto_2

    .line 208
    :cond_4
    move/from16 v17, v14

    move-object v4, v15

    invoke-static {v0}, Lapp/patches/ui/SettingsLayoutHelper;->getNotificationsSummary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v8, v14}, Lapp/patches/ui/SettingsLayoutHelper;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v8

    .line 211
    :goto_2
    if-eqz v5, :cond_5

    .line 212
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->getInstalledVersionPillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lapp/patches/ui/SettingsLayoutHelper;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    :cond_5
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->isUpdateAvailable(Landroid/content/Context;)Z

    move-result v8

    .line 215
    if-eqz v7, :cond_6

    .line 216
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->getSettingRightText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v7, v14}, Lapp/patches/ui/SettingsLayoutHelper;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    :cond_6
    move v14, v8

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 222
    move-object/from16 v16, v10

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 223
    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    if-eqz v14, :cond_7

    if-eqz v7, :cond_7

    .line 225
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_7
    if-eqz v26, :cond_8

    const-string v5, "\u0910\u092a \u0914\u0930 \u0905\u092a\u0921\u0947\u091f"

    goto :goto_3

    :cond_8
    const-string v5, "App & Updates"

    :goto_3
    move-object/from16 v19, v2

    move-object/from16 v18, v3

    move-object v7, v9

    move/from16 v14, v17

    move-object/from16 v2, v21

    move-object/from16 v0, v23

    move-object/from16 v3, v24

    move-object/from16 v27, v25

    move-object v9, v5

    move-object/from16 v21, v6

    move-object/from16 v5, v20

    move-object/from16 v6, v22

    move-object/from16 v20, v1

    move-object/from16 v1, v16

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 231
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 232
    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 233
    invoke-interface {v10, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    if-eqz v26, :cond_9

    const-string v6, "\u0910\u092a \u090f\u0915\u094d\u0938\u0947\u0938"

    goto :goto_4

    :cond_9
    const-string v6, "App access"

    :goto_4
    move-object v9, v6

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 238
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 239
    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    if-eqz v26, :cond_a

    const-string v5, "\u0921\u093f\u0938\u094d\u092a\u094d\u0932\u0947"

    goto :goto_5

    :cond_a
    const-string v5, "Display"

    :goto_5
    move-object v9, v5

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 245
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 246
    invoke-interface {v10, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    if-eqz v26, :cond_b

    const-string v1, "\u092a\u094d\u0932\u0947\u092c\u0948\u0915"

    goto :goto_6

    :cond_b
    const-string v1, "Playback"

    :goto_6
    move-object v9, v1

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 252
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 253
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    if-eqz v26, :cond_c

    const-string v1, "\u0938\u093e\u092e\u0917\u094d\u0930\u0940"

    goto :goto_7

    :cond_c
    const-string v1, "Content"

    :goto_7
    move-object v9, v1

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 258
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 259
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 260
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    move-object/from16 v0, v27

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    if-eqz v26, :cond_d

    const-string v0, "\u0921\u093f\u0935\u093e\u0907\u0938 \u0914\u0930 \u0938\u094d\u091f\u094b\u0930\u0947\u091c"

    goto :goto_8

    :cond_d
    const-string v0, "Device & storage"

    :goto_8
    move-object v9, v0

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    move v0, v13

    move v1, v14

    .line 266
    move-object/from16 v2, p0

    move-object/from16 v3, v18

    invoke-static {v2, v3}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    const-string v5, "\u0938\u092e\u0938\u094d\u092f\u093e \u0915\u0940 \u0930\u093f\u092a\u094b\u0930\u094d\u091f \u0915\u0930\u0947\u0902"

    const-string v6, "Report an issue"

    if-nez v4, :cond_e

    .line 268
    move-object/from16 v7, v21

    :try_start_1
    invoke-static {v7, v6, v5}, Lapp/patches/ui/SettingsLayoutHelper;->findExistingByTitle(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_9

    .line 267
    :cond_e
    move-object/from16 v7, v21

    .line 270
    :goto_9
    if-nez v4, :cond_10

    .line 271
    const-string v14, ""

    .line 272
    if-eqz v26, :cond_f

    move-object/from16 v17, v5

    goto :goto_a

    :cond_f
    move-object/from16 v17, v6

    .line 271
    :goto_a
    move v15, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1

    invoke-static/range {v12 .. v17}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    move v12, v15

    .line 273
    invoke-static {v2, v3, v4}, Lapp/patches/ui/SettingsLayoutHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 276
    :cond_10
    move-object/from16 v3, v19

    invoke-static {v2, v3}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 277
    const-string v6, "\u0938\u092e\u0941\u0926\u093e\u092f"

    const-string v9, "Community"

    if-nez v5, :cond_11

    .line 278
    :try_start_2
    invoke-static {v7, v9, v6}, Lapp/patches/ui/SettingsLayoutHelper;->findExistingByTitle(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 280
    :cond_11
    if-nez v5, :cond_13

    .line 281
    const-string v15, ""

    .line 282
    if-eqz v26, :cond_12

    move-object/from16 v18, v6

    goto :goto_b

    :cond_12
    move-object/from16 v18, v9

    .line 281
    :goto_b
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x1

    move/from16 v16, v0

    invoke-static/range {v13 .. v18}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    move/from16 v13, v16

    .line 283
    invoke-static {v2, v3, v5}, Lapp/patches/ui/SettingsLayoutHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_c

    .line 280
    :cond_13
    move v13, v0

    .line 286
    :goto_c
    move-object/from16 v0, v20

    invoke-static {v2, v0}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 287
    const-string v6, "\u0938\u092a\u094b\u0930\u094d\u091f \u0917\u094d\u0930\u0941\u092a"

    const-string v9, "Support group"

    if-nez v3, :cond_14

    .line 288
    :try_start_3
    invoke-static {v7, v9, v6}, Lapp/patches/ui/SettingsLayoutHelper;->findExistingByTitle(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 290
    :cond_14
    if-nez v3, :cond_16

    .line 291
    const-string v16, ""

    .line 292
    if-eqz v26, :cond_15

    move-object/from16 v19, v6

    goto :goto_d

    :cond_15
    move-object/from16 v19, v9

    .line 291
    :goto_d
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x1

    move/from16 v17, v1

    invoke-static/range {v14 .. v19}, Lapp/patches/ui/SettingsLayoutHelper;->newEntity(ILjava/lang/Object;Ljava/lang/String;IILjava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    move/from16 v14, v17

    .line 293
    invoke-static {v2, v0, v3}, Lapp/patches/ui/SettingsLayoutHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_e

    .line 290
    :cond_16
    move v14, v1

    .line 296
    :goto_e
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 297
    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 298
    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 300
    if-eqz v26, :cond_17

    const-string v0, "\u0938\u0939\u093e\u092f\u0924\u093e"

    goto :goto_f

    :cond_17
    const-string v0, "Support"

    :goto_f
    move-object v9, v0

    invoke-static/range {v8 .. v14}, Lapp/patches/ui/SettingsLayoutHelper;->addCard(Ljava/util/List;Ljava/lang/String;Ljava/util/List;IIII)V

    .line 303
    invoke-interface {v7}, Ljava/util/List;->clear()V

    .line 304
    invoke-interface {v7, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 306
    const-string v0, "a"

    invoke-static {v2, v0}, Lapp/patches/ui/SettingsLayoutHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 307
    if-eqz v0, :cond_18

    .line 308
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "notifyDataSetChanged"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 309
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 313
    :cond_18
    goto :goto_10

    .line 311
    :catchall_0
    move-exception v0

    .line 312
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

    .line 314
    :goto_10
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 33
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 35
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

    .line 36
    :catchall_0
    move-exception p0

    .line 37
    return v0
.end method

.method private static setBg(Ljava/lang/Object;I)V
    .locals 6

    .line 76
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 78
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

    .line 79
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    goto :goto_0

    .line 80
    :catchall_0
    move-exception p0

    .line 82
    :goto_0
    return-void

    .line 76
    :cond_1
    :goto_1
    return-void
.end method

.method private static setContent(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 6

    .line 85
    if-nez p0, :cond_0

    return-void

    .line 87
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

    .line 88
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 90
    goto :goto_0

    .line 89
    :catchall_0
    move-exception p0

    .line 91
    :goto_0
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 53
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 54
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 55
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    goto :goto_0

    .line 56
    :catchall_0
    move-exception p0

    .line 58
    :goto_0
    return-void
.end method
