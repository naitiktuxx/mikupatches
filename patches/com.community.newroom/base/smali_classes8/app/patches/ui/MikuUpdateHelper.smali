.class public final Lapp/patches/ui/MikuUpdateHelper;
.super Ljava/lang/Object;
.source "MikuUpdateHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/MikuUpdateHelper$FetchResult;
    }
.end annotation


# static fields
.field private static final CHECK_COOLDOWN_MS:J = 0x9c4L

.field private static final INT_PAT:Ljava/util/regex/Pattern;

.field private static final KEY_CACHED_LOCAL_CODE:Ljava/lang/String; = "cached_local_code"

.field private static final KEY_CACHED_LOCAL_VER:Ljava/lang/String; = "cached_local_ver"

.field private static final KEY_ETAG:Ljava/lang/String; = "etag"

.field private static final KEY_LAST_CHECK_MS:Ljava/lang/String; = "last_check_ms"

.field private static final KEY_REMOTE_TAG:Ljava/lang/String; = "remote_tag"

.field private static final KEY_REMOTE_VER:Ljava/lang/String; = "remote_ver"

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final METADATA_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/naitiktuxx/miku-release/metadata/latest.json"

.field private static final NET_EXEC:Ljava/util/concurrent/ExecutorService;

.field public static final OFFICIAL_WEBSITE_URL:Ljava/lang/String; = "https://naitiktuxx.github.io/mikupatches/"

.field private static final PREFS_NAME:Ljava/lang/String; = "miku_update_prefs"

.field private static final PRERELEASE_PAT:Ljava/util/regex/Pattern;

.field public static final RELEASE_API_URL:Ljava/lang/String; = "https://api.github.com/repos/naitiktuxx/miku-release/releases/latest"

.field private static final RELEASE_LATEST_URL:Ljava/lang/String; = "https://github.com/naitiktuxx/miku-release/releases/latest"

.field private static final STRICT_VER_PAT:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "MikuUpdateHelper"

.field private static volatile sInFlight:Z

.field private static volatile sSessionCheckSucceeded:Z

.field private static volatile sSessionRemoteTag:Ljava/lang/String;

.field private static volatile sSessionRemoteVer:Ljava/lang/String;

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

.method static bridge synthetic -$$Nest$sfgetsSessionRemoteTag()Ljava/lang/String;
    .locals 1

    sget-object v0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteTag:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsInFlight(Z)V
    .locals 0

    sput-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsSessionCheckSucceeded(Z)V
    .locals 0

    sput-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionCheckSucceeded:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsSessionRemoteTag(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteTag:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsSessionRemoteVer(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteVer:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smisCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/MikuUpdateHelper;->isCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smnotifyUi(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->notifyUi(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsafeLog(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->safeLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtryFetchJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lapp/patches/ui/MikuUpdateHelper$FetchResult;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/MikuUpdateHelper;->tryFetchJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smtryFetchRedirectTag(Ljava/lang/String;Ljava/lang/String;)Lapp/patches/ui/MikuUpdateHelper$FetchResult;
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/MikuUpdateHelper;->tryFetchRedirectTag(Ljava/lang/String;Ljava/lang/String;)Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 47
    const-string v0, "^[vV]?(\\d+(?:\\.\\d+)*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->STRICT_VER_PAT:Ljava/util/regex/Pattern;

    .line 48
    const-string v0, "(?:^|[-._])(alpha|beta|rc|dev|pre|preview|canary|nightly|snapshot)\\b"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->PRERELEASE_PAT:Ljava/util/regex/Pattern;

    .line 52
    const-string v0, "(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->INT_PAT:Ljava/util/regex/Pattern;

    .line 54
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->NET_EXEC:Ljava/util/concurrent/ExecutorService;

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 57
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    .line 58
    sput-boolean v0, Lapp/patches/ui/MikuUpdateHelper;->sSessionCheckSucceeded:Z

    .line 59
    const-string v0, ""

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteVer:Ljava/lang/String;

    .line 60
    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteTag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    return-void
.end method

.method public static checkForUpdateAsync(Landroid/content/Context;Z)V
    .locals 12

    .line 271
    if-nez p0, :cond_0

    .line 272
    return-void

    .line 274
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    .line 275
    if-nez v6, :cond_1

    .line 276
    return-void

    .line 278
    :cond_1
    const-string p0, "miku_update_prefs"

    const/4 v0, 0x0

    invoke-virtual {v6, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 279
    invoke-static {v6}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-static {v6}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionCode(Landroid/content/Context;)J

    move-result-wide v4

    .line 281
    const-string p0, "cached_local_ver"

    const-string v2, ""

    invoke-interface {v3, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 282
    const-string v7, "cached_local_code"

    const-wide/16 v8, -0x1

    invoke-interface {v3, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 283
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v9, 0x1

    if-eqz p0, :cond_2

    cmp-long p0, v4, v7

    if-eqz p0, :cond_3

    :cond_2
    move v0, v9

    .line 284
    :cond_3
    invoke-static {v3, v1, v4, v5}, Lapp/patches/ui/MikuUpdateHelper;->invalidateCacheIfLocalChanged(Landroid/content/SharedPreferences;Ljava/lang/String;J)V

    .line 286
    sget-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    if-eqz p0, :cond_4

    .line 287
    return-void

    .line 290
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 291
    const-string p0, "last_check_ms"

    const-wide/16 v10, 0x0

    invoke-interface {v3, p0, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 292
    if-nez p1, :cond_5

    if-nez v0, :cond_5

    sget-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionCheckSucceeded:Z

    if-eqz p0, :cond_5

    sub-long/2addr v7, v10

    const-wide/16 p0, 0x9c4

    cmp-long p0, v7, p0

    if-gez p0, :cond_5

    .line 293
    return-void

    .line 296
    :cond_5
    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    const-string p0, "etag"

    invoke-interface {v3, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 297
    :goto_0
    sput-boolean v9, Lapp/patches/ui/MikuUpdateHelper;->sInFlight:Z

    .line 299
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->NET_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lapp/patches/ui/MikuUpdateHelper$1;

    invoke-direct/range {v0 .. v6}, Lapp/patches/ui/MikuUpdateHelper$1;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;JLandroid/content/Context;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 393
    return-void
.end method

.method public static compareDottedVersions(Ljava/lang/String;Ljava/lang/String;)I
    .locals 10

    .line 93
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 94
    invoke-static {p1}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 95
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    return v1

    .line 98
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v2, -0x1

    if-eqz v0, :cond_1

    .line 99
    return v2

    .line 101
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 102
    return v3

    .line 104
    :cond_2
    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 105
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 106
    array-length v0, p0

    array-length v4, p1

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 107
    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_7

    .line 108
    array-length v5, p0

    const-wide/16 v6, 0x0

    if-ge v4, v5, :cond_3

    aget-object v5, p0, v4

    invoke-static {v5}, Lapp/patches/ui/MikuUpdateHelper;->parseVersionSegment(Ljava/lang/String;)J

    move-result-wide v8

    goto :goto_1

    :cond_3
    move-wide v8, v6

    .line 109
    :goto_1
    array-length v5, p1

    if-ge v4, v5, :cond_4

    aget-object v5, p1, v4

    invoke-static {v5}, Lapp/patches/ui/MikuUpdateHelper;->parseVersionSegment(Ljava/lang/String;)J

    move-result-wide v6

    .line 110
    :cond_4
    cmp-long v5, v8, v6

    if-lez v5, :cond_5

    .line 111
    return v3

    .line 113
    :cond_5
    if-gez v5, :cond_6

    .line 114
    return v2

    .line 107
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 117
    :cond_7
    return v1
.end method

.method public static getCachedRemoteVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 188
    sget-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionCheckSucceeded:Z

    if-eqz p0, :cond_0

    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteVer:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 189
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteVer:Ljava/lang/String;

    return-object p0

    .line 191
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static getInstalledVersionPillText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 180
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 181
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 184
    :cond_0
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

    .line 182
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static getLocalVersionCode(Landroid/content/Context;)J
    .locals 4

    .line 161
    const-wide/16 v0, -0x1

    if-nez p0, :cond_0

    .line 162
    return-wide v0

    .line 165
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 166
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {v2, p0, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 167
    if-eqz p0, :cond_2

    .line 168
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_1

    .line 169
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0

    .line 171
    :cond_1
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, p0

    return-wide v0

    .line 175
    :cond_2
    goto :goto_0

    .line 173
    :catchall_0
    move-exception p0

    .line 174
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to read installed versionCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->safeLog(Ljava/lang/String;)V

    .line 176
    :goto_0
    return-wide v0
.end method

.method public static getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 145
    const-string v0, ""

    if-nez p0, :cond_0

    .line 146
    return-object v0

    .line 149
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 150
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 151
    if-eqz p0, :cond_1

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 152
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 156
    :cond_1
    goto :goto_0

    .line 154
    :catchall_0
    move-exception p0

    .line 155
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to read installed versionName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->safeLog(Ljava/lang/String;)V

    .line 157
    :goto_0
    return-object v0
.end method

.method public static getSettingRightText(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 199
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->isUpdateAvailable(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 200
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u0905\u092a\u0921\u0947\u091f"

    goto :goto_0

    :cond_0
    const-string p0, "Update"

    :goto_0
    return-object p0

    .line 202
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static getSettingTitleText(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 195
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u0905\u092a\u0921\u0947\u091f \u0909\u092a\u0932\u092c\u094d\u0927"

    goto :goto_0

    :cond_0
    const-string p0, "Update Available"

    :goto_0
    return-object p0
.end method

.method public static getUpdateSubtitleText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 206
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getCachedRemoteVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 207
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 208
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0935\u0930\u094d\u091c\u093c\u0928 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u0924\u0948\u092f\u093e\u0930 \u0939\u0948"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 211
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Version "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " is ready"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 213
    :cond_1
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->isHindi()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 214
    const-string p0, "\u0928\u092f\u093e \u0905\u092a\u0921\u0947\u091f \u0924\u0948\u092f\u093e\u0930 \u0939\u0948"

    goto :goto_0

    .line 215
    :cond_2
    const-string p0, "New update is ready"

    .line 213
    :goto_0
    return-object p0
.end method

.method private static invalidateCacheIfLocalChanged(Landroid/content/SharedPreferences;Ljava/lang/String;J)V
    .locals 8

    .line 235
    const-string v0, "cached_local_ver"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 236
    const-wide/16 v3, -0x1

    const-string v5, "cached_local_code"

    invoke-interface {p0, v5, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 237
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    cmp-long v6, p2, v3

    if-eqz v6, :cond_1

    .line 238
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Installed version changed ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "); clearing cached update result"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/MikuUpdateHelper;->safeLog(Ljava/lang/String;)V

    .line 240
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 241
    const-string v2, "remote_ver"

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 242
    const-string v2, "remote_tag"

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 243
    const-string v2, "etag"

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 244
    const-string v2, "last_check_ms"

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 245
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 246
    invoke-interface {p0, v5, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 247
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 248
    const/4 p0, 0x0

    sput-boolean p0, Lapp/patches/ui/MikuUpdateHelper;->sSessionCheckSucceeded:Z

    .line 249
    sput-object v1, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteVer:Ljava/lang/String;

    .line 250
    sput-object v1, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteTag:Ljava/lang/String;

    .line 252
    :cond_1
    return-void
.end method

.method private static isCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 396
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 397
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 398
    return v1

    .line 400
    :cond_0
    invoke-static {p1}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 401
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 402
    return v2

    .line 404
    :cond_1
    invoke-static {p0, p1}, Lapp/patches/ui/MikuUpdateHelper;->compareDottedVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method public static isHindi()Z
    .locals 2

    .line 68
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

    .line 69
    :catchall_0
    move-exception v0

    .line 70
    const/4 v0, 0x0

    return v0
.end method

.method public static isNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 136
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 137
    invoke-static {p1}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 138
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    invoke-static {p0, p1}, Lapp/patches/ui/MikuUpdateHelper;->compareDottedVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 139
    :cond_2
    :goto_0
    return v1
.end method

.method public static isUpdateAvailable(Landroid/content/Context;)Z
    .locals 1

    .line 219
    if-eqz p0, :cond_1

    sget-boolean v0, Lapp/patches/ui/MikuUpdateHelper;->sSessionCheckSucceeded:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 223
    sget-object v0, Lapp/patches/ui/MikuUpdateHelper;->sSessionRemoteVer:Ljava/lang/String;

    .line 224
    invoke-static {v0, p0}, Lapp/patches/ui/MikuUpdateHelper;->isNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 220
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static normalizeVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 75
    const-string v0, ""

    if-nez p0, :cond_0

    .line 76
    return-object v0

    .line 78
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 80
    return-object v0

    .line 82
    :cond_1
    sget-object v1, Lapp/patches/ui/MikuUpdateHelper;->PRERELEASE_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 83
    return-object v0

    .line 85
    :cond_2
    sget-object v1, Lapp/patches/ui/MikuUpdateHelper;->STRICT_VER_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 87
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :cond_3
    return-object v0
.end method

.method private static notifyUi(Landroid/content/Context;)V
    .locals 6

    .line 531
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.MeUiHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 532
    const-string v2, "onUpdateCheckFinished"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 533
    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v0

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 535
    goto :goto_0

    .line 534
    :catchall_0
    move-exception p0

    .line 537
    :goto_0
    sget-object p0, Lapp/patches/ui/MikuUpdateHelper;->sSettingActRef:Ljava/lang/ref/WeakReference;

    .line 538
    if-eqz p0, :cond_0

    .line 539
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    .line 540
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 542
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "onMikuUpdateStateChanged"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 543
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 545
    goto :goto_1

    .line 544
    :catchall_1
    move-exception p0

    .line 548
    :cond_0
    :goto_1
    return-void
.end method

.method public static openCurrentReleasePage(Landroid/content/Context;)V
    .locals 3

    .line 551
    if-nez p0, :cond_0

    .line 552
    return-void

    .line 554
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 555
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 556
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->openOfficialWebsite(Landroid/content/Context;)V

    .line 557
    return-void

    .line 559
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://github.com/naitiktuxx/miku-release/releases/tag/v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 560
    return-void
.end method

.method public static openLatestReleasePage(Landroid/content/Context;)V
    .locals 0

    .line 563
    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->openOfficialWebsite(Landroid/content/Context;)V

    .line 564
    return-void
.end method

.method public static openOfficialWebsite(Landroid/content/Context;)V
    .locals 1

    .line 567
    const-string v0, "https://naitiktuxx.github.io/mikupatches/"

    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 568
    return-void
.end method

.method private static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 571
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 575
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 576
    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_1

    .line 577
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 579
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 581
    goto :goto_0

    .line 580
    :catchall_0
    move-exception p0

    .line 582
    :goto_0
    return-void

    .line 572
    :cond_2
    :goto_1
    return-void
.end method

.method private static parseVersionSegment(Ljava/lang/String;)J
    .locals 3

    .line 121
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    .line 122
    return-wide v0

    .line 125
    :cond_0
    :try_start_0
    sget-object v2, Lapp/patches/ui/MikuUpdateHelper;->INT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 126
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 127
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 130
    :cond_1
    goto :goto_0

    .line 129
    :catchall_0
    move-exception p0

    .line 131
    :goto_0
    return-wide v0
.end method

.method private static safeLog(Ljava/lang/String;)V
    .locals 1

    .line 229
    :try_start_0
    const-string v0, "MikuUpdateHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 231
    goto :goto_0

    .line 230
    :catchall_0
    move-exception p0

    .line 232
    :goto_0
    return-void
.end method

.method public static syncOnSettingResume(Landroid/app/Activity;)V
    .locals 6

    .line 255
    if-nez p0, :cond_0

    .line 256
    return-void

    .line 258
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/MikuUpdateHelper;->sSettingActRef:Ljava/lang/ref/WeakReference;

    .line 260
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 261
    if-eqz v1, :cond_1

    .line 262
    const-string v2, "miku_update_prefs"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 263
    invoke-static {v1}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lapp/patches/ui/MikuUpdateHelper;->getLocalVersionCode(Landroid/content/Context;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lapp/patches/ui/MikuUpdateHelper;->invalidateCacheIfLocalChanged(Landroid/content/SharedPreferences;Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    :cond_1
    goto :goto_0

    .line 265
    :catchall_0
    move-exception v1

    .line 267
    :goto_0
    invoke-static {p0, v0}, Lapp/patches/ui/MikuUpdateHelper;->checkForUpdateAsync(Landroid/content/Context;Z)V

    .line 268
    return-void
.end method

.method private static tryFetchJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lapp/patches/ui/MikuUpdateHelper$FetchResult;
    .locals 9

    .line 471
    const-string v0, ""

    .line 473
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 474
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 475
    const/16 v1, 0x1388

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 476
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 477
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 478
    const-string v2, "Accept"

    const-string v3, "application/vnd.github+json, application/json"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    const-string v2, "Cache-Control"

    const-string v3, "no-cache"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const-string v2, "User-Agent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Miku-Android/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    if-eqz p3, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 482
    const-string p1, "If-None-Match"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 486
    const/16 v2, 0x130

    if-ne p1, v2, :cond_2

    .line 487
    new-instance v3, Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    const-string v6, ""

    const-string v7, ""

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 519
    if-eqz p0, :cond_1

    .line 521
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 523
    goto :goto_0

    .line 522
    :catchall_0
    move-exception v0

    .line 487
    :cond_1
    :goto_0
    return-object v3

    .line 489
    :cond_2
    const/16 p2, 0xc8

    if-ne p1, p2, :cond_f

    .line 490
    :try_start_3
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 491
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 493
    :goto_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 494
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 496
    :cond_3
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 498
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 499
    const-string p2, "draft"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "prerelease"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_4

    goto/16 :goto_8

    .line 503
    :cond_4
    const-string p2, "tag_name"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 504
    const-string v1, "name"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 505
    const-string v2, "version"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 507
    invoke-static {p1}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 508
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p2}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 509
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v1}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_6
    move-object v4, p1

    .line 510
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 511
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->fail()Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 519
    if-eqz p0, :cond_7

    .line 521
    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 523
    goto :goto_2

    .line 522
    :catchall_1
    move-exception v0

    .line 511
    :cond_7
    :goto_2
    return-object p1

    .line 513
    :cond_8
    :try_start_5
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    :goto_3
    move-object v5, p2

    goto :goto_4

    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "v"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    .line 514
    :goto_4
    if-eqz p3, :cond_a

    const-string p1, "ETag"

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_5

    :cond_a
    move-object p1, v0

    .line 515
    :goto_5
    new-instance v1, Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    if-nez p1, :cond_b

    move-object v6, v0

    goto :goto_6

    :cond_b
    move-object v6, p1

    :goto_6
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 519
    if-eqz p0, :cond_c

    .line 521
    :try_start_6
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 523
    goto :goto_7

    .line 522
    :catchall_2
    move-exception v0

    .line 515
    :cond_c
    :goto_7
    return-object v1

    .line 500
    :cond_d
    :goto_8
    :try_start_7
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->fail()Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 519
    if-eqz p0, :cond_e

    .line 521
    :try_start_8
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 523
    goto :goto_9

    .line 522
    :catchall_3
    move-exception v0

    .line 500
    :cond_e
    :goto_9
    return-object p1

    .line 519
    :cond_f
    if-eqz p0, :cond_10

    .line 521
    :try_start_9
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_b

    .line 517
    :catchall_4
    move-exception v0

    move-object v1, p0

    goto :goto_a

    :catchall_5
    move-exception v0

    .line 519
    :goto_a
    if-eqz v1, :cond_10

    .line 521
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 523
    :goto_b
    goto :goto_c

    .line 522
    :catchall_6
    move-exception v0

    goto :goto_b

    .line 526
    :cond_10
    :goto_c
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->fail()Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object p0

    return-object p0
.end method

.method private static tryFetchRedirectTag(Ljava/lang/String;Ljava/lang/String;)Lapp/patches/ui/MikuUpdateHelper$FetchResult;
    .locals 7

    .line 428
    nop

    .line 430
    const/4 v1, 0x0

    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 431
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 432
    const-string v1, "HEAD"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 433
    const/16 v1, 0xfa0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 434
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 435
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 436
    const-string v1, "Cache-Control"

    const-string v2, "no-cache"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    const-string v1, "User-Agent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Miku-Android/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 440
    const/16 v1, 0x12c

    if-lt p1, v1, :cond_3

    const/16 v1, 0x190

    if-ge p1, v1, :cond_3

    .line 441
    const-string p1, "Location"

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 442
    if-eqz p1, :cond_3

    .line 443
    const-string v1, "/tag/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 444
    if-ltz v1, :cond_3

    .line 445
    add-int/lit8 v1, v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 446
    const/16 v1, 0x3f

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 447
    if-ltz v1, :cond_0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 448
    :cond_0
    const/16 v1, 0x23

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 449
    if-ltz v1, :cond_1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 450
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 451
    invoke-static {v5}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 452
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 453
    new-instance v1, Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    const-string v6, ""

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 460
    if-eqz p0, :cond_2

    .line 462
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 464
    goto :goto_0

    .line 463
    :catchall_0
    move-exception v0

    .line 453
    :cond_2
    :goto_0
    return-object v1

    .line 460
    :cond_3
    if-eqz p0, :cond_4

    .line 462
    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    .line 458
    :catchall_1
    move-exception v0

    move-object v1, p0

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 460
    :goto_1
    if-eqz v1, :cond_4

    .line 462
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 464
    :goto_2
    goto :goto_3

    .line 463
    :catchall_3
    move-exception v0

    goto :goto_2

    .line 467
    :cond_4
    :goto_3
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->fail()Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object p0

    return-object p0
.end method
