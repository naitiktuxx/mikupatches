.class public final Lapp/patches/ui/MikuUpdateHelper;
.super Ljava/lang/Object;
.source "MikuUpdateHelper.java"


# static fields
.field private static final CHECK_COOLDOWN_MS:J = 0x9c4L

.field private static final DOTTED_VER_PAT:Ljava/util/regex/Pattern;

.field private static final INT_PAT:Ljava/util/regex/Pattern;

.field private static final KEY_CACHED_LOCAL_CODE:Ljava/lang/String; = "cached_local_code"

.field private static final KEY_CACHED_LOCAL_VER:Ljava/lang/String; = "cached_local_ver"

.field private static final KEY_ETAG:Ljava/lang/String; = "etag"

.field private static final KEY_LAST_CHECK_MS:Ljava/lang/String; = "last_check_ms"

.field private static final KEY_REMOTE_TAG:Ljava/lang/String; = "remote_tag"

.field private static final KEY_REMOTE_VER:Ljava/lang/String; = "remote_ver"

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final NET_EXEC:Ljava/util/concurrent/ExecutorService;

.field public static final OFFICIAL_WEBSITE_URL:Ljava/lang/String; = "https://naitiktuxx.github.io/mikupatches/"

.field private static final PREFS_NAME:Ljava/lang/String; = "miku_update_prefs"

.field public static final RELEASE_API_URL:Ljava/lang/String; = "https://api.github.com/repos/naitiktuxx/miku-release/releases/latest"

.field private static volatile sInFlight:Z

.field private static sSettingActRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lapp/patches/ui/MikuUpdateHelper;->MAIN_HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsInFlight(Z)V
    .locals 0

    sput-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smnotifyUi(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->notifyUi(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 49
    const-string v0, "(\\d+(?:\\.\\d+)+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->DOTTED_VER_PAT:Ljava/util/regex/Pattern;

    .line 50
    const-string v0, "(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->INT_PAT:Ljava/util/regex/Pattern;

    .line 52
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->NET_EXEC:Ljava/util/concurrent/ExecutorService;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 54
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    return-void
.end method

.method public static checkForUpdateAsync(Landroid/content/Context;Z)V
    .locals 12

    .line 213
    if-nez p0, :cond_0

    .line 214
    return-void

    .line 216
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    .line 217
    if-nez v6, :cond_1

    .line 218
    return-void

    .line 220
    :cond_1
    sget-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    if-eqz p0, :cond_2

    .line 221
    return-void

    .line 223
    :cond_2
    const-string p0, "miku_update_prefs"

    const/4 v0, 0x0

    invoke-virtual {v6, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 224
    invoke-static {v6}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 225
    invoke-static {v6}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionCode(Landroid/content/Context;)J

    move-result-wide v4

    .line 226
    const-string p0, "cached_local_ver"

    const-string v2, ""

    invoke-interface {v3, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 227
    const-string v7, "cached_local_code"

    const-wide/16 v8, -0x1

    invoke-interface {v3, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 228
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v9, 0x1

    if-eqz p0, :cond_3

    cmp-long p0, v4, v7

    if-eqz p0, :cond_4

    :cond_3
    move v0, v9

    .line 230
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 231
    const-string p0, "last_check_ms"

    const-wide/16 v10, 0x0

    invoke-interface {v3, p0, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 232
    if-nez p1, :cond_5

    if-nez v0, :cond_5

    sub-long/2addr v7, v10

    const-wide/16 p0, 0x9c4

    cmp-long p0, v7, p0

    if-gez p0, :cond_5

    .line 233
    return-void

    .line 236
    :cond_5
    sput-boolean v9, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    .line 237
    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    const-string p0, "etag"

    invoke-interface {v3, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 239
    :goto_0
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->NET_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lapp/patches/ui/MikuUpdateHelper$1;

    invoke-direct/range {v0 .. v6}, Lapp/patches/ui/MikuUpdateHelper$1;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;JLandroid/content/Context;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 324
    return-void
.end method

.method public static getCachedRemoteVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 121
    const-string v0, ""

    if-nez p0, :cond_0

    .line 122
    return-object v0

    .line 125
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "miku_update_prefs"

    .line 126
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 127
    const-string v1, "remote_ver"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    if-eqz p0, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    .line 129
    :catchall_0
    move-exception p0

    .line 130
    return-object v0
.end method

.method public static getLocalVersionCode(Landroid/content/Context;)J
    .locals 2

    .line 105
    if-eqz p0, :cond_2

    .line 107
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 108
    if-eqz p0, :cond_1

    .line 109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 110
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0

    .line 112
    :cond_0
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, p0

    return-wide v0

    .line 115
    :cond_1
    goto :goto_0

    .line 114
    :catchall_0
    move-exception p0

    .line 117
    :cond_2
    :goto_0
    const-wide/32 v0, 0x55d9922

    return-wide v0
.end method

.method public static getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 88
    if-eqz p0, :cond_2

    .line 90
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 91
    if-eqz p0, :cond_1

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 92
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 94
    return-object v0

    .line 96
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 99
    :cond_1
    goto :goto_0

    .line 98
    :catchall_0
    move-exception p0

    .line 101
    :cond_2
    :goto_0
    const-string p0, "2.0"

    return-object p0
.end method

.method public static getInstalledVersionPillText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "v2.0"

    return-object p0
.end method

.method public static getSettingRightText(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 198
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->isUpdateAvailable(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 199
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u0905\u092a\u0921\u0947\u091f \u0921\u093e\u0909\u0928\u0932\u094b\u0921"

    goto :goto_0

    :cond_0
    const-string p0, "Download Update"

    :goto_0
    return-object p0

    .line 201
    :cond_1
    const-string p0, "naitiktuxx.github.io"

    return-object p0
.end method

.method public static getSettingTitleText(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u0905\u092a\u0921\u0947\u091f \u0909\u092a\u0932\u092c\u094d\u0927"

    return-object p0

    :cond_0
    const-string p0, "Update Available"

    return-object p0
.end method

.method public static isHindi()Z
    .locals 2

    .line 62
    :try_start_0
    const-string v0, "hi"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 63
    :catchall_0
    move-exception v0

    .line 64
    const/4 v0, 0x0

    return v0
.end method

.method public static isUpdateAvailable(Landroid/content/Context;)Z
    .locals 5

    .line 135
    const-string v0, ""

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 136
    return v1

    .line 139
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "miku_update_prefs"

    .line 140
    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 141
    const-string v3, "remote_ver"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 142
    const-string v4, "remote_tag"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-static {p0, v0, v3}, Lapp/patches/ui/MikuUpdateHelper;->isVersionMismatch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 144
    :catchall_0
    move-exception p0

    .line 145
    return v1
.end method

.method private static isVersionMismatch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    .line 150
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    return v1

    .line 153
    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 154
    :goto_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 155
    return v1

    .line 157
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 158
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionCode(Landroid/content/Context;)J

    move-result-wide v2

    .line 160
    const-string p0, "."

    invoke-virtual {p2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    const-wide/32 v4, 0x186a0

    const/4 v6, 0x1

    if-eqz p0, :cond_3

    .line 161
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 162
    return v6

    .line 166
    :cond_3
    :try_start_0
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 167
    cmp-long p0, v7, v4

    if-ltz p0, :cond_4

    .line 168
    cmp-long p0, v7, v2

    if-gtz p0, :cond_5

    .line 169
    return v6

    .line 171
    :cond_4
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_5

    .line 172
    return v6

    .line 178
    :cond_5
    goto :goto_1

    .line 174
    :catchall_0
    move-exception p0

    .line 175
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 176
    return v6

    .line 182
    :cond_6
    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_8

    .line 183
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->INT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 184
    :goto_2
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 186
    :try_start_1
    invoke-virtual {p0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 187
    cmp-long v0, p1, v4

    if-ltz v0, :cond_7

    cmp-long p1, p1, v2

    if-gtz p1, :cond_7

    .line 188
    return v6

    .line 190
    :catchall_1
    move-exception p1

    .line 191
    :cond_7
    goto :goto_2

    .line 194
    :cond_8
    return v1
.end method

.method public static normalizeVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 69
    const-string v0, ""

    if-nez p0, :cond_0

    .line 70
    return-object v0

    .line 72
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 73
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 74
    return-object v0

    .line 76
    :cond_1
    sget-object v1, Lapp/patches/ui/MikuUpdateHelper;->DOTTED_VER_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 77
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 78
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :cond_2
    sget-object v1, Lapp/patches/ui/MikuUpdateHelper;->INT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 81
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 82
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 84
    :cond_3
    return-object v0
.end method

.method private static notifyUi(Landroid/content/Context;)V
    .locals 5

    .line 328
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.MeUiHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 329
    const-string v2, "onUpdateCheckFinished"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 330
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    goto :goto_0

    .line 331
    :catchall_0
    move-exception p0

    .line 334
    :goto_0
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSettingActRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    .line 335
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSettingActRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    .line 336
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 337
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 339
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "onMikuUpdateStateChanged"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 341
    goto :goto_1

    .line 340
    :catchall_1
    move-exception p0

    .line 344
    :cond_0
    :goto_1
    return-void
.end method

.method public static openCurrentReleasePage(Landroid/content/Context;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionCode(Landroid/content/Context;)J

    move-result-wide v1

    const-string v3, "2.0"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-wide/32 v3, 0x55d9922

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    const-string v0, "v2.0-23"

    goto :goto_0

    :cond_1
    const-wide/32 v3, 0x55d993a

    cmp-long v5, v1, v3

    if-nez v5, :cond_2

    const-string v0, "v2.0-24"

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://github.com/naitiktuxx/miku-release/releases/tag/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static openLatestReleasePage(Landroid/content/Context;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "miku_update_prefs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "remote_tag"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v0, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://github.com/naitiktuxx/miku-release/releases/tag/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "https://github.com/naitiktuxx/miku-release/releases/latest"

    :goto_0
    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static openOfficialWebsite(Landroid/content/Context;)V
    .locals 1

    const-string v0, "https://naitiktuxx.github.io/mikupatches/"

    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_1

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method public static syncOnSettingResume(Landroid/app/Activity;)V
    .locals 1

    .line 205
    if-nez p0, :cond_0

    .line 206
    return-void

    .line 208
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->sSettingActRef:Ljava/lang/ref/WeakReference;

    .line 209
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->checkForUpdateAsync(Landroid/content/Context;Z)V

    .line 210
    return-void
.end method
