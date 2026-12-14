.class public final Lcom/miku/filter/HomeAndFilterGuard;
.super Ljava/lang/Object;
.source "HomeAndFilterGuard.java"


# static fields
.field private static final ASSET_NAME:Ljava/lang/String; = "filter_data.b64.txt"

.field private static final COMBINING_MARKS:Ljava/util/regex/Pattern;

.field private static final DELIM_SPLIT:Ljava/util/regex/Pattern;

.field private static final MULTI_SPACE:Ljava/util/regex/Pattern;

.field private static final sAllowlistExact:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sAutoLoadStreaks:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sBlockedCountryCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sBlockedCountryNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sBlockedLanguages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sGenreBlocklist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sIndiaDramaSoftcorePhrases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sIndiaDramaSoftcoreWords:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLoaded:Z

.field private static final sLock:Ljava/lang/Object;

.field private static final sNeverBlockSingleWords:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sPhraseRules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sRatingAlwaysBlock:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sRegexRules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSafeSecondaryGenres:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sTagBlocklist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sWordRules:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 76

    .line 32
    const-string v0, "\\p{M}+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "[,/|;\u2022\\-\\n]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    .line 34
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->MULTI_SPACE:Ljava/util/regex/Pattern;

    .line 36
    const/4 v0, 0x0

    sput-boolean v0, Lcom/miku/filter/HomeAndFilterGuard;->sLoaded:Z

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sLock:Ljava/lang/Object;

    .line 39
    new-instance v0, Ljava/util/HashSet;

    const-string v5, "south african"

    const-string v6, "southafrica"

    const-string v1, "nigeria"

    const-string v2, "nigerian"

    const-string v3, "nollywood"

    const-string v4, "south africa"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedCountryNames:Ljava/util/Set;

    .line 43
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "za"

    const-string v2, "zaf"

    const-string v3, "ng"

    const-string v4, "ngr"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedCountryCodes:Ljava/util/Set;

    .line 44
    new-instance v0, Ljava/util/HashSet;

    const-string v7, "isixhosa"

    const-string v8, "afrikaans"

    const-string v1, "yoruba"

    const-string v2, "igbo"

    const-string v3, "hausa"

    const-string v4, "zulu"

    const-string v5, "isizulu"

    const-string v6, "xhosa"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedLanguages:Ljava/util/Set;

    .line 48
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sWordRules:Ljava/util/Set;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sPhraseRules:Ljava/util/List;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sRegexRules:Ljava/util/List;

    .line 51
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sRatingAlwaysBlock:Ljava/util/Set;

    .line 54
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    .line 55
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "leak"

    const-string v2, "viral"

    const-string v3, "leaked"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sNeverBlockSingleWords:Ljava/util/Set;

    .line 57
    new-instance v0, Ljava/util/HashSet;

    const-string v74, "18+"

    const-string v75, "21+"

    const-string v1, "tharki"

    const-string v2, "bhabhi"

    const-string v3, "devar"

    const-string v4, "dever"

    const-string v5, "nanad"

    const-string v6, "jeth"

    const-string v7, "jethani"

    const-string v8, "sasur"

    const-string v9, "sali"

    const-string v10, "padosan"

    const-string v11, "kamwali"

    const-string v12, "naukrani"

    const-string v13, "malkin"

    const-string v14, "housekeeper"

    const-string v15, "landlady"

    const-string v16, "seduction"

    const-string v17, "seductive"

    const-string v18, "seduce"

    const-string v19, "extramarital"

    const-string v20, "lust"

    const-string v21, "temptation"

    const-string v22, "mistress"

    const-string v23, "stepmom"

    const-string v24, "stepsister"

    const-string v25, "stepbrother"

    const-string v26, "sensual"

    const-string v27, "steamy"

    const-string v28, "erotic"

    const-string v29, "erotica"

    const-string v30, "uncut"

    const-string v31, "uncensored"

    const-string v32, "unrated"

    const-string v33, "honeymoon"

    const-string v34, "suhagraat"

    const-string v35, "suhagrat"

    const-string v36, "rasleela"

    const-string v37, "hawas"

    const-string v38, "vasna"

    const-string v39, "waasna"

    const-string v40, "pyasi"

    const-string v41, "pyaasi"

    const-string v42, "badnaam"

    const-string v43, "jism"

    const-string v44, "tawaif"

    const-string v45, "mujra"

    const-string v46, "beparda"

    const-string v47, "madhosh"

    const-string v48, "sharmili"

    const-string v49, "kotha"

    const-string v50, "ullu"

    const-string v51, "kooku"

    const-string v52, "voovi"

    const-string v53, "atrangii"

    const-string v54, "primeplay"

    const-string v55, "altbalaji"

    const-string v56, "altt"

    const-string v57, "moodx"

    const-string v58, "fliz"

    const-string v59, "flizmovies"

    const-string v60, "neonx"

    const-string v61, "hotmasti"

    const-string v62, "kangan"

    const-string v63, "hunters"

    const-string v64, "shotflix"

    const-string v65, "besharams"

    const-string v66, "nuefliks"

    const-string v67, "fugi"

    const-string v68, "boomex"

    const-string v69, "triflicks"

    const-string v70, "mojflix"

    const-string v71, "gupchup"

    const-string v72, "mastram"

    const-string v73, "charmsukh"

    filled-new-array/range {v1 .. v75}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcoreWords:Ljava/util/Set;

    .line 71
    new-instance v0, Ljava/util/HashSet;

    const-string v9, "affair"

    const-string v10, "bedroom"

    const-string v1, "hot"

    const-string v2, "bold"

    const-string v3, "intimate"

    const-string v4, "intimacy"

    const-string v5, "bikini"

    const-string v6, "lingerie"

    const-string v7, "massage"

    const-string v8, "roommate"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;

    .line 75
    const-string v35, "hit prime"

    const-string v36, "fliz movies"

    const-string v2, "house keeping"

    const-string v3, "housekeeping"

    const-string v4, "nain sukh"

    const-string v5, "chacha 420"

    const-string v6, "paying guest"

    const-string v7, "extra marital"

    const-string v8, "wedding night"

    const-string v9, "first night"

    const-string v10, "romantic night"

    const-string v11, "secret affair"

    const-string v12, "hot scene"

    const-string v13, "hot scenes"

    const-string v14, "bold scene"

    const-string v15, "bold scenes"

    const-string v16, "bold web"

    const-string v17, "hot web"

    const-string v18, "love making"

    const-string v19, "lovemaking"

    const-string v20, "one night"

    const-string v21, "web series"

    const-string v22, "webseries"

    const-string v23, "step sister"

    const-string v24, "step mom"

    const-string v25, "step brother"

    const-string v26, "sasur bahu"

    const-string v27, "devar bhabhi"

    const-string v28, "kamwali bai"

    const-string v29, "ras leela"

    const-string v30, "prime play"

    const-string v31, "alt balaji"

    const-string v32, "mood x"

    const-string v33, "neon x"

    const-string v34, "hot masti"

    filled-new-array/range {v2 .. v36}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    .line 84
    new-instance v0, Ljava/util/HashSet;

    const-string v23, "war"

    const-string v24, "western"

    const-string v1, "action"

    const-string v2, "adventure"

    const-string v3, "animation"

    const-string v4, "anime"

    const-string v5, "biography"

    const-string v6, "comedy"

    const-string v7, "crime"

    const-string v8, "documentary"

    const-string v9, "family"

    const-string v10, "fantasy"

    const-string v11, "history"

    const-string v12, "horror"

    const-string v13, "music"

    const-string v14, "musical"

    const-string v15, "mystery"

    const-string v16, "reality"

    const-string v17, "reality-tv"

    const-string v18, "sci-fi"

    const-string v19, "science fiction"

    const-string v20, "sport"

    const-string v21, "sports"

    const-string v22, "thriller"

    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sSafeSecondaryGenres:Ljava/util/Set;

    .line 91
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    .line 94
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->installFallbackRules()V

    .line 95
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    return-void
.end method

.method private static addArr(Lorg/json/JSONArray;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 205
    if-nez p0, :cond_3

    return-void

    .line 206
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 207
    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 208
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_23

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 206
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 210
    :cond_26
    return-void
.end method

.method private static addRegex(Lorg/json/JSONArray;)V
    .registers 4

    .line 213
    if-nez p0, :cond_3

    return-void

    .line 214
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 215
    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 216
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_22

    .line 218
    :cond_17
    :try_start_17
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sRegexRules:Ljava/util/List;

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_21

    .line 220
    goto :goto_22

    .line 219
    :catchall_21
    move-exception v1

    .line 214
    :goto_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 222
    :cond_25
    return-void
.end method

.method private static basicNormalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 902
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 903
    :cond_5
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 904
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 905
    const/16 v0, 0x27

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 906
    sget-object v0, Lcom/miku/filter/HomeAndFilterGuard;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 888
    const/4 v0, 0x0

    move v1, v0

    .line 889
    :goto_2
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3d

    .line 890
    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isWordChar(C)Z

    move-result v3

    if-nez v3, :cond_19

    goto :goto_1b

    :cond_19
    move v3, v0

    goto :goto_1c

    :cond_1b
    :goto_1b
    move v3, v2

    .line 891
    :goto_1c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    .line 892
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_34

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/miku/filter/HomeAndFilterGuard;->isWordChar(C)Z

    move-result v4

    if-nez v4, :cond_32

    goto :goto_34

    :cond_32
    move v4, v0

    goto :goto_35

    :cond_34
    :goto_34
    move v4, v2

    .line 893
    :goto_35
    if-eqz v3, :cond_3a

    if-eqz v4, :cond_3a

    .line 894
    return v2

    .line 896
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    .line 897
    goto :goto_2

    .line 898
    :cond_3d
    return v0
.end method

.method private static containsWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 869
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static containsWordFromSet(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 873
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_52

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_52

    .line 874
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 875
    move v2, v1

    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_40

    .line 876
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 877
    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isWordChar(C)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 878
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 879
    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3d

    .line 880
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    return v4

    .line 881
    :cond_3a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 875
    :cond_3d
    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 884
    :cond_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_51

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_51

    move v1, v4

    :cond_51
    return v1

    .line 873
    :cond_52
    :goto_52
    return v1
.end method

.method private static decodeBase64(Ljava/lang/String;)[B
    .registers 9

    .line 931
    const-class v0, Ljava/lang/String;

    const-string v1, "decode"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_7
    const-string v5, "android.util.Base64"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 932
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v5, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {p0, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B
    :try_end_28
    .catchall {:try_start_7 .. :try_end_28} :catchall_29

    return-object v5

    .line 933
    :catchall_29
    move-exception v5

    .line 935
    :try_start_2a
    const-string v5, "java.util.Base64"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 936
    const-string v6, "getDecoder"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 937
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Class;

    aput-object v0, v3, v4

    invoke-virtual {v5, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B
    :try_end_54
    .catchall {:try_start_2a .. :try_end_54} :catchall_55

    return-object p0

    .line 938
    :catchall_55
    move-exception p0

    .line 939
    new-array p0, v4, [B

    return-object p0
.end method

.method private static ensureLoaded()V
    .registers 7

    .line 120
    sget-boolean v0, Lcom/miku/filter/HomeAndFilterGuard;->sLoaded:Z

    if-eqz v0, :cond_5

    return-void

    .line 121
    :cond_5
    sget-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_8
    sget-boolean v1, Lcom/miku/filter/HomeAndFilterGuard;->sLoaded:Z

    if-eqz v1, :cond_e

    monitor-exit v0

    return-void

    .line 123
    :cond_e
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->getContext()Landroid/content/Context;

    move-result-object v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_74

    .line 124
    if-eqz v1, :cond_6f

    .line 126
    :try_start_14
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "filter_data.b64.txt"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 127
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 128
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 130
    :goto_2b
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-eq v4, v6, :cond_37

    .line 131
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2b

    .line 133
    :cond_37
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 134
    const-string v1, "UTF-8"

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->decodeBase64(Ljava/lang/String;)[B

    move-result-object v1

    .line 135
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v4}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 136
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 137
    :goto_57
    invoke-virtual {v2, v3}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v4

    if-eq v4, v6, :cond_61

    .line 138
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_57

    .line 140
    :cond_61
    invoke-virtual {v2}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 141
    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->loadFromJsonString(Ljava/lang/String;)V
    :try_end_6d
    .catchall {:try_start_14 .. :try_end_6d} :catchall_6e

    .line 143
    goto :goto_6f

    .line 142
    :catchall_6e
    move-exception v1

    .line 145
    :cond_6f
    :goto_6f
    const/4 v1, 0x1

    :try_start_70
    sput-boolean v1, Lcom/miku/filter/HomeAndFilterGuard;->sLoaded:Z

    .line 146
    monitor-exit v0

    .line 147
    return-void

    .line 146
    :catchall_74
    move-exception v1

    monitor-exit v0
    :try_end_76
    .catchall {:try_start_70 .. :try_end_76} :catchall_74

    throw v1
.end method

.method private static filterFilterItemList(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 697
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 698
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_63

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_63

    .line 699
    :cond_11
    nop

    .line 700
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 701
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1f
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 702
    if-nez v2, :cond_2c

    goto :goto_1f

    .line 703
    :cond_2c
    const-string v3, "getTitle"

    invoke-static {v2, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 704
    const-string v4, "getDeepLink"

    invoke-static {v2, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 705
    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1f

    invoke-static {v4}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1f

    .line 706
    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1f

    invoke-static {v4}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_51

    .line 707
    goto :goto_1f

    .line 709
    :cond_51
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 710
    goto :goto_1f

    .line 711
    :cond_55
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_62

    .line 712
    invoke-static {p0, p2, p3, p1, v0}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 714
    :cond_62
    return-void

    .line 698
    :cond_63
    :goto_63
    return-void
.end method

.method public static filterItemList(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 717
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 718
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 719
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 720
    if-nez v1, :cond_1e

    goto :goto_11

    .line 721
    :cond_1e
    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 722
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 724
    :cond_27
    goto :goto_11

    .line 725
    :cond_28
    return-object v0
.end method

.method public static filterMovieBean(Ljava/lang/Object;)V
    .registers 5

    .line 469
    if-nez p0, :cond_3

    return-void

    .line 470
    :cond_3
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 471
    const-string v0, "getItems"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 472
    instance-of v1, v0, Ljava/util/List;

    if-nez v1, :cond_11

    return-void

    .line 473
    :cond_11
    check-cast v0, Ljava/util/List;

    .line 474
    invoke-static {v0}, Lcom/miku/filter/HomeAndFilterGuard;->filterItemList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 475
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_28

    .line 476
    const-string v2, "setItems"

    const-string v3, "items"

    invoke-static {p0, v2, v3, v0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 478
    :cond_28
    return-void
.end method

.method public static filterOperateItem(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18

    .line 554
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 555
    :cond_6
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 557
    const-string v2, "getTitle"

    invoke-static {v0, v2}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 558
    const-string v4, "getDeepLink"

    invoke-static {v0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 559
    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_211

    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_211

    .line 560
    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_20e

    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_31

    move-object/from16 v16, v1

    goto/16 :goto_213

    .line 565
    :cond_31
    const-string v3, "getFeedsSubject"

    invoke-static {v0, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 566
    if-eqz v3, :cond_40

    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 567
    return-object v1

    .line 571
    :cond_40
    const-string v3, "getFeedsUGCVideo"

    invoke-static {v0, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 572
    if-eqz v3, :cond_4f

    invoke-static {v3}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 573
    return-object v1

    .line 577
    :cond_4f
    const-string v3, "getSubjects"

    invoke-static {v0, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 578
    instance-of v6, v5, Ljava/util/List;

    const-string v7, "subjects"

    const-string v8, "setSubjects"

    if-eqz v6, :cond_7d

    .line 579
    check-cast v5, Ljava/util/List;

    .line 580
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7d

    .line 581
    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->filterItemList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 582
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_70

    .line 583
    return-object v1

    .line 585
    :cond_70
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-eq v9, v10, :cond_7d

    .line 586
    invoke-static {v0, v8, v7, v5, v6}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 592
    :cond_7d
    const-string v5, "getBanner"

    invoke-static {v0, v5}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 593
    const-string v6, "getSubject"

    if-eqz v5, :cond_ff

    .line 594
    const-string v9, "getBanners"

    invoke-static {v5, v9}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 595
    instance-of v10, v9, Ljava/util/List;

    if-eqz v10, :cond_ff

    .line 596
    check-cast v9, Ljava/util/List;

    .line 597
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_ff

    .line 598
    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 599
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_a6
    :goto_a6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_e7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 600
    if-nez v12, :cond_b3

    goto :goto_a6

    .line 601
    :cond_b3
    invoke-static {v12, v6}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 602
    if-eqz v13, :cond_c0

    invoke-static {v13}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c0

    goto :goto_a6

    .line 603
    :cond_c0
    const-string v13, "getContent"

    invoke-static {v12, v13}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 604
    invoke-static {v12, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 605
    invoke-static {v13}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a6

    invoke-static {v14}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a6

    .line 606
    invoke-static {v13}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_a6

    invoke-static {v14}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_e3

    .line 607
    goto :goto_a6

    .line 609
    :cond_e3
    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 610
    goto :goto_a6

    .line 611
    :cond_e7
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_ee

    .line 612
    return-object v1

    .line 614
    :cond_ee
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    if-eq v4, v11, :cond_ff

    .line 615
    const-string v4, "setBanners"

    const-string v11, "banners"

    invoke-static {v5, v4, v11, v9, v10}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 622
    :cond_ff
    const-string v4, "getCustomData"

    invoke-static {v0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 623
    const-string v5, "items"

    const-string v9, "setItems"

    const-string v10, "getItems"

    if-eqz v4, :cond_163

    .line 624
    invoke-static {v4, v10}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 625
    instance-of v12, v11, Ljava/util/List;

    if-eqz v12, :cond_163

    .line 626
    check-cast v11, Ljava/util/List;

    .line 627
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_163

    .line 628
    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 629
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_12a
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_14f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 630
    if-nez v14, :cond_137

    goto :goto_12a

    .line 631
    :cond_137
    invoke-static {v14}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_13e

    goto :goto_12a

    .line 632
    :cond_13e
    invoke-static {v14, v6}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .line 633
    if-eqz v15, :cond_14b

    invoke-static {v15}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_14b

    goto :goto_12a

    .line 634
    :cond_14b
    invoke-interface {v12, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    goto :goto_12a

    .line 636
    :cond_14f
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_156

    .line 637
    return-object v1

    .line 639
    :cond_156
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    if-eq v6, v13, :cond_163

    .line 640
    invoke-static {v4, v9, v5, v11, v12}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 647
    :cond_163
    const-string v4, "getRankingListData"

    invoke-static {v0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 648
    if-eqz v4, :cond_1f2

    .line 649
    invoke-static {v4, v10}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 650
    instance-of v10, v6, Ljava/util/List;

    if-eqz v10, :cond_1f2

    .line 651
    check-cast v6, Ljava/util/List;

    .line 652
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1f2

    .line 653
    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 654
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_188
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1dc

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 655
    if-nez v12, :cond_195

    goto :goto_188

    .line 656
    :cond_195
    invoke-static {v12, v2}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 657
    invoke-static {v13}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1d9

    invoke-static {v13}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1a6

    goto :goto_188

    .line 658
    :cond_1a6
    invoke-static {v12, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 659
    instance-of v14, v13, Ljava/util/List;

    if-eqz v14, :cond_1d1

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_1d1

    .line 660
    invoke-static {v13}, Lcom/miku/filter/HomeAndFilterGuard;->filterItemList(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    .line 661
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1c1

    goto :goto_188

    .line 662
    :cond_1c1
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    move-object/from16 v16, v1

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v1

    if-eq v15, v1, :cond_1d3

    .line 663
    invoke-static {v12, v8, v7, v13, v14}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    goto :goto_1d3

    .line 659
    :cond_1d1
    move-object/from16 v16, v1

    .line 666
    :cond_1d3
    :goto_1d3
    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 667
    move-object/from16 v1, v16

    goto :goto_188

    .line 657
    :cond_1d9
    move-object/from16 v16, v1

    goto :goto_188

    .line 668
    :cond_1dc
    move-object/from16 v16, v1

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e5

    .line 669
    return-object v16

    .line 671
    :cond_1e5
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_1f2

    .line 672
    invoke-static {v4, v9, v5, v6, v10}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 679
    :cond_1f2
    const-string v1, "setPostData"

    const-string v2, "postData"

    const-string v3, "getPostData"

    invoke-static {v0, v3, v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->filterSubListInPlace(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    const-string v1, "setContentList"

    const-string v2, "contentList"

    const-string v3, "getContentList"

    invoke-static {v0, v3, v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->filterSubListInPlace(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    const-string v1, "setFilters"

    const-string v2, "filters"

    const-string v3, "getFilters"

    invoke-static {v0, v3, v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->filterFilterItemList(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 683
    return-object v0

    .line 560
    :cond_20e
    move-object/from16 v16, v1

    goto :goto_213

    .line 559
    :cond_211
    move-object/from16 v16, v1

    .line 561
    :goto_213
    return-object v16
.end method

.method public static filterOperateItems(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 541
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 542
    :cond_4
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 543
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 544
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 545
    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->filterOperateItem(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 546
    if-eqz v1, :cond_27

    .line 547
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 549
    :cond_27
    goto :goto_14

    .line 550
    :cond_28
    return-object v0
.end method

.method public static filterRankAllData(Ljava/lang/Object;)V
    .registers 5

    .line 481
    if-nez p0, :cond_3

    return-void

    .line 482
    :cond_3
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 483
    const-string v0, "getSubjects"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 484
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_27

    .line 485
    check-cast v0, Ljava/util/List;

    .line 486
    invoke-static {v0}, Lcom/miku/filter/HomeAndFilterGuard;->filterItemList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 487
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_27

    .line 488
    const-string v2, "setSubjects"

    const-string v3, "subjects"

    invoke-static {p0, v2, v3, v0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 491
    :cond_27
    return-void
.end method

.method private static filterSubListInPlace(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 687
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 688
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_24

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 689
    :cond_11
    nop

    .line 690
    invoke-static {p1}, Lcom/miku/filter/HomeAndFilterGuard;->filterItemList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 691
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_23

    .line 692
    invoke-static {p0, p2, p3, p1, v0}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 694
    :cond_23
    return-void

    .line 688
    :cond_24
    :goto_24
    return-void
.end method

.method public static filterUGCContentList(Ljava/lang/Object;)V
    .registers 5

    .line 494
    if-nez p0, :cond_3

    return-void

    .line 495
    :cond_3
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 496
    const-string v0, "getItems"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 497
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_27

    .line 498
    check-cast v0, Ljava/util/List;

    .line 499
    invoke-static {v0}, Lcom/miku/filter/HomeAndFilterGuard;->filterItemList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 500
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_27

    .line 501
    const-string v2, "setItems"

    const-string v3, "items"

    invoke-static {p0, v2, v3, v0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 504
    :cond_27
    return-void
.end method

.method private static getContext()Landroid/content/Context;
    .registers 5

    .line 915
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    const-string v2, "com.blankj.utilcode.util.Utils"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 916
    const-string v3, "a"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 917
    instance-of v3, v2, Landroid/content/Context;

    if-eqz v3, :cond_1d

    check-cast v2, Landroid/content/Context;
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_1e

    return-object v2

    .line 919
    :cond_1d
    goto :goto_1f

    .line 918
    :catchall_1e
    move-exception v2

    .line 921
    :goto_1f
    :try_start_1f
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 922
    const-string v3, "currentApplication"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 923
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_3a

    check-cast v1, Landroid/content/Context;
    :try_end_39
    .catchall {:try_start_1f .. :try_end_39} :catchall_3b

    return-object v1

    .line 925
    :cond_3a
    goto :goto_3c

    .line 924
    :catchall_3b
    move-exception v1

    .line 926
    :goto_3c
    return-object v0
.end method

.method private static installFallbackRules()V
    .registers 31

    .line 101
    const-string v29, "chudai"

    const-string v30, "randi"

    const-string v1, "porn"

    const-string v2, "porno"

    const-string v3, "pornography"

    const-string v4, "xxx"

    const-string v5, "nsfw"

    const-string v6, "hentai"

    const-string v7, "ecchi"

    const-string v8, "erotic"

    const-string v9, "erotica"

    const-string v10, "softcore"

    const-string v11, "hardcore"

    const-string v12, "nude"

    const-string v13, "nudity"

    const-string v14, "naked"

    const-string v15, "tharki"

    const-string v16, "ullu"

    const-string v17, "kooku"

    const-string v18, "voovi"

    const-string v19, "atrangii"

    const-string v20, "primeplay"

    const-string v21, "altbalaji"

    const-string v22, "altt"

    const-string v23, "moodx"

    const-string v24, "fliz"

    const-string v25, "neonx"

    const-string v26, "hotmasti"

    const-string v27, "hotshots"

    const-string v28, "primeshots"

    filled-new-array/range {v1 .. v30}, [Ljava/lang/String;

    move-result-object v0

    .line 107
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sWordRules:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 108
    const-string v29, "steamy"

    const-string v30, "sensual"

    const-string v2, "adult"

    const-string v3, "adults"

    const-string v4, "adult only"

    const-string v5, "18+"

    const-string v6, "21+"

    const-string v7, "r18"

    const-string v8, "r-18"

    const-string v9, "erotic"

    const-string v10, "erotica"

    const-string v11, "erotic drama"

    const-string v12, "erotic thriller"

    const-string v13, "erotic romance"

    const-string v14, "erotic comedy"

    const-string v15, "hentai"

    const-string v16, "ecchi"

    const-string v17, "smut"

    const-string v18, "xxx"

    const-string v19, "nsfw"

    const-string v20, "softcore"

    const-string v21, "hardcore"

    const-string v22, "hot"

    const-string v23, "bold"

    const-string v24, "uncut"

    const-string v25, "uncensored"

    const-string v26, "unrated"

    const-string v27, "nudity"

    const-string v28, "sexual content"

    filled-new-array/range {v2 .. v30}, [Ljava/lang/String;

    move-result-object v0

    .line 114
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 115
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 116
    sget-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sRatingAlwaysBlock:Ljava/util/Set;

    const-string v10, "a"

    const-string v11, "adult"

    const-string v1, "nc-17"

    const-string v2, "x"

    const-string v3, "xxx"

    const-string v4, "r18"

    const-string v5, "r18+"

    const-string v6, "18+"

    const-string v7, "21+"

    const-string v8, "adults only"

    const-string v9, "ao"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 117
    return-void
.end method

.method private static invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 2

    .line 958
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 959
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_12

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static invokeInt(Ljava/lang/Object;Ljava/lang/String;)I
    .registers 2

    .line 963
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 964
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method private static invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 946
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return-object p0

    .line 947
    :catchall_12
    move-exception p0

    .line 948
    const/4 p0, 0x0

    return-object p0
.end method

.method private static invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 953
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 954
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b

    check-cast p0, Ljava/lang/String;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private static isNsfwFilterEnabled()Z
    .registers 2

    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    return v0
.end method

.method public static isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z
    .registers 9

    .line 281
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 282
    :cond_4
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 285
    const-string v1, "getVideo"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 286
    const/4 v2, 0x1

    if-eqz v1, :cond_17

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedContentForHomeOrFilter(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 287
    return v2

    .line 290
    :cond_17
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedRegionItem(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 291
    return v2

    .line 294
    :cond_1e
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwFilterEnabled()Z

    move-result v1

    if-nez v1, :cond_nsfw_home_on

    return v1

    :cond_nsfw_home_on
    const-string v1, "getRestrictKid"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_27

    return v2

    .line 295
    :cond_27
    const-string v1, "isAdult"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_125

    const-string v1, "getIsAdult"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_39

    goto/16 :goto_125

    .line 296
    :cond_39
    const-string v1, "getContentRating"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedRating(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_124

    .line 297
    const-string v1, "getRestrictLevel"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedRating(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_53

    goto/16 :goto_124

    .line 301
    :cond_53
    const-string v1, "getGenre"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 302
    const-string v3, "getCategory"

    invoke-static {p0, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 303
    sget-object v4, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v1, v4}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v4

    if-nez v4, :cond_123

    sget-object v4, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    .line 304
    invoke-static {v3, v4}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v4

    if-nez v4, :cond_123

    .line 305
    const-string v4, "getTag"

    invoke-static {p0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v4, v5}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v4

    if-eqz v4, :cond_7f

    goto/16 :goto_123

    .line 309
    :cond_7f
    const-string v4, "getTags"

    invoke-static {p0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 310
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_a8

    .line 311
    check-cast v4, Ljava/util/List;

    .line 312
    move v5, v0

    :goto_8c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_a8

    .line 313
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 314
    if-eqz v6, :cond_a5

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v6, v7}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v6

    if-eqz v6, :cond_a5

    .line 315
    return v2

    .line 312
    :cond_a5
    add-int/lit8 v5, v5, 0x1

    goto :goto_8c

    .line 320
    :cond_a8
    const-string v4, "getTitle"

    invoke-static {p0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 321
    const-string v5, "getPostTitle"

    invoke-static {p0, v5}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 322
    const-string v6, "getAka"

    invoke-static {p0, v6}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 323
    const-string v7, "getDescription"

    invoke-static {p0, v7}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 324
    invoke-static {v4}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_122

    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_122

    invoke-static {v7}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d3

    goto :goto_122

    .line 327
    :cond_d3
    if-eqz v6, :cond_f1

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_f1

    .line 328
    sget-object v4, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v6}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v6, v0

    :goto_e3
    if-ge v6, v5, :cond_f1

    aget-object v7, v4, v6

    .line 329
    invoke-static {v7}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ee

    return v2

    .line 328
    :cond_ee
    add-int/lit8 v6, v6, 0x1

    goto :goto_e3

    .line 333
    :cond_f1
    const-string v4, "getStaffList"

    invoke-static {p0, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 334
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_11a

    .line 335
    check-cast v4, Ljava/util/List;

    .line 336
    move v5, v0

    :goto_fe
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_11a

    .line 337
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 338
    if-eqz v6, :cond_117

    const-string v7, "getName"

    invoke-static {v6, v7}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_117

    .line 339
    return v2

    .line 336
    :cond_117
    add-int/lit8 v5, v5, 0x1

    goto :goto_fe

    .line 344
    :cond_11a
    invoke-static {p0, v1, v3}, Lcom/miku/filter/HomeAndFilterGuard;->isWeirdIndiaDramaForHomeOrFilter(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_121

    .line 345
    return v2

    .line 348
    :cond_121
    return v0

    .line 325
    :cond_122
    :goto_122
    return v2

    .line 306
    :cond_123
    :goto_123
    return v2

    .line 298
    :cond_124
    :goto_124
    return v2

    .line 295
    :cond_125
    :goto_125
    return v2
.end method

.method public static isBlockedCountryString(Ljava/lang/String;)Z
    .registers 8

    .line 225
    const/4 v0, 0x0

    if-eqz p0, :cond_89

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_89

    .line 228
    :cond_f
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    return v0

    .line 230
    :cond_1a
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedCountryNames:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_88

    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedCountryCodes:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_88

    .line 233
    :cond_2c
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 234
    array-length v2, p0

    move v4, v0

    :goto_3a
    if-ge v4, v2, :cond_5e

    aget-object v5, p0, v4

    .line 235
    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 236
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_49

    goto :goto_5a

    .line 237
    :cond_49
    sget-object v6, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedCountryNames:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5d

    sget-object v6, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedCountryCodes:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5a

    goto :goto_5d

    .line 234
    :cond_5a
    :goto_5a
    add-int/lit8 v4, v4, 0x1

    goto :goto_3a

    .line 238
    :cond_5d
    :goto_5d
    return v3

    .line 241
    :cond_5e
    const-string p0, "south africa"

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_86

    .line 242
    const-string p0, "south african"

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_86

    .line 243
    const-string p0, "nigeria"

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_86

    .line 244
    const-string p0, "nigerian"

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_86

    .line 245
    const-string p0, "nollywood"

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_87

    :cond_86
    move v0, v3

    .line 241
    :cond_87
    return v0

    .line 231
    :cond_88
    :goto_88
    return v3

    .line 226
    :cond_89
    :goto_89
    return v0
.end method

.method private static isBlockedFilterChip(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 452
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_45

    invoke-static {p1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_45

    .line 455
    :cond_e
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwFilterEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_chip_on

    return v0

    :cond_nsfw_chip_on
    const/4 v0, 0x0

    if-eqz p0, :cond_35

    .line 456
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 457
    const-string v3, "all"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    return v0

    .line 458
    :cond_1e
    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_35

    .line 459
    :cond_34
    return v1

    .line 462
    :cond_35
    if-eqz p1, :cond_44

    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {p1}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    .line 463
    return v1

    .line 465
    :cond_44
    return v0

    .line 453
    :cond_45
    :goto_45
    return v1
.end method

.method private static isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 856
    const/4 v0, 0x0

    if-eqz p0, :cond_49

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_49

    .line 857
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 858
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    return v2

    .line 859
    :cond_1c
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v3, v0

    :goto_24
    if-ge v3, v1, :cond_48

    aget-object v4, p0, v3

    .line 860
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 861
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_45

    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_44

    invoke-static {v4}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 862
    :cond_44
    return v2

    .line 859
    :cond_45
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 865
    :cond_48
    return v0

    .line 856
    :cond_49
    :goto_49
    return v0
.end method

.method private static isBlockedRating(Ljava/lang/String;)Z
    .registers 7

    .line 846
    const/4 v0, 0x0

    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_3f

    .line 847
    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 848
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_22

    return v2

    .line 849
    :cond_22
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v3, v0

    :goto_2a
    if-ge v3, v1, :cond_3e

    aget-object v4, p0, v3

    .line 850
    sget-object v5, Lcom/miku/filter/HomeAndFilterGuard;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    return v2

    .line 849
    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 852
    :cond_3e
    return v0

    .line 846
    :cond_3f
    :goto_3f
    return v0
.end method

.method public static isBlockedRegionItem(Ljava/lang/Object;)Z
    .registers 8

    .line 249
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 250
    :cond_4
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_f

    .line 251
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 253
    :cond_f
    const-string v1, "getCountryName"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 254
    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1d

    .line 255
    return v2

    .line 257
    :cond_1d
    const-string v1, "getLanguage"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 258
    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4d

    .line 259
    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v0

    :goto_39
    if-ge v4, v3, :cond_4d

    aget-object v5, v1, v4

    .line 260
    sget-object v6, Lcom/miku/filter/HomeAndFilterGuard;->sBlockedLanguages:Ljava/util/Set;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4a

    .line 261
    return v2

    .line 259
    :cond_4a
    add-int/lit8 v4, v4, 0x1

    goto :goto_39

    .line 265
    :cond_4d
    const-string v1, "getGenre"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 266
    if-eqz v1, :cond_62

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "nollywood"

    invoke-static {v1, v3}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 267
    return v2

    .line 269
    :cond_62
    const-string v1, "getTitle"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 270
    if-eqz v1, :cond_71

    invoke-static {v1}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_71

    .line 271
    return v2

    .line 273
    :cond_71
    const-string v1, "getName"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 274
    if-eqz p0, :cond_80

    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_80

    .line 275
    return v2

    .line 277
    :cond_80
    return v0
.end method

.method private static isExclusiveIndiaDrama(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    .line 802
    const/4 v0, 0x0

    if-eqz p0, :cond_ce

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_ce

    .line 803
    :cond_f
    nop

    .line 804
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    move v3, v2

    :goto_1f
    const/4 v4, 0x1

    if-ge v2, v1, :cond_45

    aget-object v5, p0, v2

    .line 805
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 806
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2f

    goto :goto_42

    .line 807
    :cond_2f
    const-string v3, "india"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    const-string v3, "in"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_41

    .line 810
    :cond_40
    return v0

    .line 808
    :cond_41
    :goto_41
    move v3, v4

    .line 804
    :goto_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 813
    :cond_45
    if-nez v3, :cond_48

    return v0

    .line 815
    :cond_48
    const-string p0, ""

    if-nez p1, :cond_4d

    move-object p1, p0

    :cond_4d
    if-nez p2, :cond_50

    move-object p2, p0

    :cond_50
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 816
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_cd

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_78

    goto :goto_cd

    .line 817
    :cond_78
    nop

    .line 818
    sget-object p1, Lcom/miku/filter/HomeAndFilterGuard;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    move p2, v0

    move v1, p2

    :goto_88
    if-ge p2, p1, :cond_cc

    aget-object v2, p0, p2

    .line 819
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 820
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_97

    goto :goto_c9

    .line 821
    :cond_97
    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->sSafeSecondaryGenres:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    .line 822
    return v0

    .line 824
    :cond_a0
    const-string v3, "drama"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    const-string v3, "modern drama"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    const-string v3, "romance"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    .line 825
    const-string v3, "romantic"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    const-string v3, "melodrama"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c9

    .line 826
    :cond_c8
    move v1, v4

    .line 818
    :cond_c9
    :goto_c9
    add-int/lit8 p2, p2, 0x1

    goto :goto_88

    .line 829
    :cond_cc
    return v1

    .line 816
    :cond_cd
    :goto_cd
    return v0

    .line 802
    :cond_ce
    :goto_ce
    return v0
.end method

.method private static isNsfwText(Ljava/lang/String;)Z
    .registers 7

    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwFilterEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_text_on

    return v0

    :cond_nsfw_text_on
    .line 764
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 765
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 766
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    return v0

    .line 767
    :cond_f
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 768
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    return v0

    .line 769
    :cond_1e
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 770
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7e

    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_31

    goto :goto_7e

    .line 772
    :cond_31
    move v2, v0

    :goto_32
    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->sRegexRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_5c

    .line 773
    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->sRegexRules:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/regex/Pattern;

    .line 774
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_5b

    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_58

    goto :goto_5b

    .line 772
    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_32

    .line 775
    :cond_5b
    :goto_5b
    return v4

    .line 778
    :cond_5c
    nop

    :goto_5d
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sPhraseRules:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v0, p0, :cond_77

    .line 779
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sPhraseRules:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_74

    .line 780
    return v4

    .line 778
    :cond_74
    add-int/lit8 v0, v0, 0x1

    goto :goto_5d

    .line 783
    :cond_77
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sWordRules:Ljava/util/Set;

    invoke-static {v1, p0}, Lcom/miku/filter/HomeAndFilterGuard;->containsWordFromSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    return p0

    .line 770
    :cond_7e
    :goto_7e
    return v0
.end method

.method private static isWeirdIndiaDramaForHomeOrFilter(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    .line 352
    const-string v0, "getCountryName"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 353
    invoke-static {v0}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "india"

    invoke-static {v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    .line 354
    return v2

    .line 356
    :cond_14
    const-string v1, "romance"

    const-string v3, "drama"

    const/4 v4, 0x1

    if-eqz p1, :cond_2f

    invoke-static {p1}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_45

    invoke-static {p1}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_45

    :cond_2f
    if-eqz p2, :cond_47

    .line 357
    invoke-static {p2}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_45

    invoke-static {p2}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/miku/filter/HomeAndFilterGuard;->containsWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    :cond_45
    move v1, v4

    goto :goto_48

    :cond_47
    move v1, v2

    .line 358
    :goto_48
    if-nez v1, :cond_4b

    .line 359
    return v2

    .line 362
    :cond_4b
    const-string v1, "getTitle"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/miku/filter/HomeAndFilterGuard;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c3

    .line 363
    const-string v1, "getPostTitle"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/miku/filter/HomeAndFilterGuard;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c3

    .line 364
    const-string v1, "getDescription"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c3

    .line 365
    const-string v1, "getAka"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/miku/filter/HomeAndFilterGuard;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c3

    .line 366
    const-string v1, "getTag"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/miku/filter/HomeAndFilterGuard;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_88

    goto :goto_c3

    .line 369
    :cond_88
    const-string v1, "getStaffList"

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 370
    instance-of v3, v1, Ljava/util/List;

    if-eqz v3, :cond_b1

    .line 371
    check-cast v1, Ljava/util/List;

    .line 372
    move v3, v2

    :goto_95
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_b1

    .line 373
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 374
    if-eqz v5, :cond_ae

    const-string v6, "getName"

    invoke-static {v5, v6}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lcom/miku/filter/HomeAndFilterGuard;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_ae

    .line 375
    return v4

    .line 372
    :cond_ae
    add-int/lit8 v3, v3, 0x1

    goto :goto_95

    .line 381
    :cond_b1
    invoke-static {v0, p1, p2}, Lcom/miku/filter/HomeAndFilterGuard;->isExclusiveIndiaDrama(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c2

    .line 382
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->parseImdbRate(Ljava/lang/Object;)D

    move-result-wide p0

    .line 383
    const-wide/high16 v0, 0x401a000000000000L    # 6.5

    cmpg-double p0, p0, v0

    if-gez p0, :cond_c2

    .line 384
    return v4

    .line 387
    :cond_c2
    return v2

    .line 367
    :cond_c3
    :goto_c3
    return v4
.end method

.method private static isWordChar(C)Z
    .registers 2

    .line 910
    invoke-static {p0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-nez v0, :cond_14

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_14

    invoke-static {p0}, Ljava/lang/Character;->getType(C)I

    move-result p0

    const/4 v0, 0x6

    if-ne p0, v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 p0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 p0, 0x1

    :goto_15
    return p0
.end method

.method public static declared-synchronized loadFromJsonString(Ljava/lang/String;)V
    .registers 11

    const-class v0, Lcom/miku/filter/HomeAndFilterGuard;

    monitor-enter v0

    .line 150
    if-eqz p0, :cond_11f

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_11c

    if-eqz v1, :cond_d

    goto/16 :goto_11f

    .line 152
    :cond_d
    :try_start_d
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 153
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sWordRules:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 154
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sPhraseRules:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 155
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sRegexRules:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 156
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 157
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 158
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 159
    sget-object p0, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 161
    const-string p0, "allowlist_exact_titles"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    invoke-static {p0, v2}, Lcom/miku/filter/HomeAndFilterGuard;->addArr(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 162
    const-string p0, "allowlist_exceptions"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    invoke-static {p0, v2}, Lcom/miku/filter/HomeAndFilterGuard;->addArr(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 163
    const-string p0, "query_block_regex"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->addRegex(Lorg/json/JSONArray;)V

    .line 165
    const-string p0, "module_a"

    const-string v2, "module_b"

    const-string v3, "module_c"

    filled-new-array {p0, v2, v3}, [Ljava/lang/String;

    move-result-object p0

    .line 166
    const/4 v2, 0x0

    move v3, v2

    :goto_60
    const/4 v4, 0x3

    if-ge v3, v4, :cond_115

    aget-object v4, p0, v3

    .line 167
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 168
    if-nez v4, :cond_6d

    goto/16 :goto_111

    .line 169
    :cond_6d
    const-string v5, "genre_and_category_blocklist"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    sget-object v6, Lcom/miku/filter/HomeAndFilterGuard;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v5, v6}, Lcom/miku/filter/HomeAndFilterGuard;->addArr(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 170
    const-string v5, "tag_blocklist"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    sget-object v6, Lcom/miku/filter/HomeAndFilterGuard;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v5, v6}, Lcom/miku/filter/HomeAndFilterGuard;->addArr(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 171
    const-string v5, "rating_values_always_block"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    sget-object v6, Lcom/miku/filter/HomeAndFilterGuard;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-static {v5, v6}, Lcom/miku/filter/HomeAndFilterGuard;->addArr(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 172
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 173
    :cond_92
    :goto_92
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_111

    .line 174
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 175
    const-string v7, "genre_and_category_blocklist"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_92

    const-string v7, "tag_blocklist"

    .line 176
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_92

    const-string v7, "rating_values_always_block"

    .line 177
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_92

    const-string v7, "rating_values_optional_block"

    .line 178
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_92

    const-string v7, "field_names_to_check"

    .line 179
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c7

    .line 180
    goto :goto_92

    .line 182
    :cond_c7
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 183
    if-nez v7, :cond_ce

    goto :goto_92

    .line 184
    :cond_ce
    const-string v8, "regex"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_da

    .line 185
    invoke-static {v7}, Lcom/miku/filter/HomeAndFilterGuard;->addRegex(Lorg/json/JSONArray;)V

    goto :goto_110

    .line 187
    :cond_da
    move v6, v2

    :goto_db
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_110

    .line 188
    const-string v8, ""

    invoke-virtual {v7, v6, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 189
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_f2

    goto :goto_10d

    .line 190
    :cond_f2
    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_100

    .line 191
    sget-object v9, Lcom/miku/filter/HomeAndFilterGuard;->sPhraseRules:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10d

    .line 192
    :cond_100
    sget-object v9, Lcom/miku/filter/HomeAndFilterGuard;->sNeverBlockSingleWords:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10d

    .line 193
    sget-object v9, Lcom/miku/filter/HomeAndFilterGuard;->sWordRules:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 187
    :cond_10d
    :goto_10d
    add-int/lit8 v6, v6, 0x1

    goto :goto_db

    .line 197
    :cond_110
    :goto_110
    goto :goto_92

    .line 166
    :cond_111
    :goto_111
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_60

    .line 199
    :cond_115
    const/4 p0, 0x1

    sput-boolean p0, Lcom/miku/filter/HomeAndFilterGuard;->sLoaded:Z
    :try_end_118
    .catchall {:try_start_d .. :try_end_118} :catchall_119

    .line 201
    goto :goto_11a

    .line 200
    :catchall_119
    move-exception p0

    .line 202
    :goto_11a
    monitor-exit v0

    return-void

    .line 149
    :catchall_11c
    move-exception p0

    :try_start_11d
    monitor-exit v0
    :try_end_11e
    .catchall {:try_start_11d .. :try_end_11e} :catchall_11c

    throw p0

    .line 150
    :cond_11f
    :goto_11f
    monitor-exit v0

    return-void
.end method

.method private static matchesIndiaSoftcore(Ljava/lang/String;Z)Z
    .registers 6

    .line 787
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 788
    :cond_4
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 789
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_48

    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_48

    .line 790
    :cond_17
    move v1, v0

    :goto_18
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_33

    .line 791
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/miku/filter/HomeAndFilterGuard;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 792
    return v3

    .line 790
    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 795
    :cond_33
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcoreWords:Ljava/util/Set;

    invoke-static {p0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->containsWordFromSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 796
    return v3

    .line 798
    :cond_3c
    if-eqz p1, :cond_47

    sget-object p1, Lcom/miku/filter/HomeAndFilterGuard;->sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;

    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->containsWordFromSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_47

    move v0, v3

    :cond_47
    return v0

    .line 789
    :cond_48
    :goto_48
    return v0
.end method

.method private static parseImdbRate(Ljava/lang/Object;)D
    .registers 4

    .line 833
    const-string v0, "getImdbRate"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 834
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 835
    :cond_12
    const-string v0, "getImdbRatingValue"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 837
    :cond_18
    const-wide/16 v1, 0x0

    if-eqz v0, :cond_32

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_32

    .line 839
    :cond_27
    :try_start_27
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_30

    return-wide v0

    .line 840
    :catchall_30
    move-exception p0

    .line 841
    return-wide v1

    .line 837
    :cond_32
    :goto_32
    return-wide v1
.end method

.method private static replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 737
    nop

    .line 738
    :try_start_1
    invoke-interface {p3}, Ljava/util/List;->clear()V

    .line 739
    invoke-interface {p3, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    .line 740
    return-void

    .line 741
    :catchall_8
    move-exception p3

    .line 743
    const/4 p3, 0x1

    if-eqz p1, :cond_24

    .line 745
    :try_start_c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v1, p3, [Ljava/lang/Class;

    const-class v2, Ljava/util/List;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 746
    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_23

    .line 747
    return-void

    .line 748
    :catchall_23
    move-exception p1

    .line 751
    :cond_24
    if-eqz p2, :cond_36

    .line 753
    :try_start_26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 754
    invoke-virtual {p1, p3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 755
    invoke-virtual {p1, p0, p4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_34
    .catchall {:try_start_26 .. :try_end_34} :catchall_35

    .line 757
    goto :goto_36

    .line 756
    :catchall_35
    move-exception p0

    .line 759
    :cond_36
    :goto_36
    return-void
.end method

.method public static resetAutoLoadStreak(Ljava/lang/Object;)V
    .registers 3

    .line 532
    if-nez p0, :cond_3

    return-void

    .line 533
    :cond_3
    sget-object v0, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 534
    :try_start_6
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    monitor-exit v0

    .line 536
    return-void

    .line 535
    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private static sanitizeChannelFilters(Ljava/lang/Object;)V
    .registers 4

    .line 421
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_5

    return-void

    .line 422
    :cond_5
    check-cast p0, Ljava/util/List;

    .line 423
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 424
    if-nez v0, :cond_18

    goto :goto_b

    .line 426
    :cond_18
    const-string v1, "getFilterValsV2"

    const-string v2, "filterValsV2"

    invoke-static {v0, v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->sanitizeFilterValList(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    const-string v1, "getItems"

    const-string v2, "items"

    invoke-static {v0, v1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->sanitizeFilterValList(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    goto :goto_b

    .line 429
    :cond_27
    return-void
.end method

.method public static sanitizeFilterItems(Ljava/lang/Object;)V
    .registers 8

    .line 393
    if-nez p0, :cond_3

    return-void

    .line 394
    :cond_3
    invoke-static {}, Lcom/miku/filter/HomeAndFilterGuard;->ensureLoaded()V

    .line 397
    const-string v0, "getTypeList"

    invoke-static {p0, v0}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 398
    instance-of v1, v0, Ljava/util/List;

    const-string v2, "getItems"

    if-eqz v1, :cond_4f

    .line 399
    check-cast v0, Ljava/util/List;

    .line 400
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 401
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1d
    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 402
    if-nez v4, :cond_2a

    goto :goto_1d

    .line 403
    :cond_2a
    const-string v5, "getChannelName"

    invoke-static {v4, v5}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 404
    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedCountryString(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1d

    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->isNsfwText(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3d

    .line 405
    goto :goto_1d

    .line 407
    :cond_3d
    invoke-static {v4, v2}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/miku/filter/HomeAndFilterGuard;->sanitizeChannelFilters(Ljava/lang/Object;)V

    .line 408
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    goto :goto_1d

    .line 410
    :cond_48
    const-string v3, "setTypeList"

    const-string v4, "typeList"

    invoke-static {p0, v3, v4, v0, v1}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 414
    :cond_4f
    invoke-static {p0, v2}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 415
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_5a

    .line 416
    invoke-static {p0}, Lcom/miku/filter/HomeAndFilterGuard;->sanitizeChannelFilters(Ljava/lang/Object;)V

    .line 418
    :cond_5a
    return-void
.end method

.method private static sanitizeFilterValList(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 432
    invoke-static {p0, p1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 433
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_9

    return-void

    .line 434
    :cond_9
    check-cast p1, Ljava/util/List;

    .line 435
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 436
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 437
    if-nez v2, :cond_25

    goto :goto_18

    .line 438
    :cond_25
    const-string v3, "getName"

    invoke-static {v2, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 439
    if-nez v3, :cond_33

    const-string v3, "getTitle"

    invoke-static {v2, v3}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 440
    :cond_33
    const-string v4, "getId"

    invoke-static {v2, v4}, Lcom/miku/filter/HomeAndFilterGuard;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 441
    invoke-static {v3, v4}, Lcom/miku/filter/HomeAndFilterGuard;->isBlockedFilterChip(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 442
    goto :goto_18

    .line 444
    :cond_40
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 445
    goto :goto_18

    .line 446
    :cond_44
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_52

    .line 447
    const/4 v1, 0x0

    invoke-static {p0, v1, p2, p1, v0}, Lcom/miku/filter/HomeAndFilterGuard;->replaceListContentsOrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 449
    :cond_52
    return-void
.end method

.method public static shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7

    .line 507
    const/4 v0, 0x0

    if-eqz p0, :cond_6e

    if-nez p1, :cond_6

    goto :goto_6e

    .line 508
    :cond_6
    const-string v1, "getItems"

    invoke-static {p1, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 509
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_25

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_25

    .line 510
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 511
    :try_start_1b
    sget-object p1, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    monitor-exit v1

    .line 513
    return v0

    .line 512
    :catchall_22
    move-exception p0

    monitor-exit v1
    :try_end_24
    .catchall {:try_start_1b .. :try_end_24} :catchall_22

    throw p0

    .line 515
    :cond_25
    const-string v1, "getPager"

    invoke-static {p1, v1}, Lcom/miku/filter/HomeAndFilterGuard;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 516
    const/4 v1, 0x1

    if-eqz p1, :cond_38

    const-string v2, "getHasMore"

    invoke-static {p1, v2}, Lcom/miku/filter/HomeAndFilterGuard;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_38

    move p1, v1

    goto :goto_39

    :cond_38
    move p1, v0

    .line 517
    :goto_39
    if-nez p1, :cond_48

    .line 518
    sget-object p1, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 519
    :try_start_3e
    sget-object v1, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    monitor-exit p1

    .line 521
    return v0

    .line 520
    :catchall_45
    move-exception p0

    monitor-exit p1
    :try_end_47
    .catchall {:try_start_3e .. :try_end_47} :catchall_45

    throw p0

    .line 523
    :cond_48
    sget-object p1, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 524
    :try_start_4b
    sget-object v2, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 525
    if-nez v2, :cond_57

    move v2, v0

    goto :goto_5b

    :cond_57
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_5b
    add-int/2addr v2, v1

    .line 526
    sget-object v3, Lcom/miku/filter/HomeAndFilterGuard;->sAutoLoadStreaks:Ljava/util/WeakHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, p0, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    const/4 p0, 0x3

    if-gt v2, p0, :cond_69

    move v0, v1

    :cond_69
    monitor-exit p1

    return v0

    .line 528
    :catchall_6b
    move-exception p0

    monitor-exit p1
    :try_end_6d
    .catchall {:try_start_4b .. :try_end_6d} :catchall_6b

    throw p0

    .line 507
    :cond_6e
    :goto_6e
    return v0
.end method
