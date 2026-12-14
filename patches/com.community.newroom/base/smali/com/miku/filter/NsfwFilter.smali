.class public final Lcom/miku/filter/NsfwFilter;
.super Ljava/lang/Object;
.source "NsfwFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/filter/NsfwFilter$WordRule;,
        Lcom/miku/filter/NsfwFilter$RegexRule;,
        Lcom/miku/filter/NsfwFilter$PhraseRule;
    }
.end annotation


# static fields
.field private static final ASSET_NAME:Ljava/lang/String; = "filter_data.b64.txt"

.field private static final COMBINING_MARKS:Ljava/util/regex/Pattern;

.field private static final DELIM_SPLIT:Ljava/util/regex/Pattern;

.field private static final ENABLE_OPTIONAL_RATINGS:Z = false

.field private static final MULTI_SPACE:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "MikuNsfw"

.field private static final sAllowlistExact:Ljava/util/Set;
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
            "Lcom/miku/filter/NsfwFilter$PhraseRule;",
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

.field private static final sRatingOptionalBlock:Ljava/util/Set;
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
            "Lcom/miku/filter/NsfwFilter$RegexRule;",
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

.field private static final sWordRules:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/miku/filter/NsfwFilter$WordRule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 76

    .line 29
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    .line 31
    const/4 v0, 0x0

    sput-boolean v0, Lcom/miku/filter/NsfwFilter;->sLoaded:Z

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sLock:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "leak"

    const-string v2, "viral"

    const-string v3, "leaked"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sNeverBlockSingleWords:Ljava/util/Set;

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sGenreBlocklist:Ljava/util/Set;

    .line 36
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sTagBlocklist:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sRatingAlwaysBlock:Ljava/util/Set;

    .line 38
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sRatingOptionalBlock:Ljava/util/Set;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sPhraseRules:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sRegexRules:Ljava/util/List;

    .line 44
    const-string v0, "\\p{M}+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/NsfwFilter;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    .line 45
    const-string v0, "[,/|;\u2022\\n]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/NsfwFilter;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    .line 46
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/NsfwFilter;->MULTI_SPACE:Ljava/util/regex/Pattern;

    .line 48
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

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcoreWords:Ljava/util/Set;

    .line 62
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

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;

    .line 66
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

    sput-object v0, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    return-void
.end method

.method private static addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V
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

    .line 333
    if-nez p0, :cond_3

    return-void

    .line 334
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 335
    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 336
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_23

    .line 337
    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 340
    :cond_26
    return-void
.end method

.method private static applyLeetAndCollapse(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 698
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 699
    const/4 v1, 0x0

    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 700
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 701
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Character;

    .line 702
    if-eqz v3, :cond_26

    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v2

    :cond_26
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 699
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 704
    :cond_2c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static basicNormalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 691
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 692
    :cond_5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->stripDiacritics(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 693
    const/16 v0, 0x27

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 694
    sget-object v0, Lcom/miku/filter/NsfwFilter;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static checkExtraSubjectFields(Ljava/lang/Object;Ljava/lang/Class;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 575
    const-string v0, "getPostTitle"

    const-string v1, "getAka"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 576
    const/4 v2, 0x0

    move v3, v2

    :goto_a
    const/4 v4, 0x2

    if-ge v3, v4, :cond_4a

    aget-object v4, v0, v3

    .line 578
    :try_start_f
    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 579
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 580
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_45

    .line 581
    check-cast v5, Ljava/lang/String;

    .line 582
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_3e

    .line 583
    sget-object v4, Lcom/miku/filter/NsfwFilter;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v7, v2

    :goto_30
    if-ge v7, v5, :cond_45

    aget-object v8, v4, v7

    .line 584
    invoke-static {v8}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3b

    .line 585
    return v6

    .line 583
    :cond_3b
    add-int/lit8 v7, v7, 0x1

    goto :goto_30

    .line 588
    :cond_3e
    invoke-static {v5}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v4
    :try_end_42
    .catchall {:try_start_f .. :try_end_42} :catchall_46

    if-eqz v4, :cond_45

    .line 589
    return v6

    .line 593
    :cond_45
    goto :goto_47

    .line 592
    :catchall_46
    move-exception v4

    .line 576
    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 595
    :cond_4a
    return v2
.end method

.method private static checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 708
    const/4 v0, 0x0

    move v1, v0

    .line 709
    :goto_2
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3d

    .line 710
    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/miku/filter/NsfwFilter;->isWordChar(C)Z

    move-result v3

    if-nez v3, :cond_19

    goto :goto_1b

    :cond_19
    move v3, v0

    goto :goto_1c

    :cond_1b
    :goto_1b
    move v3, v2

    .line 711
    :goto_1c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    .line 712
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_34

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/miku/filter/NsfwFilter;->isWordChar(C)Z

    move-result v4

    if-nez v4, :cond_32

    goto :goto_34

    :cond_32
    move v4, v0

    goto :goto_35

    :cond_34
    :goto_34
    move v4, v2

    .line 713
    :goto_35
    if-eqz v3, :cond_3a

    if-eqz v4, :cond_3a

    .line 714
    return v2

    .line 716
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    .line 717
    goto :goto_2

    .line 718
    :cond_3d
    return v0
.end method

.method private static containsWordFromMap(Ljava/lang/String;Ljava/util/Map;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/miku/filter/NsfwFilter$WordRule;",
            ">;)Z"
        }
    .end annotation

    .line 655
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_52

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_52

    .line 656
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 657
    move v2, v1

    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_40

    .line 658
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 659
    invoke-static {v3}, Lcom/miku/filter/NsfwFilter;->isWordChar(C)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 660
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 661
    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3d

    .line 662
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    return v4

    .line 663
    :cond_3a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 657
    :cond_3d
    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 666
    :cond_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_51

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_51

    move v1, v4

    :cond_51
    return v1

    .line 655
    :cond_52
    :goto_52
    return v1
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

    .line 670
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_52

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_52

    .line 671
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 672
    move v2, v1

    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_40

    .line 673
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 674
    invoke-static {v3}, Lcom/miku/filter/NsfwFilter;->isWordChar(C)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 675
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 676
    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3d

    .line 677
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    return v4

    .line 678
    :cond_3a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 672
    :cond_3d
    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 681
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

    .line 670
    :cond_52
    :goto_52
    return v1
.end method

.method private static containsWordPart(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 565
    const/4 v0, 0x0

    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2c

    .line 566
    :cond_a
    sget-object v1, Lcom/miku/filter/NsfwFilter;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_18
    if-ge v2, v1, :cond_2b

    aget-object v3, p0, v2

    .line 567
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 568
    const/4 p0, 0x1

    return p0

    .line 566
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 571
    :cond_2b
    return v0

    .line 565
    :cond_2c
    :goto_2c
    return v0
.end method

.method private static decodeBase64(Ljava/lang/String;)[B
    .registers 9

    .line 186
    const-class v0, Ljava/lang/String;

    const-string v1, "decode"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_7
    const-string v5, "android.util.Base64"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 187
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

    .line 188
    :catchall_29
    move-exception v5

    .line 190
    :try_start_2a
    const-string v5, "java.util.Base64"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 191
    const-string v6, "getDecoder"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 192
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

    .line 193
    :catchall_55
    move-exception p0

    .line 194
    new-array p0, v4, [B

    return-object p0
.end method

.method private static ensureLoaded()V
    .registers 2

    .line 139
    sget-boolean v0, Lcom/miku/filter/NsfwFilter;->sLoaded:Z

    if-eqz v0, :cond_5

    return-void

    .line 140
    :cond_5
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 141
    :try_start_8
    sget-boolean v1, Lcom/miku/filter/NsfwFilter;->sLoaded:Z

    if-eqz v1, :cond_e

    monitor-exit v0

    return-void

    .line 142
    :cond_e
    invoke-static {}, Lcom/miku/filter/NsfwFilter;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 143
    if-eqz v1, :cond_18

    .line 144
    invoke-static {v1}, Lcom/miku/filter/NsfwFilter;->loadFromAssets(Landroid/content/Context;)V

    goto :goto_1b

    .line 146
    :cond_18
    invoke-static {}, Lcom/miku/filter/NsfwFilter;->installFallbackRules()V

    .line 148
    :goto_1b
    const/4 v1, 0x1

    sput-boolean v1, Lcom/miku/filter/NsfwFilter;->sLoaded:Z

    .line 149
    monitor-exit v0

    .line 150
    return-void

    .line 149
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_20

    throw v1
.end method

.method public static filterHomeHotKeywords(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 368
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->filterList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static filterHotSearchKeywords(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 364
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->filterList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static isFilterToggleEnabled()Z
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

.method public static filterList(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    invoke-static {}, Lcom/miku/filter/NsfwFilter;->isFilterToggleEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_list_on

    return-object p0

    :cond_nsfw_list_on
    .line 343
    if-eqz p0, :cond_2b

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2b

    .line 346
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 347
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 348
    invoke-static {v1}, Lcom/miku/filter/NsfwFilter;->isNsfw(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 349
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 351
    :cond_29
    goto :goto_16

    .line 352
    :cond_2a
    return-object v0

    .line 344
    :cond_2b
    :goto_2b
    return-object p0
.end method

.method public static filterSearchSuggestItems(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 360
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->filterList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static filterSuggestEntities(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 356
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->filterList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getContext()Landroid/content/Context;
    .registers 5

    .line 120
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    const-string v2, "com.blankj.utilcode.util.Utils"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 121
    const-string v3, "a"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 122
    instance-of v3, v2, Landroid/content/Context;

    if-eqz v3, :cond_1d

    .line 123
    check-cast v2, Landroid/content/Context;
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_1e

    return-object v2

    .line 126
    :cond_1d
    goto :goto_1f

    .line 125
    :catchall_1e
    move-exception v2

    .line 128
    :goto_1f
    :try_start_1f
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 129
    const-string v3, "currentApplication"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 130
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_3a

    .line 131
    check-cast v1, Landroid/content/Context;
    :try_end_39
    .catchall {:try_start_1f .. :try_end_39} :catchall_3b

    return-object v1

    .line 134
    :cond_3a
    goto :goto_3c

    .line 133
    :catchall_3b
    move-exception v1

    .line 135
    :goto_3c
    return-object v0
.end method

.method private static installFallbackRules()V
    .registers 34

    .line 200
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x30

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x6f

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x31

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x69

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x33

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x65

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x34

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x61

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x35

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v3, 0x73

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x40

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x24

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    const-string v32, "chudai"

    const-string v33, "randi"

    const-string v4, "porn"

    const-string v5, "porno"

    const-string v6, "pornography"

    const-string v7, "xxx"

    const-string v8, "nsfw"

    const-string v9, "hentai"

    const-string v10, "ecchi"

    const-string v11, "erotic"

    const-string v12, "erotica"

    const-string v13, "softcore"

    const-string v14, "hardcore"

    const-string v15, "nude"

    const-string v16, "nudity"

    const-string v17, "naked"

    const-string v18, "tharki"

    const-string v19, "ullu"

    const-string v20, "kooku"

    const-string v21, "voovi"

    const-string v22, "atrangii"

    const-string v23, "primeplay"

    const-string v24, "altbalaji"

    const-string v25, "altt"

    const-string v26, "moodx"

    const-string v27, "fliz"

    const-string v28, "neonx"

    const-string v29, "hotmasti"

    const-string v30, "hotshots"

    const-string v31, "primeshots"

    filled-new-array/range {v4 .. v33}, [Ljava/lang/String;

    move-result-object v0

    .line 214
    const/4 v1, 0x0

    :goto_ac
    const/16 v2, 0x1e

    if-ge v1, v2, :cond_c3

    aget-object v2, v0, v1

    .line 215
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    new-instance v4, Lcom/miku/filter/NsfwFilter$WordRule;

    const-string v5, "fallback"

    const-string v6, "words"

    invoke-direct {v4, v5, v6, v2}, Lcom/miku/filter/NsfwFilter$WordRule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    add-int/lit8 v1, v1, 0x1

    goto :goto_ac

    .line 217
    :cond_c3
    const-string v23, "uncensored"

    const-string v24, "unrated"

    const-string v2, "adult"

    const-string v3, "18+"

    const-string v4, "21+"

    const-string v5, "r18"

    const-string v6, "r-18"

    const-string v7, "erotic"

    const-string v8, "erotica"

    const-string v9, "erotic drama"

    const-string v10, "erotic thriller"

    const-string v11, "erotic romance"

    const-string v12, "erotic comedy"

    const-string v13, "hentai"

    const-string v14, "ecchi"

    const-string v15, "smut"

    const-string v16, "xxx"

    const-string v17, "nsfw"

    const-string v18, "softcore"

    const-string v19, "hardcore"

    const-string v20, "hot"

    const-string v21, "bold"

    const-string v22, "uncut"

    filled-new-array/range {v2 .. v24}, [Ljava/lang/String;

    move-result-object v0

    .line 222
    sget-object v1, Lcom/miku/filter/NsfwFilter;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 223
    sget-object v1, Lcom/miku/filter/NsfwFilter;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 224
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sRatingAlwaysBlock:Ljava/util/Set;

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

    .line 225
    return-void
.end method

.method private static invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 727
    const/4 v0, 0x0

    :try_start_1
    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    return-object p0

    .line 728
    :catchall_e
    move-exception p0

    .line 729
    const/4 p0, 0x0

    return-object p0
.end method

.method private static invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 734
    invoke-static {p0, p1, p2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 735
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b

    check-cast p0, Ljava/lang/String;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private static isIndiaDramaSoftcore(Ljava/lang/Object;Ljava/lang/Class;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 516
    const-string v0, "getCountryName"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 517
    const-string v1, "getGenre"

    invoke-static {p0, p1, v1}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 518
    const-string v2, "getCategory"

    invoke-static {p0, p1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 519
    const/4 v3, 0x0

    if-eqz v0, :cond_c0

    const-string v4, "india"

    invoke-static {v0, v4}, Lcom/miku/filter/NsfwFilter;->containsWordPart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto/16 :goto_c0

    .line 522
    :cond_1f
    const-string v0, "romance"

    const-string v4, "drama"

    const/4 v5, 0x1

    if-eqz v1, :cond_40

    invoke-static {v1, v4}, Lcom/miku/filter/NsfwFilter;->containsWordPart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4e

    invoke-static {v1, v0}, Lcom/miku/filter/NsfwFilter;->containsWordPart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4e

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "modern drama"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4e

    :cond_40
    if-eqz v2, :cond_50

    .line 523
    invoke-static {v2, v4}, Lcom/miku/filter/NsfwFilter;->containsWordPart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4e

    invoke-static {v2, v0}, Lcom/miku/filter/NsfwFilter;->containsWordPart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    :cond_4e
    move v0, v5

    goto :goto_51

    :cond_50
    move v0, v3

    .line 524
    :goto_51
    if-nez v0, :cond_54

    .line 525
    return v3

    .line 528
    :cond_54
    const-string v0, "getTitle"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/miku/filter/NsfwFilter;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_bf

    .line 529
    const-string v0, "getPostTitle"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/miku/filter/NsfwFilter;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_bf

    .line 530
    const-string v0, "getDescription"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/miku/filter/NsfwFilter;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_bf

    .line 531
    const-string v0, "getAka"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/miku/filter/NsfwFilter;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_bf

    .line 532
    const-string v0, "getTag"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/miku/filter/NsfwFilter;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_91

    goto :goto_bf

    .line 535
    :cond_91
    const-string v0, "getStaffList"

    invoke-static {p0, p1, v0}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 536
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_be

    .line 537
    check-cast p0, Ljava/util/List;

    .line 538
    move p1, v3

    :goto_9e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_be

    .line 539
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 540
    if-eqz v0, :cond_bb

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getName"

    invoke-static {v0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/miku/filter/NsfwFilter;->matchesIndiaSoftcore(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 541
    return v5

    .line 538
    :cond_bb
    add-int/lit8 p1, p1, 0x1

    goto :goto_9e

    .line 545
    :cond_be
    return v3

    .line 533
    :cond_bf
    :goto_bf
    return v5

    .line 520
    :cond_c0
    :goto_c0
    return v3
.end method

.method public static isNsfw(Ljava/lang/Object;)Z
    .registers 9

    invoke-static {}, Lcom/miku/filter/NsfwFilter;->isFilterToggleEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_obj_on

    return v0

    :cond_nsfw_obj_on
    .line 372
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 373
    return v0

    .line 375
    :cond_4
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_f

    .line 376
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 378
    :cond_f
    invoke-static {}, Lcom/miku/filter/NsfwFilter;->ensureLoaded()V

    .line 379
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 382
    const-string v2, "getSubject"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 383
    const/4 v3, 0x1

    if-eqz v2, :cond_26

    invoke-static {v2}, Lcom/miku/filter/NsfwFilter;->isNsfw(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 384
    return v3

    .line 386
    :cond_26
    const-string v2, "getStaff"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 387
    if-eqz v2, :cond_35

    invoke-static {v2}, Lcom/miku/filter/NsfwFilter;->isNsfw(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 388
    return v3

    .line 390
    :cond_35
    const-string v2, "getVerticalRank"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 391
    if-eqz v2, :cond_44

    invoke-static {v2}, Lcom/miku/filter/NsfwFilter;->isNsfw(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 392
    return v3

    .line 394
    :cond_44
    const-string v2, "getVideo"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 395
    if-eqz v2, :cond_53

    invoke-static {v2}, Lcom/miku/filter/NsfwFilter;->isNsfw(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 396
    return v3

    .line 400
    :cond_53
    const-string v2, "isAdult"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 401
    instance-of v4, v2, Ljava/lang/Boolean;

    if-eqz v4, :cond_66

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_66

    .line 402
    return v3

    .line 404
    :cond_66
    const-string v2, "getIsAdult"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 405
    instance-of v4, v2, Ljava/lang/Boolean;

    if-eqz v4, :cond_79

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_79

    .line 406
    return v3

    .line 408
    :cond_79
    const-string v2, "getRestrictKid"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 409
    instance-of v4, v2, Ljava/lang/Number;

    const-string v5, "MikuNsfw"

    if-eqz v4, :cond_a9

    move-object v4, v2

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-lez v4, :cond_a9

    .line 410
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Blocked: module=module_a, section=restrict_kid, rule=restrictKid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    return v3

    .line 415
    :cond_a9
    const-string v2, "getContentRating"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 416
    if-eqz v2, :cond_da

    .line 417
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 418
    sget-object v4, Lcom/miku/filter/NsfwFilter;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_da

    .line 419
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Blocked: module=module_a, section=rating_values_always_block, rule="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    return v3

    .line 423
    :cond_da
    const-string v2, "getRestrictLevel"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 424
    if-eqz v2, :cond_fb

    .line 425
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 426
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_fb

    sget-object v4, Lcom/miku/filter/NsfwFilter;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_fb

    .line 427
    return v3

    .line 432
    :cond_fb
    const-string v2, "getGenre"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 433
    const-string v4, "Blocked: module=module_a, section=genre_and_category_blocklist, rule="

    if-eqz v2, :cond_12c

    .line 434
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 435
    sget-object v6, Lcom/miku/filter/NsfwFilter;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v2, v6}, Lcom/miku/filter/NsfwFilter;->matchesDelimitedSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v6

    if-eqz v6, :cond_12c

    .line 436
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    return v3

    .line 440
    :cond_12c
    const-string v2, "getCategory"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 441
    if-eqz v2, :cond_15b

    .line 442
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 443
    sget-object v6, Lcom/miku/filter/NsfwFilter;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v2, v6}, Lcom/miku/filter/NsfwFilter;->matchesDelimitedSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v6

    if-eqz v6, :cond_15b

    .line 444
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    return v3

    .line 448
    :cond_15b
    const-string v2, "getTag"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 449
    if-eqz v2, :cond_18c

    .line 450
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 451
    sget-object v4, Lcom/miku/filter/NsfwFilter;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v2, v4}, Lcom/miku/filter/NsfwFilter;->matchesDelimitedSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v4

    if-eqz v4, :cond_18c

    .line 452
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Blocked: module=module_a, section=tag_blocklist, rule="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    return v3

    .line 456
    :cond_18c
    const-string v2, "getTags"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 457
    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_1b5

    .line 458
    check-cast v2, Ljava/util/List;

    .line 459
    move v4, v0

    :goto_199
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1b5

    .line 460
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 461
    if-eqz v5, :cond_1b2

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/miku/filter/NsfwFilter;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v5, v6}, Lcom/miku/filter/NsfwFilter;->matchesDelimitedSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v5

    if-eqz v5, :cond_1b2

    .line 462
    return v3

    .line 459
    :cond_1b2
    add-int/lit8 v4, v4, 0x1

    goto :goto_199

    .line 468
    :cond_1b5
    const-string v2, "getKeyword"

    const-string v4, "getQuery"

    const-string v5, "getWord"

    const-string v6, "getTitle"

    const-string v7, "getName"

    filled-new-array {v5, v6, v7, v2, v4}, [Ljava/lang/String;

    move-result-object v2

    .line 469
    move v4, v0

    :goto_1c4
    const/4 v5, 0x5

    if-ge v4, v5, :cond_1d9

    aget-object v5, v2, v4

    .line 470
    invoke-static {p0, v1, v5}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 471
    if-eqz v5, :cond_1d6

    invoke-static {v5}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1d6

    .line 472
    return v3

    .line 469
    :cond_1d6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c4

    .line 476
    :cond_1d9
    invoke-static {p0, v1}, Lcom/miku/filter/NsfwFilter;->checkExtraSubjectFields(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_1e0

    .line 477
    return v3

    .line 480
    :cond_1e0
    const-string v2, "getTopicType"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 481
    if-eqz v2, :cond_1ef

    invoke-static {v2}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1ef

    .line 482
    return v3

    .line 485
    :cond_1ef
    const-string v2, "getDescription"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 486
    if-eqz v2, :cond_208

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_208

    invoke-static {v2}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_208

    .line 487
    return v3

    .line 490
    :cond_208
    const-string v2, "getStaffList"

    invoke-static {p0, v1, v2}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 491
    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_235

    .line 492
    check-cast v2, Ljava/util/List;

    .line 493
    nop

    :goto_215
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_235

    .line 494
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 495
    if-eqz v4, :cond_232

    .line 496
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-static {v4, v5, v7}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 497
    if-eqz v4, :cond_232

    invoke-static {v4}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_232

    .line 498
    return v3

    .line 493
    :cond_232
    add-int/lit8 v0, v0, 0x1

    goto :goto_215

    .line 504
    :cond_235
    const-string v0, "getTrailer"

    invoke-static {p0, v1, v0}, Lcom/miku/filter/NsfwFilter;->invokeNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 505
    if-eqz v0, :cond_250

    .line 506
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getMusicName"

    invoke-static {v0, v2, v4}, Lcom/miku/filter/NsfwFilter;->invokeStringNoArg(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    if-eqz v0, :cond_250

    invoke-static {v0}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_250

    .line 508
    return v3

    .line 512
    :cond_250
    invoke-static {p0, v1}, Lcom/miku/filter/NsfwFilter;->isIndiaDramaSoftcore(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method public static isNsfwText(Ljava/lang/String;)Z
    .registers 8

    invoke-static {}, Lcom/miku/filter/NsfwFilter;->isFilterToggleEnabled()Z

    move-result v0

    if-nez v0, :cond_nsfw_text_on

    return v0

    :cond_nsfw_text_on
    .line 615
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 616
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 617
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    return v0

    .line 618
    :cond_f
    invoke-static {}, Lcom/miku/filter/NsfwFilter;->ensureLoaded()V

    .line 620
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 621
    sget-object v2, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 622
    return v0

    .line 624
    :cond_21
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 625
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2c

    return v0

    .line 626
    :cond_2c
    sget-object v2, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 627
    return v0

    .line 629
    :cond_35
    invoke-static {v1}, Lcom/miku/filter/NsfwFilter;->applyLeetAndCollapse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 631
    move v3, v0

    :goto_3a
    sget-object v4, Lcom/miku/filter/NsfwFilter;->sRegexRules:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_7a

    .line 632
    sget-object v4, Lcom/miku/filter/NsfwFilter;->sRegexRules:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/miku/filter/NsfwFilter$RegexRule;

    .line 633
    iget-object v6, v4, Lcom/miku/filter/NsfwFilter$RegexRule;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v6, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_79

    iget-object v6, v4, Lcom/miku/filter/NsfwFilter$RegexRule;->pattern:Ljava/util/regex/Pattern;

    .line 634
    invoke-virtual {v6, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_79

    .line 635
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_76

    iget-object v4, v4, Lcom/miku/filter/NsfwFilter$RegexRule;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_76

    goto :goto_79

    .line 631
    :cond_76
    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    .line 636
    :cond_79
    :goto_79
    return v5

    .line 640
    :cond_7a
    move p0, v0

    :goto_7b
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sPhraseRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p0, v3, :cond_a6

    .line 641
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sPhraseRules:Ljava/util/List;

    invoke-interface {v3, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/miku/filter/NsfwFilter$PhraseRule;

    .line 642
    iget-object v4, v3, Lcom/miku/filter/NsfwFilter$PhraseRule;->normalizedPhrase:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/miku/filter/NsfwFilter;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a5

    .line 643
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a2

    iget-object v3, v3, Lcom/miku/filter/NsfwFilter$PhraseRule;->normalizedPhrase:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/miku/filter/NsfwFilter;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a2

    goto :goto_a5

    .line 640
    :cond_a2
    add-int/lit8 p0, p0, 0x1

    goto :goto_7b

    .line 644
    :cond_a5
    :goto_a5
    return v5

    .line 648
    :cond_a6
    sget-object p0, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    invoke-static {v1, p0}, Lcom/miku/filter/NsfwFilter;->containsWordFromMap(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_af

    .line 649
    return v5

    .line 651
    :cond_af
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_be

    sget-object p0, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    invoke-static {v2, p0}, Lcom/miku/filter/NsfwFilter;->containsWordFromMap(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_be

    move v0, v5

    :cond_be
    return v0
.end method

.method private static isWordChar(C)Z
    .registers 2

    .line 722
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

.method private static loadFromAssets(Landroid/content/Context;)V
    .registers 7

    .line 162
    const-string v0, "UTF-8"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "filter_data.b64.txt"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 163
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 164
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 166
    :goto_19
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eq v3, v5, :cond_25

    .line 167
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_19

    .line 169
    :cond_25
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 170
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->decodeBase64(Ljava/lang/String;)[B

    move-result-object p0

    .line 171
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v3}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 172
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 173
    :goto_43
    invoke-virtual {v1, v2}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_4d

    .line 174
    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_43

    .line 176
    :cond_4d
    invoke-virtual {v1}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 177
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->parseJsonStringLocked(Ljava/lang/String;)V
    :try_end_57
    .catchall {:try_start_2 .. :try_end_57} :catchall_58

    .line 181
    goto :goto_78

    .line 178
    :catchall_58
    move-exception p0

    .line 179
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to load asset filter data, using fallback: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MikuNsfw"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-static {}, Lcom/miku/filter/NsfwFilter;->installFallbackRules()V

    .line 182
    :goto_78
    return-void
.end method

.method public static declared-synchronized loadFromJsonString(Ljava/lang/String;)V
    .registers 3

    const-class v0, Lcom/miku/filter/NsfwFilter;

    monitor-enter v0

    .line 153
    if-eqz p0, :cond_1e

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_1e

    .line 154
    :cond_c
    sget-object v1, Lcom/miku/filter/NsfwFilter;->sLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_1b

    .line 155
    :try_start_f
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->parseJsonStringLocked(Ljava/lang/String;)V

    .line 156
    const/4 p0, 0x1

    sput-boolean p0, Lcom/miku/filter/NsfwFilter;->sLoaded:Z

    .line 157
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_18

    .line 158
    monitor-exit v0

    return-void

    .line 157
    :catchall_18
    move-exception p0

    :try_start_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    :try_start_1a
    throw p0

    .line 152
    :catchall_1b
    move-exception p0

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1b

    throw p0

    .line 153
    :cond_1e
    :goto_1e
    monitor-exit v0

    return-void
.end method

.method private static matchesDelimitedSet(Ljava/lang/String;Ljava/util/Set;)Z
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

    .line 599
    const/4 v0, 0x0

    if-eqz p0, :cond_52

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_52

    .line 600
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 601
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    return v0

    .line 602
    :cond_1b
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_23

    return v2

    .line 603
    :cond_23
    sget-object v1, Lcom/miku/filter/NsfwFilter;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 604
    array-length v1, p0

    move v3, v0

    :goto_2b
    if-ge v3, v1, :cond_51

    aget-object v4, p0, v3

    .line 605
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 606
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_40

    goto :goto_4d

    .line 607
    :cond_40
    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_50

    invoke-static {v4}, Lcom/miku/filter/NsfwFilter;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4d

    goto :goto_50

    .line 604
    :cond_4d
    :goto_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 608
    :cond_50
    :goto_50
    return v2

    .line 611
    :cond_51
    return v0

    .line 599
    :cond_52
    :goto_52
    return v0
.end method

.method private static matchesIndiaSoftcore(Ljava/lang/String;Z)Z
    .registers 6

    .line 549
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 550
    :cond_4
    invoke-static {p0}, Lcom/miku/filter/NsfwFilter;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 551
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    return v0

    .line 552
    :cond_f
    sget-object v1, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    return v0

    .line 553
    :cond_18
    move v1, v0

    :goto_19
    sget-object v2, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_34

    .line 554
    sget-object v2, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcorePhrases:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/miku/filter/NsfwFilter;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 555
    return v3

    .line 553
    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 558
    :cond_34
    sget-object v1, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcoreWords:Ljava/util/Set;

    invoke-static {p0, v1}, Lcom/miku/filter/NsfwFilter;->containsWordFromSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 559
    return v3

    .line 561
    :cond_3d
    if-eqz p1, :cond_48

    sget-object p1, Lcom/miku/filter/NsfwFilter;->sIndiaDramaSoftcoreTitleOnlyWords:Ljava/util/Set;

    invoke-static {p0, p1}, Lcom/miku/filter/NsfwFilter;->containsWordFromSet(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_48

    move v0, v3

    :cond_48
    return v0
.end method

.method private static parseJsonStringLocked(Ljava/lang/String;)V
    .registers 20

    .line 229
    const-string v1, "rating_values_optional_block"

    const-string v2, "rating_values_always_block"

    const-string v3, "tag_blocklist"

    const-string v4, "genre_and_category_blocklist"

    const-string v5, "query_block_regex"

    const-string v6, "MikuNsfw"

    :try_start_c
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 230
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 231
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sGenreBlocklist:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 232
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sTagBlocklist:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 233
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 234
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sRatingOptionalBlock:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 235
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sPhraseRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 236
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 237
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sRegexRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 239
    new-instance v7, Lorg/json/JSONObject;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 240
    const-string v0, "normalize"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_46
    .catchall {:try_start_c .. :try_end_46} :catchall_2d2

    .line 241
    const-string v8, ""

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v0, :cond_8a

    .line 242
    :try_start_4c
    const-string v11, "leet_map"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 243
    if-eqz v0, :cond_8a

    .line 244
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v11

    .line 245
    :goto_58
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8a

    .line 246
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 247
    invoke-virtual {v0, v12, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 248
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-ne v14, v10, :cond_89

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-ne v14, v10, :cond_89

    .line 249
    sget-object v14, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    invoke-virtual {v12, v9}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-virtual {v13, v9}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v13

    invoke-interface {v14, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    :cond_89
    goto :goto_58

    .line 254
    :cond_8a
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_105

    .line 255
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x30

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    const/16 v12, 0x6f

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x31

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    const/16 v12, 0x69

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x33

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    const/16 v12, 0x65

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x34

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    const/16 v12, 0x61

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v13

    invoke-interface {v0, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x35

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    const/16 v13, 0x73

    invoke-static {v13}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v14

    invoke-interface {v0, v11, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x40

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sLeetMap:Ljava/util/Map;

    const/16 v11, 0x24

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    invoke-static {v13}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    :cond_105
    const-string v0, "allowlist_exact_titles"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sget-object v11, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    invoke-static {v0, v11}, Lcom/miku/filter/NsfwFilter;->addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 265
    const-string v0, "allowlist_exceptions"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sget-object v11, Lcom/miku/filter/NsfwFilter;->sAllowlistExact:Ljava/util/Set;

    invoke-static {v0, v11}, Lcom/miku/filter/NsfwFilter;->addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 267
    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 268
    if-eqz v11, :cond_148

    .line 269
    move v12, v9

    :goto_122
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v12, v0, :cond_148

    .line 270
    invoke-virtual {v11, v12, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 271
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v13
    :try_end_130
    .catchall {:try_start_4c .. :try_end_130} :catchall_2d2

    if-nez v13, :cond_144

    .line 273
    :try_start_132
    sget-object v13, Lcom/miku/filter/NsfwFilter;->sRegexRules:Ljava/util/List;

    new-instance v14, Lcom/miku/filter/NsfwFilter$RegexRule;

    const-string v15, "top"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v9

    invoke-direct {v14, v15, v5, v0, v9}, Lcom/miku/filter/NsfwFilter$RegexRule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/regex/Pattern;)V

    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_142
    .catchall {:try_start_132 .. :try_end_142} :catchall_143

    .line 275
    goto :goto_144

    .line 274
    :catchall_143
    move-exception v0

    .line 269
    :cond_144
    :goto_144
    add-int/lit8 v12, v12, 0x1

    const/4 v9, 0x0

    goto :goto_122

    .line 280
    :cond_148
    :try_start_148
    const-string v0, "module_a"

    const-string v5, "module_b"

    const-string v9, "module_c"

    filled-new-array {v0, v5, v9}, [Ljava/lang/String;

    move-result-object v5

    .line 281
    const/4 v9, 0x0

    :goto_153
    const/4 v0, 0x3

    if-ge v9, v0, :cond_2d1

    aget-object v11, v5, v9

    .line 282
    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 283
    if-nez v12, :cond_166

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    goto/16 :goto_2c6

    .line 284
    :cond_166
    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sget-object v13, Lcom/miku/filter/NsfwFilter;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v0, v13}, Lcom/miku/filter/NsfwFilter;->addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 285
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sget-object v13, Lcom/miku/filter/NsfwFilter;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v0, v13}, Lcom/miku/filter/NsfwFilter;->addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 286
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sget-object v13, Lcom/miku/filter/NsfwFilter;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-static {v0, v13}, Lcom/miku/filter/NsfwFilter;->addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 287
    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sget-object v13, Lcom/miku/filter/NsfwFilter;->sRatingOptionalBlock:Ljava/util/Set;

    invoke-static {v0, v13}, Lcom/miku/filter/NsfwFilter;->addJsonArrayLower(Lorg/json/JSONArray;Ljava/util/Set;)V

    .line 289
    invoke-virtual {v12}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v13

    .line 290
    :goto_18e
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c0

    .line 291
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    .line 292
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b7

    .line 293
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2ae

    .line 294
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a5

    .line 295
    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29c

    const-string v0, "field_names_to_check"

    .line 296
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bc

    .line 297
    goto :goto_18e

    .line 299
    :cond_1bc
    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 300
    if-nez v15, :cond_1c3

    goto :goto_18e

    .line 301
    :cond_1c3
    const-string v0, "_regex"

    invoke-virtual {v14, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d6

    const-string v0, "regex"

    invoke-virtual {v14, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d4

    goto :goto_1d6

    :cond_1d4
    const/4 v0, 0x0

    goto :goto_1d7

    :cond_1d6
    :goto_1d6
    move v0, v10

    .line 302
    :goto_1d7
    if-eqz v0, :cond_247

    .line 303
    const/4 v10, 0x0

    :goto_1da
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v10, v0, :cond_240

    .line 304
    move-object/from16 v16, v1

    invoke-virtual {v15, v10, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 305
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_1ea
    .catchall {:try_start_148 .. :try_end_1ea} :catchall_2d2

    if-eqz v0, :cond_1f1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    goto :goto_237

    .line 307
    :cond_1f1
    :try_start_1f1
    sget-object v0, Lcom/miku/filter/NsfwFilter;->sRegexRules:Ljava/util/List;
    :try_end_1f3
    .catchall {:try_start_1f1 .. :try_end_1f3} :catchall_208

    move-object/from16 v17, v2

    :try_start_1f5
    new-instance v2, Lcom/miku/filter/NsfwFilter$RegexRule;
    :try_end_1f7
    .catchall {:try_start_1f5 .. :try_end_1f7} :catchall_206

    move-object/from16 v18, v3

    :try_start_1f9
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-direct {v2, v11, v14, v1, v3}, Lcom/miku/filter/NsfwFilter$RegexRule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/regex/Pattern;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_203
    .catchall {:try_start_1f9 .. :try_end_203} :catchall_204

    .line 310
    goto :goto_237

    .line 308
    :catchall_204
    move-exception v0

    goto :goto_20d

    :catchall_206
    move-exception v0

    goto :goto_20b

    :catchall_208
    move-exception v0

    move-object/from16 v17, v2

    :goto_20b
    move-object/from16 v18, v3

    .line 309
    :goto_20d
    :try_start_20d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid regex in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    :goto_237
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    goto :goto_1da

    :cond_240
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    goto :goto_293

    .line 313
    :cond_247
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    const/4 v0, 0x0

    :goto_24e
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_293

    .line 314
    invoke-virtual {v15, v0, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 315
    invoke-static {v1}, Lcom/miku/filter/NsfwFilter;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 316
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_263

    goto :goto_290

    .line 317
    :cond_263
    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_276

    .line 318
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sPhraseRules:Ljava/util/List;

    new-instance v10, Lcom/miku/filter/NsfwFilter$PhraseRule;

    invoke-direct {v10, v11, v14, v1, v2}, Lcom/miku/filter/NsfwFilter$PhraseRule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_290

    .line 319
    :cond_276
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sNeverBlockSingleWords:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_290

    sget-object v3, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_290

    .line 320
    sget-object v3, Lcom/miku/filter/NsfwFilter;->sWordRules:Ljava/util/Map;

    new-instance v10, Lcom/miku/filter/NsfwFilter$WordRule;

    invoke-direct {v10, v11, v14, v1}, Lcom/miku/filter/NsfwFilter$WordRule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_290
    .catchall {:try_start_20d .. :try_end_290} :catchall_2d2

    .line 313
    :cond_290
    :goto_290
    add-int/lit8 v0, v0, 0x1

    goto :goto_24e

    .line 324
    :cond_293
    :goto_293
    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    const/4 v10, 0x1

    goto/16 :goto_18e

    .line 295
    :cond_29c
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    const/4 v10, 0x1

    goto/16 :goto_18e

    .line 294
    :cond_2a5
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    const/4 v10, 0x1

    goto/16 :goto_18e

    .line 293
    :cond_2ae
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    const/4 v10, 0x1

    goto/16 :goto_18e

    .line 292
    :cond_2b7
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    const/4 v10, 0x1

    goto/16 :goto_18e

    .line 290
    :cond_2c0
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    .line 281
    :goto_2c6
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    const/4 v10, 0x1

    goto/16 :goto_153

    .line 329
    :cond_2d1
    goto :goto_2f0

    .line 326
    :catchall_2d2
    move-exception v0

    .line 327
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parseJsonStringLocked error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    invoke-static {}, Lcom/miku/filter/NsfwFilter;->installFallbackRules()V

    .line 330
    :goto_2f0
    return-void
.end method

.method private static stripDiacritics(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 685
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 686
    :cond_5
    sget-object v1, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 687
    sget-object v1, Lcom/miku/filter/NsfwFilter;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
