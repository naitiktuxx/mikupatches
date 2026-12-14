.class public final Lapp/patches/ui/PlayerFeedFilterHelper;
.super Ljava/lang/Object;
.source "PlayerFeedFilterHelper.java"


# static fields
.field private static final ASSET_NAME:Ljava/lang/String; = "filter_data.b64.txt"

.field private static final COMBINING_MARKS:Ljava/util/regex/Pattern;

.field private static final DELIM_SPLIT:Ljava/util/regex/Pattern;

.field private static final DUB_SUFFIX:Ljava/util/regex/Pattern;

.field private static final EDITION_NOISE:Ljava/util/regex/Pattern;

.field private static final MULTI_SPACE:Ljava/util/regex/Pattern;

.field private static final NON_ALNUM_KEEP_DEV:Ljava/util/regex/Pattern;

.field private static final sAllowlistExact:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sDescStrongRegexRules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private static final sEmptyPageStreaks:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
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

.field private static final sLeetMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLoaded:Z

.field private static final sLock:Ljava/lang/Object;

.field private static final sModuleAStrongPhrases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sModuleAStrongWords:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

    .line 29
    const-string v0, "\\p{M}+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    .line 30
    const-string v0, "[,/|;\u2022\\n]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "[^\\p{L}\\p{Nd}+]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->NON_ALNUM_KEEP_DEV:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "\\s*(?:\\[[^\\]]*\\]|\\([^)]*\\))\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->EDITION_NOISE:Ljava/util/regex/Pattern;

    .line 34
    const-string v0, "\\s*[-:|]?\\s*\\b(?:hindi|english|tamil|telugu|malayalam|kannada|bengali|punjabi|marathi|gujarati|bhojpuri|urdu|arabic|spanish|french|korean|japanese|chinese|indonesian|thai|vietnamese|russian|portuguese|german|turkish|dubbed|sub|subs|subbed|dual\\s+audio|multi\\s+audio|camrip|hdrip|webrip|bluray|1080p|720p|480p|4k)\\b.*$"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->DUB_SUFFIX:Ljava/util/regex/Pattern;

    .line 39
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLock:Ljava/lang/Object;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    .line 43
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    .line 51
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "leak"

    const-string v2, "viral"

    const-string v3, "leaked"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sNeverBlockSingleWords:Ljava/util/Set;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    .line 55
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    .line 58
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

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcoreWords:Ljava/util/Set;

    .line 72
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

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;

    .line 76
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

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    .line 85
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

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sSafeSecondaryGenres:Ljava/util/Set;

    .line 93
    invoke-static {}, Lapp/patches/ui/PlayerFeedFilterHelper;->installDefaultFallbackRules()V

    .line 94
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    return-void
.end method

.method private static addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 863
    if-eqz p1, :cond_f

    .line 864
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 865
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 866
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 869
    :cond_f
    return-void
.end method

.method private static addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 872
    invoke-static {p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 873
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 874
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 876
    :cond_d
    return-void
.end method

.method private static applyLeetAndCollapse(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 901
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 902
    const/4 v1, 0x0

    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 903
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 904
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Character;

    .line 905
    if-eqz v3, :cond_26

    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v2

    :cond_26
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 902
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 907
    :cond_2c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static basicNormalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 893
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 894
    :cond_5
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 895
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 896
    const/16 v0, 0x27

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 897
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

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

    .line 926
    const/4 v0, 0x0

    move v1, v0

    .line 927
    :goto_2
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3d

    .line 928
    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isWordChar(C)Z

    move-result v3

    if-nez v3, :cond_19

    goto :goto_1b

    :cond_19
    move v3, v0

    goto :goto_1c

    :cond_1b
    :goto_1b
    move v3, v2

    .line 929
    :goto_1c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    .line 930
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_34

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isWordChar(C)Z

    move-result v4

    if-nez v4, :cond_32

    goto :goto_34

    :cond_32
    move v4, v0

    goto :goto_35

    :cond_34
    :goto_34
    move v4, v2

    .line 931
    :goto_35
    if-eqz v3, :cond_3a

    if-eqz v4, :cond_3a

    .line 932
    return v2

    .line 934
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    .line 935
    goto :goto_2

    .line 936
    :cond_3d
    return v0
.end method

.method private static checkStaffAndTrailerNsfw(Ljava/lang/Object;)Z
    .registers 7

    .line 606
    const-string v0, "getStaffList"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 607
    instance-of v1, v0, Ljava/util/List;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2b

    .line 608
    check-cast v0, Ljava/util/List;

    .line 609
    move v1, v2

    :goto_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_2b

    .line 610
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 611
    if-eqz v4, :cond_28

    .line 612
    const-string v5, "getName"

    invoke-static {v4, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 613
    invoke-static {v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 614
    return v3

    .line 609
    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 619
    :cond_2b
    const-string v0, "getTrailer"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 620
    if-eqz p0, :cond_40

    .line 621
    const-string v0, "getMusicName"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 622
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_40

    .line 623
    return v3

    .line 626
    :cond_40
    return v2
.end method

.method private static collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 825
    if-nez p0, :cond_3

    return-void

    .line 826
    :cond_3
    const-string v0, "getSubjectId"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V

    .line 827
    const-string p1, "getTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V

    .line 828
    const-string p1, "getPostTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V

    .line 829
    const-string p1, "getAka"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 830
    if-eqz p0, :cond_3e

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3e

    .line 831
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v0, 0x0

    :goto_34
    if-ge v0, p1, :cond_3e

    aget-object v1, p0, v0

    .line 832
    invoke-static {p2, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V

    .line 831
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 835
    :cond_3e
    return-void
.end method

.method private static compilePatterns(Lorg/json/JSONArray;Z)V
    .registers 5

    .line 353
    if-nez p0, :cond_3

    return-void

    .line 354
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 355
    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 356
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_29

    .line 358
    :cond_17
    :try_start_17
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 359
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 360
    if-eqz p1, :cond_27

    .line 361
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_28

    .line 364
    :cond_27
    goto :goto_29

    .line 363
    :catchall_28
    move-exception v1

    .line 354
    :goto_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 366
    :cond_2c
    return-void
.end method

.method private static containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z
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

    .line 911
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_52

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_52

    .line 912
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 913
    move v2, v1

    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_40

    .line 914
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 915
    invoke-static {v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isWordChar(C)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 916
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 917
    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3d

    .line 918
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    return v4

    .line 919
    :cond_3a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 913
    :cond_3d
    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 922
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

    .line 911
    :cond_52
    :goto_52
    return v1
.end method

.method private static containsGenreWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 713
    const/4 v0, 0x0

    if-eqz p0, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_33

    .line 714
    :cond_a
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 715
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 716
    array-length v1, p0

    move v2, v0

    :goto_18
    if-ge v2, v1, :cond_32

    aget-object v3, p0, v2

    .line 717
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 718
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_30

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2d

    goto :goto_30

    .line 716
    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 719
    :cond_30
    :goto_30
    const/4 p0, 0x1

    return p0

    .line 722
    :cond_32
    return v0

    .line 713
    :cond_33
    :goto_33
    return v0
.end method

.method private static containsTokenWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 702
    const/4 v0, 0x0

    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2c

    .line 703
    :cond_a
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 704
    array-length v1, p0

    move v2, v0

    :goto_18
    if-ge v2, v1, :cond_2b

    aget-object v3, p0, v2

    .line 705
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 706
    const/4 p0, 0x1

    return p0

    .line 704
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 709
    :cond_2b
    return v0

    .line 702
    :cond_2c
    :goto_2c
    return v0
.end method

.method private static decodeBase64(Ljava/lang/String;)[B
    .registers 9

    .line 196
    const-class v0, Ljava/lang/String;

    const-string v1, "decode"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_7
    const-string v5, "android.util.Base64"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 197
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v5, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 198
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

    .line 199
    :catchall_29
    move-exception v5

    .line 201
    :try_start_2a
    const-string v5, "java.util.Base64"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 202
    const-string v6, "getDecoder"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 203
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

    .line 204
    :catchall_55
    move-exception p0

    .line 205
    new-array p0, v4, [B

    return-object p0
.end method

.method private static decodeBase64Gzip(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->decodeBase64(Ljava/lang/String;)[B

    move-result-object p0

    .line 183
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 184
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 185
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 187
    :goto_1b
    invoke-virtual {v0, v1}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_27

    .line 188
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1b

    .line 190
    :cond_27
    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 191
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ensureLoadedFromObject(Ljava/lang/Object;)V
    .registers 2

    .line 211
    sget-boolean v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z

    if-eqz v0, :cond_5

    .line 212
    return-void

    .line 214
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->extractContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    .line 215
    if-eqz p0, :cond_e

    .line 216
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->init(Landroid/content/Context;)V

    .line 218
    :cond_e
    return-void
.end method

.method private static extractContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 5

    .line 221
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_7

    .line 222
    check-cast p0, Landroid/content/Context;

    return-object p0

    .line 224
    :cond_7
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_12

    .line 225
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 227
    :cond_12
    const/4 v0, 0x0

    if-eqz p0, :cond_4b

    .line 229
    :try_start_15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContext"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 230
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 231
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_2e

    .line 232
    check-cast v1, Landroid/content/Context;
    :try_end_2d
    .catchall {:try_start_15 .. :try_end_2d} :catchall_2f

    return-object v1

    .line 235
    :cond_2e
    goto :goto_30

    .line 234
    :catchall_2f
    move-exception v1

    .line 237
    :goto_30
    :try_start_30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getActivity"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 238
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 239
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_49

    .line 240
    check-cast p0, Landroid/content/Context;
    :try_end_48
    .catchall {:try_start_30 .. :try_end_48} :catchall_4a

    return-object p0

    .line 243
    :cond_49
    goto :goto_4b

    .line 242
    :catchall_4a
    move-exception p0

    .line 246
    :cond_4b
    :goto_4b
    const/4 p0, 0x0

    :try_start_4c
    const-string v1, "com.blankj.utilcode.util.Utils"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 247
    const-string v2, "a"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 248
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_67

    .line 249
    check-cast v1, Landroid/content/Context;
    :try_end_66
    .catchall {:try_start_4c .. :try_end_66} :catchall_68

    return-object v1

    .line 252
    :cond_67
    goto :goto_69

    .line 251
    :catchall_68
    move-exception v1

    .line 254
    :goto_69
    :try_start_69
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 255
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 256
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_84

    .line 257
    check-cast v0, Landroid/content/Context;
    :try_end_83
    .catchall {:try_start_69 .. :try_end_83} :catchall_85

    return-object v0

    .line 260
    :cond_84
    goto :goto_86

    .line 259
    :catchall_85
    move-exception v0

    .line 261
    :goto_86
    return-object p0
.end method

.method public static filterFeedItems(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 396
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->ensureLoadedFromObject(Ljava/lang/Object;)V

    .line 397
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 398
    if-eqz p1, :cond_6c

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_6c

    .line 402
    :cond_11
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 403
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 404
    invoke-static {v1, p3}, Lapp/patches/ui/PlayerFeedFilterHelper;->addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V

    .line 405
    invoke-static {p2, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 407
    const/4 p2, 0x0

    if-eqz p4, :cond_35

    .line 408
    move p3, p2

    :goto_25
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v3

    if-ge p3, v3, :cond_35

    .line 409
    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 408
    add-int/lit8 p3, p3, 0x1

    goto :goto_25

    .line 413
    :cond_35
    nop

    :goto_36
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_60

    .line 414
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    .line 415
    if-nez p3, :cond_43

    .line 416
    goto :goto_5d

    .line 418
    :cond_43
    invoke-static {p3, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->isExcludedByIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p4

    if-eqz p4, :cond_4a

    .line 419
    goto :goto_5d

    .line 421
    :cond_4a
    invoke-static {p3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isAdultSubject(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_5d

    invoke-static {p3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isWeirdFeedSuggestion(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_57

    .line 422
    goto :goto_5d

    .line 424
    :cond_57
    invoke-static {p3, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 425
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 413
    :cond_5d
    :goto_5d
    add-int/lit8 p2, p2, 0x1

    goto :goto_36

    .line 428
    :cond_60
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6b

    if-eqz p0, :cond_6b

    .line 429
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->resetAutoLoadMoreState(Ljava/lang/Object;)V

    .line 431
    :cond_6b
    return-object v0

    .line 399
    :cond_6c
    :goto_6c
    return-object v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .registers 6

    const-class v0, Lapp/patches/ui/PlayerFeedFilterHelper;

    monitor-enter v0

    .line 163
    :try_start_3
    sget-boolean v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_46

    if-nez v1, :cond_44

    if-nez p0, :cond_a

    goto :goto_44

    .line 167
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "filter_data.b64.txt"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 168
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 169
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 171
    :goto_21
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2d

    .line 172
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_21

    .line 174
    :cond_2d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 175
    const-string p0, "UTF-8"

    invoke-virtual {v1, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->decodeBase64Gzip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadFromJsonString(Ljava/lang/String;)V

    .line 176
    const/4 p0, 0x1

    sput-boolean p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z
    :try_end_40
    .catchall {:try_start_a .. :try_end_40} :catchall_41

    .line 178
    goto :goto_42

    .line 177
    :catchall_41
    move-exception p0

    .line 179
    :goto_42
    monitor-exit v0

    return-void

    .line 164
    :cond_44
    :goto_44
    monitor-exit v0

    return-void

    .line 162
    :catchall_46
    move-exception p0

    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p0
.end method

.method private static installDefaultFallbackRules()V
    .registers 84

    .line 100
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x30

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x6f

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x31

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x69

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x33

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x65

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x34

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x61

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x35

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v3, 0x73

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x40

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x24

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    const-string v82, "molest"

    const-string v83, "molestation"

    const-string v4, "porn"

    const-string v5, "porno"

    const-string v6, "pornography"

    const-string v7, "pornstar"

    const-string v8, "xxx"

    const-string v9, "nsfw"

    const-string v10, "hentai"

    const-string v11, "ecchi"

    const-string v12, "erotic"

    const-string v13, "erotica"

    const-string v14, "erotism"

    const-string v15, "softcore"

    const-string v16, "hardcore"

    const-string v17, "nude"

    const-string v18, "nudes"

    const-string v19, "nudity"

    const-string v20, "naked"

    const-string v21, "topless"

    const-string v22, "striptease"

    const-string v23, "stripper"

    const-string v24, "orgy"

    const-string v25, "threesome"

    const-string v26, "gangbang"

    const-string v27, "bdsm"

    const-string v28, "fetish"

    const-string v29, "milf"

    const-string v30, "cumshot"

    const-string v31, "blowjob"

    const-string v32, "handjob"

    const-string v33, "vibrator"

    const-string v34, "dildo"

    const-string v35, "masturbation"

    const-string v36, "masturbate"

    const-string v37, "incest"

    const-string v38, "stepmom"

    const-string v39, "stepsister"

    const-string v40, "escort"

    const-string v41, "brothel"

    const-string v42, "slut"

    const-string v43, "whore"

    const-string v44, "hooker"

    const-string v45, "onlyfans"

    const-string v46, "chudai"

    const-string v47, "chod"

    const-string v48, "randi"

    const-string v49, "lund"

    const-string v50, "lauda"

    const-string v51, "gaand"

    const-string v52, "bhosdi"

    const-string v53, "bhosda"

    const-string v54, "chut"

    const-string v55, "ullu"

    const-string v56, "kooku"

    const-string v57, "voovi"

    const-string v58, "atrangii"

    const-string v59, "primeplay"

    const-string v60, "altbalaji"

    const-string v61, "altt"

    const-string v62, "moodx"

    const-string v63, "fliz"

    const-string v64, "neonx"

    const-string v65, "hotmasti"

    const-string v66, "hotshots"

    const-string v67, "primeshots"

    const-string v68, "nuefliks"

    const-string v69, "boomex"

    const-string v70, "besharams"

    const-string v71, "triflicks"

    const-string v72, "mojflix"

    const-string v73, "charmsukh"

    const-string v74, "mastram"

    const-string v75, "kamasutra"

    const-string v76, "suhagraat"

    const-string v77, "tharki"

    const-string v78, "nainsukh"

    const-string v79, "rape"

    const-string v80, "rapist"

    const-string v81, "gangrape"

    filled-new-array/range {v4 .. v83}, [Ljava/lang/String;

    move-result-object v0

    .line 121
    const/4 v1, 0x0

    :goto_110
    const/16 v2, 0x50

    if-ge v1, v2, :cond_123

    aget-object v2, v0, v1

    .line 122
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 123
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 121
    add-int/lit8 v1, v1, 0x1

    goto :goto_110

    .line 126
    :cond_123
    const-string v37, "steamy"

    const-string v38, "sensual"

    const-string v2, "adult"

    const-string v3, "adults"

    const-string v4, "adult only"

    const-string v5, "adult content"

    const-string v6, "adult movie"

    const-string v7, "adult movies"

    const-string v8, "adult series"

    const-string v9, "adult animation"

    const-string v10, "adult video"

    const-string v11, "18+"

    const-string v12, "21+"

    const-string v13, "r18"

    const-string v14, "r-18"

    const-string v15, "erotic"

    const-string v16, "erotica"

    const-string v17, "erotic drama"

    const-string v18, "erotic thriller"

    const-string v19, "erotic romance"

    const-string v20, "erotic comedy"

    const-string v21, "hentai"

    const-string v22, "ecchi"

    const-string v23, "smut"

    const-string v24, "xxx"

    const-string v25, "nsfw"

    const-string v26, "softcore"

    const-string v27, "hardcore"

    const-string v28, "hot"

    const-string v29, "bold"

    const-string v30, "uncut"

    const-string v31, "uncensored"

    const-string v32, "unrated"

    const-string v33, "nudity"

    const-string v34, "sexual content"

    const-string v35, "sex comedy"

    const-string v36, "sex drama"

    filled-new-array/range {v2 .. v38}, [Ljava/lang/String;

    move-result-object v0

    .line 134
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 136
    const-string v37, "devar"

    const-string v38, "tharki"

    const-string v2, "adult"

    const-string v3, "nsfw"

    const-string v4, "18+"

    const-string v5, "21+"

    const-string v6, "xxx"

    const-string v7, "erotic"

    const-string v8, "erotica"

    const-string v9, "sex"

    const-string v10, "sexual"

    const-string v11, "sexy"

    const-string v12, "nudity"

    const-string v13, "nude"

    const-string v14, "softcore"

    const-string v15, "hardcore"

    const-string v16, "fetish"

    const-string v17, "bdsm"

    const-string v18, "hentai"

    const-string v19, "ecchi"

    const-string v20, "ullu"

    const-string v21, "kooku"

    const-string v22, "voovi"

    const-string v23, "atrangii"

    const-string v24, "primeplay"

    const-string v25, "altbalaji"

    const-string v26, "altt"

    const-string v27, "moodx"

    const-string v28, "fliz"

    const-string v29, "neonx"

    const-string v30, "hotmasti"

    const-string v31, "hotshots"

    const-string v32, "primeshots"

    const-string v33, "uncut"

    const-string v34, "uncensored"

    const-string v35, "bhabhi"

    const-string v36, "aunty"

    filled-new-array/range {v2 .. v38}, [Ljava/lang/String;

    move-result-object v0

    .line 143
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 145
    const-string v14, "adult"

    const-string v15, "mature_18"

    const-string v2, "nc-17"

    const-string v3, "x"

    const-string v4, "xxx"

    const-string v5, "r18"

    const-string v6, "r18+"

    const-string v7, "18+"

    const-string v8, "21+"

    const-string v9, "adults only"

    const-string v10, "ao"

    const-string v11, "a"

    const-string v12, "a (adult)"

    const-string v13, "r(a)"

    filled-new-array/range {v2 .. v15}, [Ljava/lang/String;

    move-result-object v0

    .line 149
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 152
    :try_start_1fa
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    const-string v1, "(?i)\\b(18\\s*\\+|21\\s*\\+|r\\s*-?\\s*18)\\b"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    const-string v1, "(?i)\\bs\\W?e\\W?x\\W?(y|ual)?\\b"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    const-string v1, "(?i)\\bp\\W?[o0]\\W?r\\W?n(o)?\\b"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    const-string v1, "(?i)\\bn\\W?s\\W?f\\W?w\\b"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    const-string v1, "(?i)\\bx{3,}\\b"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    const-string v1, "(?i)\\b(tharki|chacha\\s*420|nain\\s*sukh)\\b"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_23c
    .catchall {:try_start_1fa .. :try_end_23c} :catchall_23d

    .line 159
    goto :goto_23e

    .line 158
    :catchall_23d
    move-exception v0

    .line 160
    :goto_23e
    return-void
.end method

.method private static invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 2

    .line 957
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 958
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

    .line 962
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 963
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

    .line 945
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

    .line 946
    :catchall_12
    move-exception p0

    .line 947
    const/4 p0, 0x0

    return-object p0
.end method

.method private static invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 952
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 953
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

.method public static isAdultSubject(Ljava/lang/Object;)Z
    .registers 7

    invoke-static {}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwFilterEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_adult_on

    return v0

    :cond_nsfw_adult_on
    .line 468
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 469
    return v0

    .line 471
    :cond_4
    const/4 v1, 0x0

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->ensureLoadedFromObject(Ljava/lang/Object;)V

    .line 472
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_13

    .line 473
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 476
    :cond_13
    const-string v1, "getRestrictKid"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_1d

    .line 477
    return v2

    .line 479
    :cond_1d
    const-string v1, "isAdult"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_114

    const-string v1, "getIsAdult"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    goto/16 :goto_114

    .line 482
    :cond_2f
    const-string v1, "getContentRating"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedRating(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_113

    .line 483
    const-string v1, "getRestrictLevel"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedRating(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_49

    goto/16 :goto_113

    .line 487
    :cond_49
    const-string v1, "getGenre"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 488
    const-string v3, "getCategory"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 489
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v1, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_112

    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    .line 490
    invoke-static {v3, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_112

    .line 491
    const-string v1, "getTag"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_75

    goto/16 :goto_112

    .line 495
    :cond_75
    const-string v1, "getTags"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 496
    instance-of v3, v1, Ljava/util/List;

    if-eqz v3, :cond_9e

    .line 497
    check-cast v1, Ljava/util/List;

    .line 498
    move v3, v0

    :goto_82
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9e

    .line 499
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 500
    if-eqz v4, :cond_9b

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v4, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v4

    if-eqz v4, :cond_9b

    .line 501
    return v2

    .line 498
    :cond_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_82

    .line 506
    :cond_9e
    const-string v1, "getTitle"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 507
    const-string v3, "getPostTitle"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 508
    const-string v4, "getTopicType"

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 509
    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_111

    invoke-static {v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_111

    invoke-static {v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c3

    goto :goto_111

    .line 513
    :cond_c3
    const-string v1, "getAka"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 514
    if-eqz v1, :cond_e6

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e6

    .line 515
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    .line 516
    array-length v3, v1

    :goto_d8
    if-ge v0, v3, :cond_e6

    aget-object v4, v1, v0

    .line 517
    invoke-static {v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e3

    .line 518
    return v2

    .line 516
    :cond_e3
    add-int/lit8 v0, v0, 0x1

    goto :goto_d8

    .line 523
    :cond_e6
    const-string v0, "getDescription"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 524
    if-eqz v0, :cond_105

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_105

    .line 525
    invoke-static {v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesStrongAdultDescription(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_104

    invoke-static {v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_105

    .line 526
    :cond_104
    return v2

    .line 530
    :cond_105
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkStaffAndTrailerNsfw(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 531
    return v2

    .line 534
    :cond_10c
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->isIndiaDramaSoftcoreText(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 510
    :cond_111
    :goto_111
    return v2

    .line 492
    :cond_112
    :goto_112
    return v2

    .line 484
    :cond_113
    :goto_113
    return v2

    .line 480
    :cond_114
    :goto_114
    return v2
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

    .line 801
    const/4 v0, 0x0

    if-eqz p0, :cond_4b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_4b

    .line 802
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 803
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    return v2

    .line 804
    :cond_1c
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 805
    array-length v1, p0

    move v3, v0

    :goto_24
    if-ge v3, v1, :cond_4a

    aget-object v4, p0, v3

    .line 806
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 807
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_39

    goto :goto_46

    .line 808
    :cond_39
    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    invoke-static {v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_46

    goto :goto_49

    .line 805
    :cond_46
    :goto_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 809
    :cond_49
    :goto_49
    return v2

    .line 812
    :cond_4a
    return v0

    .line 801
    :cond_4b
    :goto_4b
    return v0
.end method

.method private static isBlockedRating(Ljava/lang/String;)Z
    .registers 7

    .line 787
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 788
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 789
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    return v0

    .line 790
    :cond_15
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1f

    return v2

    .line 791
    :cond_1f
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 792
    array-length v1, p0

    move v3, v0

    :goto_27
    if-ge v3, v1, :cond_3b

    aget-object v4, p0, v3

    .line 793
    sget-object v5, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 794
    return v2

    .line 792
    :cond_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    .line 797
    :cond_3b
    return v0
.end method

.method private static isExcludedByIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 838
    const-string v0, "getSubjectId"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 839
    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 840
    return v1

    .line 842
    :cond_1e
    const-string p1, "getTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 843
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_35

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 844
    return v1

    .line 846
    :cond_35
    const-string p1, "getPostTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 847
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 848
    return v1

    .line 850
    :cond_4c
    const-string p1, "getAka"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 851
    const/4 p1, 0x0

    if-eqz p0, :cond_7b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7b

    .line 852
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    move v2, p1

    :goto_63
    if-ge v2, v0, :cond_7b

    aget-object v3, p0, v2

    .line 853
    invoke-static {v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 854
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_78

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_78

    .line 855
    return v1

    .line 852
    :cond_78
    add-int/lit8 v2, v2, 0x1

    goto :goto_63

    .line 859
    :cond_7b
    return p1
.end method

.method private static isExclusiveIndiaDrama(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    .line 648
    const/4 v0, 0x0

    if-eqz p0, :cond_ce

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_ce

    .line 651
    :cond_f
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 652
    nop

    .line 653
    array-length v1, p0

    move v2, v0

    move v3, v2

    :goto_1f
    const/4 v4, 0x1

    if-ge v2, v1, :cond_45

    aget-object v5, p0, v2

    .line 654
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 655
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2f

    goto :goto_42

    .line 656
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

    .line 659
    :cond_40
    return v0

    .line 657
    :cond_41
    :goto_41
    move v3, v4

    .line 653
    :goto_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 662
    :cond_45
    if-nez v3, :cond_48

    .line 663
    return v0

    .line 666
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

    .line 667
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_cd

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_78

    goto :goto_cd

    .line 670
    :cond_78
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 671
    nop

    .line 672
    array-length p1, p0

    move p2, v0

    move v1, p2

    :goto_88
    if-ge p2, p1, :cond_cc

    aget-object v2, p0, p2

    .line 673
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 674
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_97

    goto :goto_c9

    .line 675
    :cond_97
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sSafeSecondaryGenres:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    .line 676
    return v0

    .line 678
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

    .line 679
    const-string v3, "romantic"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    const-string v3, "melodrama"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c9

    .line 680
    :cond_c8
    move v1, v4

    .line 672
    :cond_c9
    :goto_c9
    add-int/lit8 p2, p2, 0x1

    goto :goto_88

    .line 683
    :cond_cc
    return v1

    .line 668
    :cond_cd
    :goto_cd
    return v0

    .line 649
    :cond_ce
    :goto_ce
    return v0
.end method

.method public static isIndiaDramaSoftcoreText(Ljava/lang/Object;)Z
    .registers 6

    invoke-static {}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwFilterEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_india_on

    return v0

    :cond_nsfw_india_on
    .line 562
    const-string v0, "getCountryName"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 563
    const-string v1, "getGenre"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 564
    const-string v2, "getCategory"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 565
    const-string v3, "india"

    invoke-static {v0, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsTokenWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_c9

    .line 566
    const-string v0, "drama"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsGenreWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 567
    const-string v4, "romance"

    invoke-static {v1, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsGenreWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 568
    invoke-static {v2, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsGenreWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 569
    invoke-static {v2, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsGenreWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_39

    goto/16 :goto_c9

    .line 573
    :cond_39
    const-string v0, "getTitle"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c8

    .line 574
    const-string v0, "getPostTitle"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c8

    .line 575
    const-string v0, "getDescription"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c8

    .line 576
    const-string v0, "getAka"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c8

    .line 577
    const-string v0, "getTag"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_77

    goto :goto_c8

    .line 581
    :cond_77
    const-string v0, "getTags"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 582
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_9e

    .line 583
    check-cast v0, Ljava/util/List;

    .line 584
    move v2, v3

    :goto_84
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_9e

    .line 585
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 586
    if-eqz v4, :cond_9b

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_9b

    .line 587
    return v1

    .line 584
    :cond_9b
    add-int/lit8 v2, v2, 0x1

    goto :goto_84

    .line 592
    :cond_9e
    const-string v0, "getStaffList"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 593
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_c7

    .line 594
    check-cast p0, Ljava/util/List;

    .line 595
    move v0, v3

    :goto_ab
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_c7

    .line 596
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 597
    if-eqz v2, :cond_c4

    const-string v4, "getName"

    invoke-static {v2, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_c4

    .line 598
    return v1

    .line 595
    :cond_c4
    add-int/lit8 v0, v0, 0x1

    goto :goto_ab

    .line 602
    :cond_c7
    return v3

    .line 578
    :cond_c8
    :goto_c8
    return v1

    .line 570
    :cond_c9
    :goto_c9
    return v3
.end method

.method public static isNsfwText(Ljava/lang/String;)Z
    .registers 8

    invoke-static {}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwFilterEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_text_on

    return v0

    :cond_nsfw_text_on
    .line 726
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 727
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 728
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    return v0

    .line 730
    :cond_f
    const/4 v1, 0x0

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->ensureLoadedFromObject(Ljava/lang/Object;)V

    .line 732
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 733
    return v0

    .line 735
    :cond_22
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 736
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 737
    return v0

    .line 739
    :cond_35
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 740
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_40

    return v0

    .line 741
    :cond_40
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 742
    return v0

    .line 744
    :cond_49
    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->applyLeetAndCollapse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 746
    move v3, v0

    :goto_4e
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_88

    .line 747
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/regex/Pattern;

    .line 748
    invoke-virtual {v4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_87

    .line 749
    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_87

    .line 750
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_84

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_84

    goto :goto_87

    .line 746
    :cond_84
    add-int/lit8 v3, v3, 0x1

    goto :goto_4e

    .line 751
    :cond_87
    :goto_87
    return v5

    .line 755
    :cond_88
    move p0, v0

    :goto_89
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p0, v3, :cond_b0

    .line 756
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v3, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 757
    invoke-static {v1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_af

    .line 758
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_ac

    invoke-static {v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ac

    goto :goto_af

    .line 755
    :cond_ac
    add-int/lit8 p0, p0, 0x1

    goto :goto_89

    .line 759
    :cond_af
    :goto_af
    return v5

    .line 763
    :cond_b0
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-static {v1, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_b9

    .line 764
    return v5

    .line 766
    :cond_b9
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c8

    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-static {v2, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_c8

    move v0, v5

    :cond_c8
    return v0
.end method

.method public static isSameOrSimilarSubject(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 5

    .line 816
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 817
    :cond_4
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 818
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 819
    invoke-static {v0, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V

    .line 820
    invoke-static {p1, v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 821
    invoke-static {p0, v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isExcludedByIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public static isWeirdFeedSuggestion(Ljava/lang/Object;)Z
    .registers 8

    invoke-static {}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwFilterEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_weird_on

    return v0

    :cond_nsfw_weird_on
    .line 543
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 544
    return v0

    .line 546
    :cond_4
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->isIndiaDramaSoftcoreText(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    .line 547
    return v2

    .line 549
    :cond_c
    const-string v1, "getCountryName"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 550
    const-string v3, "getGenre"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 551
    const-string v4, "getCategory"

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 552
    invoke-static {v1, v3, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isExclusiveIndiaDrama(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 553
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->parseImdbRate(Ljava/lang/Object;)D

    move-result-wide v3

    .line 554
    const-wide/high16 v5, 0x401a000000000000L    # 6.5

    cmpg-double p0, v3, v5

    if-gez p0, :cond_2f

    .line 555
    return v2

    .line 558
    :cond_2f
    return v0
.end method

.method private static isWordChar(C)Z
    .registers 2

    .line 940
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
    .registers 8

    const-class v0, Lapp/patches/ui/PlayerFeedFilterHelper;

    monitor-enter v0

    .line 265
    if-eqz p0, :cond_e1

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_de

    if-eqz v1, :cond_d

    goto/16 :goto_e1

    .line 269
    :cond_d
    :try_start_d
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 270
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLock:Ljava/lang/Object;

    monitor-enter p0
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_db

    .line 271
    :try_start_15
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 272
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 273
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 274
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 275
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 276
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 277
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 278
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 279
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 280
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 282
    const-string v2, "allowlist_exact_titles"

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadTopLevelSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 283
    const-string v2, "allowlist_exceptions"

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadTopLevelSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 284
    const-string v2, "query_block_regex"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadTopLevelRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 286
    const-string v2, "module_a"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 287
    const/4 v4, 0x1

    if-eqz v2, :cond_92

    .line 288
    const-string v5, "genre_and_category_blocklist"

    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v2, v5, v6}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 289
    const-string v5, "tag_blocklist"

    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v2, v5, v6}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 290
    const-string v5, "rating_values_always_block"

    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-static {v2, v5, v6}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 291
    const-string v5, "strong_english"

    invoke-static {v2, v5, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 292
    const-string v5, "strong_hinglish"

    invoke-static {v2, v5, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 293
    const-string v5, "strong_hindi_devanagari"

    invoke-static {v2, v5, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 294
    const-string v5, "strong_other_indian_scripts_romanized"

    invoke-static {v2, v5, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 295
    const-string v5, "title_regex_patterns"

    invoke-static {v2, v5, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 298
    :cond_92
    const-string v2, "module_b"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 299
    if-eqz v2, :cond_b3

    .line 300
    const-string v5, "strong_words_english"

    invoke-static {v2, v5, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 301
    const-string v5, "hinglish_romanized"

    invoke-static {v2, v5, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 302
    const-string v5, "hindi_devanagari"

    invoke-static {v2, v5, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 303
    const-string v5, "leet_and_masked_regex"

    invoke-static {v2, v5, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 304
    const-string v5, "phrase_patterns_regex"

    invoke-static {v2, v5, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 307
    :cond_b3
    const-string v2, "module_c"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 308
    if-eqz v1, :cond_d4

    .line 309
    const-string v2, "strong_words"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 310
    const-string v2, "leaked_and_viral_phrases"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 311
    const-string v2, "hinglish_romanized"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 312
    const-string v2, "hindi_devanagari"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 313
    const-string v2, "phrase_patterns_regex"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 316
    :cond_d4
    sput-boolean v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z

    .line 317
    monitor-exit p0

    .line 319
    goto :goto_dc

    .line 317
    :catchall_d8
    move-exception v1

    monitor-exit p0
    :try_end_da
    .catchall {:try_start_15 .. :try_end_da} :catchall_d8

    :try_start_da
    throw v1
    :try_end_db
    .catchall {:try_start_da .. :try_end_db} :catchall_db

    .line 318
    :catchall_db
    move-exception p0

    .line 320
    :goto_dc
    monitor-exit v0

    return-void

    .line 264
    :catchall_de
    move-exception p0

    :try_start_df
    monitor-exit v0
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    throw p0

    .line 266
    :cond_e1
    :goto_e1
    monitor-exit v0

    return-void
.end method

.method private static loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V
    .registers 3

    .line 349
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->compilePatterns(Lorg/json/JSONArray;Z)V

    .line 350
    return-void
.end method

.method private static loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 334
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 335
    if-nez p0, :cond_7

    return-void

    .line 336
    :cond_7
    const/4 p1, 0x0

    :goto_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_2a

    .line 337
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 338
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_27

    .line 339
    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 336
    :cond_27
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 342
    :cond_2a
    return-void
.end method

.method private static loadTopLevelRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V
    .registers 3

    .line 345
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->compilePatterns(Lorg/json/JSONArray;Z)V

    .line 346
    return-void
.end method

.method private static loadTopLevelSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 323
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 324
    if-nez p0, :cond_7

    return-void

    .line 325
    :cond_7
    const/4 p1, 0x0

    :goto_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_2a

    .line 326
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 327
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_27

    .line 328
    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 325
    :cond_27
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 331
    :cond_2a
    return-void
.end method

.method private static loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Z)V
    .registers 5

    .line 369
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 370
    if-nez p0, :cond_7

    return-void

    .line 371
    :cond_7
    const/4 p1, 0x0

    :goto_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_4b

    .line 372
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 373
    invoke-static {v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 374
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_48

    .line 375
    :cond_1f
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 376
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    if-eqz p2, :cond_48

    .line 378
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48

    .line 380
    :cond_34
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sNeverBlockSingleWords:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_48

    .line 381
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 382
    if-eqz p2, :cond_48

    .line 383
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 371
    :cond_48
    :goto_48
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 387
    :cond_4b
    return-void
.end method

.method private static matchesIndiaSoftcore(Ljava/lang/String;Z)Z
    .registers 6

    .line 630
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 631
    :cond_4
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 632
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    return v0

    .line 633
    :cond_f
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_55

    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    goto :goto_55

    .line 636
    :cond_24
    move p0, v0

    :goto_25
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge p0, v2, :cond_40

    .line 637
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    invoke-interface {v2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 638
    return v3

    .line 636
    :cond_3d
    add-int/lit8 p0, p0, 0x1

    goto :goto_25

    .line 641
    :cond_40
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcoreWords:Ljava/util/Set;

    invoke-static {v1, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_49

    .line 642
    return v3

    .line 644
    :cond_49
    if-eqz p1, :cond_54

    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;

    invoke-static {v1, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_54

    move v0, v3

    :cond_54
    return v0

    .line 634
    :cond_55
    :goto_55
    return v0
.end method

.method private static matchesStrongAdultDescription(Ljava/lang/String;)Z
    .registers 7

    .line 770
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 771
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    .line 772
    :cond_c
    move v1, v2

    :goto_d
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_37

    .line 773
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/regex/Pattern;

    .line 774
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_36

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_33

    goto :goto_36

    .line 772
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 775
    :cond_36
    :goto_36
    return v4

    .line 778
    :cond_37
    nop

    :goto_38
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v2, p0, :cond_52

    .line 779
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {v0, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4f

    .line 780
    return v4

    .line 778
    :cond_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    .line 783
    :cond_52
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-static {v0, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public static normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 879
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 880
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 881
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    return-object v0

    .line 882
    :cond_16
    sget-object v1, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 883
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 884
    const/16 v0, 0x2019

    const/16 v1, 0x27

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2018

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 885
    const/16 v0, 0x2013

    const/16 v1, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2014

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 886
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->EDITION_NOISE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 887
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DUB_SUFFIX:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 888
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->NON_ALNUM_KEEP_DEV:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 889
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseImdbRate(Ljava/lang/Object;)D
    .registers 4

    .line 687
    const-string v0, "getImdbRate"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 688
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 689
    :cond_12
    const-string v0, "getImdbRatingValue"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 691
    :cond_18
    const-wide/16 v1, 0x0

    if-nez v0, :cond_1d

    return-wide v1

    .line 692
    :cond_1d
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 693
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    return-wide v1

    .line 695
    :cond_28
    :try_start_28
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_2c
    .catchall {:try_start_28 .. :try_end_2c} :catchall_2d

    return-wide v0

    .line 696
    :catchall_2d
    move-exception p0

    .line 697
    return-wide v1
.end method

.method public static resetAutoLoadMoreState(Ljava/lang/Object;)V
    .registers 3

    .line 461
    if-nez p0, :cond_3

    return-void

    .line 462
    :cond_3
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 463
    :try_start_6
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    monitor-exit v0

    .line 465
    return-void

    .line 464
    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public static shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/util/List;Ljava/util/List;II)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/util/List<",
            "*>;II)Z"
        }
    .end annotation

    .line 441
    const/4 v0, 0x0

    if-eqz p2, :cond_19

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_19

    .line 442
    if-eqz p0, :cond_18

    .line 443
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 444
    :try_start_e
    sget-object p2, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    monitor-exit p1

    goto :goto_18

    :catchall_15
    move-exception p0

    monitor-exit p1
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_15

    throw p0

    .line 447
    :cond_18
    :goto_18
    return v0

    .line 449
    :cond_19
    if-eqz p0, :cond_4d

    if-eqz p1, :cond_4d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4d

    if-lt p3, p4, :cond_26

    goto :goto_4d

    .line 452
    :cond_26
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 453
    :try_start_29
    sget-object p2, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    .line 454
    if-nez p2, :cond_35

    move p2, v0

    goto :goto_39

    :cond_35
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_39
    const/4 p3, 0x1

    add-int/2addr p2, p3

    .line 455
    sget-object p4, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p4, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    const/4 p0, 0x3

    if-gt p2, p0, :cond_48

    move v0, p3

    :cond_48
    monitor-exit p1

    return v0

    .line 457
    :catchall_4a
    move-exception p0

    monitor-exit p1
    :try_end_4c
    .catchall {:try_start_29 .. :try_end_4c} :catchall_4a

    throw p0

    .line 450
    :cond_4d
    :goto_4d
    return v0
.end method
