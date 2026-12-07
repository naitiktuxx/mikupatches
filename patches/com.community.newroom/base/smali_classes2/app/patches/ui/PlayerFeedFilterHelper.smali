.class public final Lapp/patches/ui/PlayerFeedFilterHelper;
.super Ljava/lang/Object;
.source "PlayerFeedFilterHelper.java"


# static fields
.field private static final ASSET_NAME:Ljava/lang/String; = "filter_data.b64.txt"

.field private static final BUILTIN_EXPLICIT_REGEXES:[Ljava/lang/String;

.field private static final COMBINING_MARKS:Ljava/util/regex/Pattern;

.field private static final DELIM_SPLIT:Ljava/util/regex/Pattern;

.field private static final END_BRACKET_GROUP:Ljava/util/regex/Pattern;

.field private static final LEADING_TRAILER_PREFIX:Ljava/util/regex/Pattern;

.field private static final MAX_CONSECUTIVE_EMPTY_PAGES:I = 0x3

.field private static final METADATA_INSIDE_BRACKET:Ljava/util/regex/Pattern;

.field private static final MULTI_SPACE:Ljava/util/regex/Pattern;

.field private static final NON_ALNUM_SPACE:Ljava/util/regex/Pattern;

.field private static final PRESERVE_SEQUEL_MARKER:Ljava/util/regex/Pattern;

.field private static final REPEATED_CHARS:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "MikuPlayerFeedFilter"

.field private static final TOKEN_SPLIT:Ljava/util/regex/Pattern;

.field private static final TRAILING_PAREN_DUB_PHRASE:Ljava/util/regex/Pattern;

.field private static final TRAILING_SEP_METADATA:Ljava/util/regex/Pattern;

.field private static final TRAILING_TRAILER_SUFFIX:Ljava/util/regex/Pattern;

.field private static final YEAR_ONLY:Ljava/util/regex/Pattern;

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
    .registers 9

    .line 42
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    .line 45
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    .line 51
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    .line 54
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    .line 57
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "trailer"

    const-string v2, "official"

    const-string v3, "leaked"

    const-string v4, "leak"

    const-string v5, "viral"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sNeverBlockSingleWords:Ljava/util/Set;

    .line 60
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    .line 63
    const-string v0, "[^\\p{L}\\p{M}\\p{N}&+]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->TOKEN_SPLIT:Ljava/util/regex/Pattern;

    .line 64
    const-string v0, "[,/|;\u2022\\n]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    .line 65
    nop

    .line 66
    const-string v0, "^(?:official\\s+)?(?:trailer|teaser|promo|preview)\\s*[-:|\u2013\u2014/]+\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->LEADING_TRAILER_PREFIX:Ljava/util/regex/Pattern;

    .line 67
    nop

    .line 68
    const-string v0, "\\s*[-:|\u2013\u2014/]*\\s*(?:official\\s+)?(?:trailer|teaser|promo)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->TRAILING_TRAILER_SUFFIX:Ljava/util/regex/Pattern;

    .line 69
    nop

    .line 70
    const-string v0, "\\s*(?:\\[([^\\]]+)\\]|\\(([^\\)]+)\\))\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->END_BRACKET_GROUP:Ljava/util/regex/Pattern;

    .line 71
    nop

    .line 72
    const-string v0, "\\s*(?:[-:|\u2013\u2014/]\\s*(?:(?:in\\s+)?(?:hindi|tamil|telugu|malayalam|kannada|bengali|marathi|punjabi|gujarati|urdu|english|korean|japanese|chinese|spanish|french|arabic|indonesian|russian|german|thai|dubbed|subbed|dual\\s*audio|multi\\s*audio|full\\s*movie|uncut|unrated|hd|cam|4k|1080p|720p))+)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->TRAILING_SEP_METADATA:Ljava/util/regex/Pattern;

    .line 78
    nop

    .line 79
    const-string v0, "\\s+(?:in\\s+)?(?:hindi|tamil|telugu|malayalam|kannada|bengali|marathi|punjabi|english|korean|japanese|dual|multi)\\s+(?:dubbed|dub|audio|subbed|version|cut)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->TRAILING_PAREN_DUB_PHRASE:Ljava/util/regex/Pattern;

    .line 83
    nop

    .line 84
    const-string v0, "^(?:part|vol\\.?|volume|chapter|season|episode|ep\\.?)\\s*\\d+.*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->PRESERVE_SEQUEL_MARKER:Ljava/util/regex/Pattern;

    .line 85
    nop

    .line 86
    const-string v0, ".*\\b(?:hindi|tamil|telugu|malayalam|kannada|bengali|marathi|punjabi|gujarati|bhojpuri|urdu|english|eng|korean|japanese|chinese|spanish|french|arabic|indonesian|thai|dubbed|dub|subbed|sub|dual\\s*audio|multi\\s*audio|full\\s*movie|uncut|unrated|extended|remastered|director\'?s\\s*cut|cam|camrip|hdrip|webrip|web\\-?dl|bluray|4k|2160p|1080p|720p|480p|trailer|teaser|org|clean|19\\d\\d|20\\d\\d)\\b.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->METADATA_INSIDE_BRACKET:Ljava/util/regex/Pattern;

    .line 93
    const-string v0, "^(?:19|20)\\d\\d$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->YEAR_ONLY:Ljava/util/regex/Pattern;

    .line 94
    const-string v0, "[^\\p{L}\\p{M}\\p{N}]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->NON_ALNUM_SPACE:Ljava/util/regex/Pattern;

    .line 95
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    .line 96
    const-string v0, "(.)\\1{2,}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->REPEATED_CHARS:Ljava/util/regex/Pattern;

    .line 97
    const-string v0, "\\p{M}+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    .line 99
    const-string v7, "(?i)\\b(?:hot|bold|adult)\\s+(?:web\\s*series|scenes?|movie|movies|video|videos|film|films|content)\\b"

    const-string v8, "(?i)\\bsecrets?\\s+of\\s+s\\W?e\\W?x\\b"

    const-string v1, "(?i)(?:^|\\W)(?:18\\s*\\+|21\\s*\\+|r\\s*-?\\s*18)(?:$|\\W)"

    const-string v2, "(?i)\\bs\\W?e\\W?x\\W?(y|ual)?\\b"

    const-string v3, "(?i)\\bp\\W?[o0]\\W?r\\W?n(o|ography|star|hub)?\\b"

    const-string v4, "(?i)\\bn\\W?s\\W?f\\W?w\\b"

    const-string v5, "(?i)\\bx{3,}\\b"

    const-string v6, "(?i)\\b(?:erotic|erotica|hentai|ecchi|uncensored|softcore|hardcore|jav|milf)\\b"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->BUILTIN_EXPLICIT_REGEXES:[Ljava/lang/String;

    .line 112
    invoke-static {}, Lapp/patches/ui/PlayerFeedFilterHelper;->installDefaultFallbackRules()V

    .line 113
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 551
    if-eqz p1, :cond_f

    .line 552
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 553
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 554
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 557
    :cond_f
    return-void
.end method

.method private static addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V
    .registers 4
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

    .line 565
    invoke-static {p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 566
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_e

    .line 567
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 569
    :cond_e
    return-void
.end method

.method private static applyLeetAndCollapse(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 856
    if-eqz p0, :cond_56

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_56

    .line 859
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 860
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 861
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 862
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Character;

    .line 863
    if-eqz v3, :cond_2f

    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v2

    :cond_2f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 860
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 865
    :cond_35
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->REPEATED_CHARS:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1$1"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 866
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 857
    :cond_56
    :goto_56
    const-string p0, ""

    return-object p0
.end method

.method private static basicNormalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 844
    const-string v0, ""

    if-nez p0, :cond_5

    .line 845
    return-object v0

    .line 847
    :cond_5
    sget-object v1, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 848
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 849
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 850
    const/16 v0, 0x27

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2019

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2013

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 851
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 852
    return-object p0
.end method

.method private static checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 821
    const/4 v0, 0x0

    if-eqz p0, :cond_4f

    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_4f

    .line 824
    :cond_c
    nop

    .line 825
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 826
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    move v3, v0

    .line 827
    :goto_16
    sub-int v4, v2, v1

    if-gt v3, v4, :cond_4e

    .line 828
    invoke-virtual {p0, p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    .line 829
    if-gez v3, :cond_21

    .line 830
    return v0

    .line 832
    :cond_21
    const/4 v4, 0x1

    if-eqz v3, :cond_33

    add-int/lit8 v5, v3, -0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-nez v5, :cond_31

    goto :goto_33

    :cond_31
    move v5, v0

    goto :goto_34

    :cond_33
    :goto_33
    move v5, v4

    .line 833
    :goto_34
    add-int v6, v3, v1

    .line 834
    if-eq v6, v2, :cond_45

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v6

    if-nez v6, :cond_43

    goto :goto_45

    :cond_43
    move v6, v0

    goto :goto_46

    :cond_45
    :goto_45
    move v6, v4

    .line 835
    :goto_46
    if-eqz v5, :cond_4b

    if-eqz v6, :cond_4b

    .line 836
    return v4

    .line 838
    :cond_4b
    add-int/lit8 v3, v3, 0x1

    .line 839
    goto :goto_16

    .line 840
    :cond_4e
    return v0

    .line 822
    :cond_4f
    :goto_4f
    return v0
.end method

.method private static collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4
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

    .line 535
    if-nez p0, :cond_3

    .line 536
    return-void

    .line 538
    :cond_3
    const-string v0, "getSubjectId"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V

    .line 539
    const-string p1, "getTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V

    .line 540
    const-string p1, "getPostTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V

    .line 541
    const-string p1, "getAka"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 542
    if-eqz p0, :cond_3e

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3e

    .line 543
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 544
    const/4 p1, 0x0

    :goto_33
    array-length v0, p0

    if-ge p1, v0, :cond_3e

    .line 545
    aget-object v0, p0, p1

    invoke-static {p2, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->addNormalizedTitle(Ljava/util/Set;Ljava/lang/String;)V

    .line 544
    add-int/lit8 p1, p1, 0x1

    goto :goto_33

    .line 548
    :cond_3e
    return-void
.end method

.method private static compilePatterns(Lorg/json/JSONArray;Z)V
    .registers 5

    .line 350
    if-nez p0, :cond_3

    .line 351
    return-void

    .line 353
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_34

    .line 354
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 355
    if-eqz v1, :cond_31

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 356
    goto :goto_31

    .line 359
    :cond_1c
    nop

    .line 360
    const/16 v2, 0x42

    :try_start_1f
    invoke-static {v1, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 361
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    if-eqz p1, :cond_2f

    .line 363
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2f
    .catchall {:try_start_1f .. :try_end_2f} :catchall_30

    .line 366
    :cond_2f
    goto :goto_31

    .line 365
    :catchall_30
    move-exception v1

    .line 353
    :cond_31
    :goto_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 368
    :cond_34
    return-void
.end method

.method private static containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 810
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->TOKEN_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 811
    const/4 v0, 0x0

    move v1, v0

    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_26

    .line 812
    aget-object v2, p0, v1

    .line 813
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_23

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sNeverBlockSingleWords:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 814
    const/4 p0, 0x1

    return p0

    .line 811
    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 817
    :cond_26
    return v0
.end method

.method private static ensureLoadedFromObject(Ljava/lang/Object;)V
    .registers 2

    .line 371
    sget-boolean v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z

    if-eqz v0, :cond_5

    .line 372
    return-void

    .line 374
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->extractContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    .line 375
    if-eqz p0, :cond_e

    .line 376
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->init(Landroid/content/Context;)V

    .line 378
    :cond_e
    return-void
.end method

.method private static extractContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 5

    .line 381
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_b

    .line 382
    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 384
    :cond_b
    const/4 v0, 0x0

    if-eqz p0, :cond_4c

    .line 386
    :try_start_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getContext"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 387
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 388
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_2b

    .line 389
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_2a
    .catchall {:try_start_e .. :try_end_2a} :catchall_2c

    return-object p0

    .line 392
    :cond_2b
    goto :goto_2d

    .line 391
    :catchall_2c
    move-exception v1

    .line 394
    :goto_2d
    :try_start_2d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getActivity"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 395
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 396
    instance-of v1, p0, Landroid/content/Context;

    if-eqz v1, :cond_4a

    .line 397
    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_2d .. :try_end_49} :catchall_4b

    return-object p0

    .line 400
    :cond_4a
    goto :goto_4c

    .line 399
    :catchall_4b
    move-exception p0

    .line 403
    :cond_4c
    :goto_4c
    const/4 p0, 0x0

    :try_start_4d
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 404
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 405
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 406
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_6c

    .line 407
    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_6b
    .catchall {:try_start_4d .. :try_end_6b} :catchall_6d

    return-object p0

    .line 410
    :cond_6c
    goto :goto_6e

    .line 409
    :catchall_6d
    move-exception v0

    .line 411
    :goto_6e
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

    .line 420
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->ensureLoadedFromObject(Ljava/lang/Object;)V

    .line 422
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 423
    if-eqz p1, :cond_66

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_66

    .line 427
    :cond_11
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 428
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 430
    invoke-static {v1, p3}, Lapp/patches/ui/PlayerFeedFilterHelper;->addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V

    .line 431
    invoke-static {p2, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 433
    const/4 p2, 0x0

    if-eqz p4, :cond_35

    .line 434
    move p3, p2

    :goto_25
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v3

    if-ge p3, v3, :cond_35

    .line 435
    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 434
    add-int/lit8 p3, p3, 0x1

    goto :goto_25

    .line 439
    :cond_35
    nop

    :goto_36
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_5a

    .line 440
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    .line 441
    if-nez p3, :cond_43

    .line 442
    goto :goto_57

    .line 444
    :cond_43
    invoke-static {p3, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->isExcludedByIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p4

    if-eqz p4, :cond_4a

    .line 445
    goto :goto_57

    .line 447
    :cond_4a
    invoke-static {p3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isAdultSubject(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_51

    .line 448
    goto :goto_57

    .line 450
    :cond_51
    invoke-static {p3, v1, v2}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 451
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    :goto_57
    add-int/lit8 p2, p2, 0x1

    goto :goto_36

    .line 453
    :cond_5a
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_65

    if-eqz p0, :cond_65

    .line 454
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->resetAutoLoadMoreState(Ljava/lang/Object;)V

    .line 456
    :cond_65
    return-object v0

    .line 424
    :cond_66
    :goto_66
    return-object v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .registers 5

    const-class v0, Lapp/patches/ui/PlayerFeedFilterHelper;

    monitor-enter v0

    .line 164
    :try_start_3
    sget-boolean v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7e

    if-nez v1, :cond_7c

    if-nez p0, :cond_a

    goto :goto_7c

    .line 168
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "filter_data.b64.txt"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 169
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 171
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 173
    :goto_25
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 174
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25

    .line 176
    :cond_33
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 178
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 179
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 180
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 182
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    :goto_5a
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_64

    .line 184
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5a

    .line 186
    :cond_64
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    .line 188
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadFromJsonString(Ljava/lang/String;)V

    .line 189
    const/4 p0, 0x1

    sput-boolean p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z
    :try_end_71
    .catchall {:try_start_a .. :try_end_71} :catchall_72

    .line 192
    goto :goto_7a

    .line 190
    :catchall_72
    move-exception p0

    .line 191
    :try_start_73
    const-string v1, "MikuPlayerFeedFilter"

    const-string v2, "Failed loading asset filter_data.b64.txt, keeping builtin rules"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_7e

    .line 193
    :goto_7a
    monitor-exit v0

    return-void

    .line 165
    :cond_7c
    :goto_7c
    monitor-exit v0

    return-void

    .line 163
    :catchall_7e
    move-exception p0

    :try_start_7f
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    throw p0
.end method

.method private static installDefaultFallbackRules()V
    .registers 21

    .line 118
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x30

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x6f

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x31

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x69

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x33

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x65

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x34

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x61

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x35

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v3, 0x73

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x40

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sLeetMap:Ljava/util/Map;

    const/16 v1, 0x24

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    const-string v18, "randi"

    const-string v19, "bhabhi"

    const-string v4, "porn"

    const-string v5, "porno"

    const-string v6, "pornography"

    const-string v7, "pornstar"

    const-string v8, "erotic"

    const-string v9, "erotica"

    const-string v10, "hentai"

    const-string v11, "nsfw"

    const-string v12, "xxx"

    const-string v13, "18+"

    const-string v14, "21+"

    const-string v15, "nude"

    const-string v16, "nudity"

    const-string v17, "chudai"

    filled-new-array/range {v4 .. v19}, [Ljava/lang/String;

    move-result-object v0

    .line 131
    const/4 v1, 0x0

    move v2, v1

    :goto_91
    const/16 v3, 0x10

    if-ge v2, v3, :cond_a6

    .line 132
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    aget-object v4, v0, v2

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 133
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    aget-object v4, v0, v2

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 131
    add-int/lit8 v2, v2, 0x1

    goto :goto_91

    .line 136
    :cond_a6
    const-string v19, "xxx"

    const-string v20, "porn"

    const-string v3, "adult"

    const-string v4, "adults"

    const-string v5, "adult only"

    const-string v6, "adults only"

    const-string v7, "adult content"

    const-string v8, "adult movie"

    const-string v9, "adult movies"

    const-string v10, "adult series"

    const-string v11, "adult video"

    const-string v12, "18+"

    const-string v13, "21+"

    const-string v14, "erotic"

    const-string v15, "erotica"

    const-string v16, "hentai"

    const-string v17, "ecchi"

    const-string v18, "nsfw"

    filled-new-array/range {v3 .. v20}, [Ljava/lang/String;

    move-result-object v0

    .line 142
    move v2, v1

    :goto_cf
    const/16 v3, 0x12

    if-ge v2, v3, :cond_e4

    .line 143
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    aget-object v4, v0, v2

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 144
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    aget-object v4, v0, v2

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 142
    add-int/lit8 v2, v2, 0x1

    goto :goto_cf

    .line 147
    :cond_e4
    const-string v15, "mature_18"

    const-string v16, "adult"

    const-string v3, "nc-17"

    const-string v4, "x"

    const-string v5, "xxx"

    const-string v6, "r18"

    const-string v7, "r18+"

    const-string v8, "18+"

    const-string v9, "21+"

    const-string v10, "adults only"

    const-string v11, "ao"

    const-string v12, "a"

    const-string v13, "a (adult)"

    const-string v14, "r(a)"

    filled-new-array/range {v3 .. v16}, [Ljava/lang/String;

    move-result-object v0

    .line 152
    move v2, v1

    :goto_105
    const/16 v3, 0xe

    if-ge v2, v3, :cond_113

    .line 153
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    aget-object v4, v0, v2

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 152
    add-int/lit8 v2, v2, 0x1

    goto :goto_105

    .line 156
    :cond_113
    nop

    :goto_114
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->BUILTIN_EXPLICIT_REGEXES:[Ljava/lang/String;

    array-length v0, v0

    if-ge v1, v0, :cond_130

    .line 157
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->BUILTIN_EXPLICIT_REGEXES:[Ljava/lang/String;

    aget-object v0, v0, v1

    const/16 v2, 0x42

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 158
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    add-int/lit8 v1, v1, 0x1

    goto :goto_114

    .line 161
    :cond_130
    return-void
.end method

.method private static invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 2

    .line 892
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 893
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

    .line 887
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 888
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
    .registers 6

    .line 870
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 871
    return-object v0

    .line 874
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 875
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_16

    return-object p0

    .line 876
    :catchall_16
    move-exception p0

    .line 877
    return-object v0
.end method

.method private static invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 882
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 883
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b

    check-cast p0, Ljava/lang/String;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method public static isAdultSubject(Ljava/lang/Object;)Z
    .registers 7

    .line 619
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 620
    return v0

    .line 622
    :cond_4
    const/4 v1, 0x0

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->ensureLoadedFromObject(Ljava/lang/Object;)V

    .line 624
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_13

    .line 625
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 629
    :cond_13
    const-string v1, "getRestrictKid"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    .line 630
    const/4 v2, 0x1

    if-lez v1, :cond_1d

    .line 631
    return v2

    .line 635
    :cond_1d
    const-string v1, "isAdult"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_104

    const-string v1, "getIsAdult"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    goto/16 :goto_104

    .line 640
    :cond_2f
    const-string v1, "getContentRating"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedRating(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_103

    .line 641
    const-string v1, "getRestrictLevel"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedRating(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_49

    goto/16 :goto_103

    .line 646
    :cond_49
    const-string v1, "getGenre"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_102

    .line 647
    const-string v1, "getCategory"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_102

    .line 648
    const-string v1, "getTag"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_75

    goto/16 :goto_102

    .line 651
    :cond_75
    const-string v1, "getTags"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 652
    instance-of v3, v1, Ljava/util/List;

    if-eqz v3, :cond_9e

    .line 653
    check-cast v1, Ljava/util/List;

    .line 654
    move v3, v0

    :goto_82
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9e

    .line 655
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 656
    if-eqz v4, :cond_9b

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v4, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v4

    if-eqz v4, :cond_9b

    .line 657
    return v2

    .line 654
    :cond_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_82

    .line 663
    :cond_9e
    const-string v1, "getTitle"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_101

    .line 664
    const-string v1, "getPostTitle"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_101

    .line 665
    const-string v1, "getTopicType"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c3

    goto :goto_101

    .line 668
    :cond_c3
    const-string v1, "getAka"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 669
    if-eqz v1, :cond_e7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e7

    .line 670
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    .line 671
    move v3, v0

    :goto_d8
    array-length v4, v1

    if-ge v3, v4, :cond_e7

    .line 672
    aget-object v4, v1, v3

    invoke-static {v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e4

    .line 673
    return v2

    .line 671
    :cond_e4
    add-int/lit8 v3, v3, 0x1

    goto :goto_d8

    .line 680
    :cond_e7
    const-string v1, "getDescription"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 681
    if-eqz p0, :cond_100

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_100

    .line 682
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesStrongAdultDescription(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_100

    .line 683
    return v2

    .line 687
    :cond_100
    return v0

    .line 666
    :cond_101
    :goto_101
    return v2

    .line 649
    :cond_102
    :goto_102
    return v2

    .line 642
    :cond_103
    :goto_103
    return v2

    .line 636
    :cond_104
    :goto_104
    return v2
.end method

.method private static isBlockedMetadataList(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 712
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 713
    return v0

    .line 715
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 716
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 717
    return v0

    .line 719
    :cond_15
    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1d

    .line 720
    return v2

    .line 722
    :cond_1d
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 723
    move v1, v0

    :goto_24
    array-length v3, p0

    if-ge v1, v3, :cond_45

    .line 724
    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 725
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_34

    .line 726
    goto :goto_41

    .line 728
    :cond_34
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_44

    invoke-static {v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->isNsfwText(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_41

    goto :goto_44

    .line 723
    :cond_41
    :goto_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 729
    :cond_44
    :goto_44
    return v2

    .line 732
    :cond_45
    return v0
.end method

.method private static isBlockedRating(Ljava/lang/String;)Z
    .registers 6

    .line 691
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 692
    return v0

    .line 694
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 695
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 696
    return v0

    .line 698
    :cond_15
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1f

    .line 699
    return v2

    .line 701
    :cond_1f
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 702
    move v1, v0

    :goto_26
    array-length v3, p0

    if-ge v1, v3, :cond_41

    .line 703
    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 704
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3e

    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 705
    return v2

    .line 702
    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    .line 708
    :cond_41
    return v0
.end method

.method private static isExcludedByIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)Z
    .registers 6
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

    .line 511
    const-string v0, "getSubjectId"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 512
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

    .line 513
    return v1

    .line 515
    :cond_1e
    const-string p1, "getTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesNormalizedTitle(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 516
    return v1

    .line 518
    :cond_2b
    const-string p1, "getPostTitle"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesNormalizedTitle(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p1

    if-eqz p1, :cond_38

    .line 519
    return v1

    .line 521
    :cond_38
    const-string p1, "getAka"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 522
    const/4 p1, 0x0

    if-eqz p0, :cond_5d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5d

    .line 523
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->DELIM_SPLIT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 524
    move v0, p1

    :goto_4e
    array-length v2, p0

    if-ge v0, v2, :cond_5d

    .line 525
    aget-object v2, p0, v0

    invoke-static {v2, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->matchesNormalizedTitle(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 526
    return v1

    .line 524
    :cond_5a
    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    .line 530
    :cond_5d
    return p1
.end method

.method public static isNsfwText(Ljava/lang/String;)Z
    .registers 8

    .line 736
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 737
    return v0

    .line 739
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 740
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 741
    return v0

    .line 743
    :cond_f
    const/4 v1, 0x0

    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->ensureLoadedFromObject(Ljava/lang/Object;)V

    .line 745
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 746
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 747
    return v0

    .line 749
    :cond_22
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 750
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 751
    return v0

    .line 754
    :cond_35
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 755
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_40

    .line 756
    return v0

    .line 758
    :cond_40
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 759
    return v0

    .line 761
    :cond_49
    invoke-static {v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->applyLeetAndCollapse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 763
    move v3, v0

    :goto_4e
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_88

    .line 764
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/regex/Pattern;

    .line 765
    invoke-virtual {v4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_87

    .line 766
    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_87

    .line 767
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_84

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_84

    goto :goto_87

    .line 763
    :cond_84
    add-int/lit8 v3, v3, 0x1

    goto :goto_4e

    .line 768
    :cond_87
    :goto_87
    return v5

    .line 772
    :cond_88
    move p0, v0

    :goto_89
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p0, v3, :cond_b0

    .line 773
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v3, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 774
    invoke-static {v1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_af

    .line 775
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_ac

    invoke-static {v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ac

    goto :goto_af

    .line 772
    :cond_ac
    add-int/lit8 p0, p0, 0x1

    goto :goto_89

    .line 776
    :cond_af
    :goto_af
    return v5

    .line 780
    :cond_b0
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-static {v1, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_b9

    .line 781
    return v5

    .line 783
    :cond_b9
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c8

    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-static {v2, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_c8

    .line 784
    return v5

    .line 787
    :cond_c8
    return v0
.end method

.method public static isSameOrSimilarSubject(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 5

    .line 499
    if-nez p0, :cond_4

    .line 500
    const/4 p0, 0x0

    return p0

    .line 502
    :cond_4
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 503
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 504
    invoke-static {v0, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->addIdIfPresent(Ljava/util/Set;Ljava/lang/String;)V

    .line 505
    invoke-static {p1, v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->collectSubjectIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)V

    .line 506
    invoke-static {p0, v0, v1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isExcludedByIdentity(Ljava/lang/Object;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized loadFromJsonString(Ljava/lang/String;)V
    .registers 7

    const-class v0, Lapp/patches/ui/PlayerFeedFilterHelper;

    monitor-enter v0

    .line 196
    if-eqz p0, :cond_118

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_115

    if-eqz v1, :cond_d

    goto/16 :goto_118

    .line 200
    :cond_d
    :try_start_d
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 202
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 203
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 204
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 205
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 206
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 207
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 208
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 209
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 210
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 211
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 213
    const/4 p0, 0x0

    move v2, p0

    :goto_46
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->BUILTIN_EXPLICIT_REGEXES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_62

    .line 214
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->BUILTIN_EXPLICIT_REGEXES:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 215
    const/16 v4, 0x42

    invoke-static {v3, v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 218
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sRegexRules:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    .line 222
    :cond_62
    const-string v2, "module_a"

    const-string v3, "strong_english"

    const/4 v4, 0x1

    invoke-static {v1, v2, v3, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 223
    const-string v2, "module_a"

    const-string v3, "strong_hinglish"

    invoke-static {v1, v2, v3, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 224
    const-string v2, "module_a"

    const-string v3, "strong_hindi_devanagari"

    invoke-static {v1, v2, v3, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 225
    const-string v2, "module_a"

    const-string v3, "strong_other_indian_scripts_romanized"

    invoke-static {v1, v2, v3, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 227
    const-string v2, "module_b"

    const-string v3, "strong_words_english"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 228
    const-string v2, "module_b"

    const-string v3, "hinglish_romanized"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 229
    const-string v2, "module_b"

    const-string v3, "hindi_devanagari"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 231
    const-string v2, "module_c"

    const-string v3, "strong_words"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 232
    const-string v2, "module_c"

    const-string v3, "leaked_and_viral_phrases"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 233
    const-string v2, "module_c"

    const-string v3, "hinglish_romanized"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 234
    const-string v2, "module_c"

    const-string v3, "hindi_devanagari"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 236
    const-string v2, "module_a"

    const-string v3, "genre_and_category_blocklist"

    sget-object v5, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-static {v1, v2, v3, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 237
    const-string v2, "module_a"

    const-string v3, "tag_blocklist"

    sget-object v5, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-static {v1, v2, v3, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 238
    const-string v2, "module_a"

    const-string v3, "rating_values_always_block"

    sget-object v5, Lapp/patches/ui/PlayerFeedFilterHelper;->sRatingAlwaysBlock:Ljava/util/Set;

    invoke-static {v1, v2, v3, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 240
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 241
    sget-object v2, Lapp/patches/ui/PlayerFeedFilterHelper;->sTagBlocklist:Ljava/util/Set;

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sGenreBlocklist:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 243
    const-string v2, "allowlist_exact_titles"

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadTopLevelSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 244
    const-string v2, "allowlist_exceptions"

    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sAllowlistExact:Ljava/util/Set;

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadTopLevelSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Set;)V

    .line 246
    const-string v2, "module_a"

    const-string v3, "title_regex_patterns"

    invoke-static {v1, v2, v3, v4}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 247
    const-string v2, "module_b"

    const-string v3, "leet_and_masked_regex"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 248
    const-string v2, "module_b"

    const-string v3, "phrase_patterns_regex"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 249
    const-string v2, "module_c"

    const-string v3, "phrase_patterns_regex"

    invoke-static {v1, v2, v3, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 250
    const-string v2, "query_block_regex"

    invoke-static {v1, v2, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->loadTopLevelRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 252
    sput-boolean v4, Lapp/patches/ui/PlayerFeedFilterHelper;->sLoaded:Z
    :try_end_10a
    .catchall {:try_start_d .. :try_end_10a} :catchall_10b

    .line 255
    goto :goto_113

    .line 253
    :catchall_10b
    move-exception p0

    .line 254
    :try_start_10c
    const-string v1, "MikuPlayerFeedFilter"

    const-string v2, "Failed parsing filter JSON"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_113
    .catchall {:try_start_10c .. :try_end_113} :catchall_115

    .line 256
    :goto_113
    monitor-exit v0

    return-void

    .line 195
    :catchall_115
    move-exception p0

    :try_start_116
    monitor-exit v0
    :try_end_117
    .catchall {:try_start_116 .. :try_end_117} :catchall_115

    throw p0

    .line 197
    :cond_118
    :goto_118
    monitor-exit v0

    return-void
.end method

.method private static loadRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    .line 338
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 339
    if-nez p0, :cond_7

    .line 340
    return-void

    .line 342
    :cond_7
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p3}, Lapp/patches/ui/PlayerFeedFilterHelper;->compilePatterns(Lorg/json/JSONArray;Z)V

    .line 343
    return-void
.end method

.method private static loadSetFromSection(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 297
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 298
    if-nez p0, :cond_7

    .line 299
    return-void

    .line 301
    :cond_7
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 302
    if-nez p0, :cond_e

    .line 303
    return-void

    .line 305
    :cond_e
    const/4 p1, 0x0

    :goto_f
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge p1, p2, :cond_32

    .line 306
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 307
    if-eqz p2, :cond_2f

    .line 308
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 309
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 310
    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 305
    :cond_2f
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    .line 314
    :cond_32
    return-void
.end method

.method private static loadTopLevelRegexArray(Lorg/json/JSONObject;Ljava/lang/String;Z)V
    .registers 3

    .line 346
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->compilePatterns(Lorg/json/JSONArray;Z)V

    .line 347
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

    .line 317
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 318
    if-nez p0, :cond_7

    .line 319
    return-void

    .line 321
    :cond_7
    const/4 p1, 0x0

    :goto_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_38

    .line 322
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 323
    if-eqz v0, :cond_35

    .line 324
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 325
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    .line 326
    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 327
    invoke-static {v0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 328
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    .line 329
    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 321
    :cond_35
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 334
    :cond_38
    return-void
.end method

.method private static loadWordArrayIntoSet(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    .line 260
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 261
    if-nez p0, :cond_7

    .line 262
    return-void

    .line 264
    :cond_7
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 265
    if-nez p0, :cond_e

    .line 266
    return-void

    .line 268
    :cond_e
    const/4 p1, 0x0

    :goto_f
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge p1, p2, :cond_64

    .line 269
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 270
    if-nez p2, :cond_1d

    .line 271
    goto :goto_61

    .line 273
    :cond_1d
    invoke-static {p2}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 274
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 275
    goto :goto_61

    .line 277
    :cond_28
    const/16 v0, 0x20

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_4d

    .line 278
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 279
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sPhraseRules:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_3d
    if-eqz p3, :cond_61

    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_61

    .line 282
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_61

    .line 285
    :cond_4d
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sNeverBlockSingleWords:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_61

    .line 286
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sWordRules:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 287
    if-eqz p3, :cond_61

    .line 288
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 268
    :cond_61
    :goto_61
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    .line 293
    :cond_64
    return-void
.end method

.method private static matchesNormalizedTitle(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 560
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 561
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_13

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method private static matchesStrongAdultDescription(Ljava/lang/String;)Z
    .registers 7

    .line 791
    invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->basicNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 792
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    .line 793
    return v2

    .line 795
    :cond_c
    move v1, v2

    :goto_d
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_37

    .line 796
    sget-object v3, Lapp/patches/ui/PlayerFeedFilterHelper;->sDescStrongRegexRules:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/regex/Pattern;

    .line 797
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

    .line 795
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 798
    :cond_36
    :goto_36
    return v4

    .line 801
    :cond_37
    nop

    :goto_38
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v2, p0, :cond_52

    .line 802
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongPhrases:Ljava/util/List;

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {v0, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->checkPhraseBoundary(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4f

    .line 803
    return v4

    .line 801
    :cond_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    .line 806
    :cond_52
    sget-object p0, Lapp/patches/ui/PlayerFeedFilterHelper;->sModuleAStrongWords:Ljava/util/Set;

    invoke-static {v0, p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->containsBlockedWordToken(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public static normalizeMovieBaseTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 576
    const-string v0, ""

    if-nez p0, :cond_5

    .line 577
    return-object v0

    .line 579
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 580
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 581
    return-object v0

    .line 583
    :cond_16
    sget-object v1, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 584
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->COMBINING_MARKS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 585
    const/16 v1, 0x2019

    const/16 v2, 0x27

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2018

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2013

    const/16 v2, 0x2d

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2014

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 586
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 588
    nop

    .line 589
    const/4 v2, 0x0

    const/4 v3, 0x1

    move v5, v2

    move v4, v3

    .line 590
    :goto_57
    if-eqz v4, :cond_fd

    const/16 v4, 0x8

    if-ge v5, v4, :cond_fd

    .line 591
    add-int/lit8 v5, v5, 0x1

    .line 592
    nop

    .line 593
    sget-object v4, Lapp/patches/ui/PlayerFeedFilterHelper;->LEADING_TRAILER_PREFIX:Ljava/util/regex/Pattern;

    invoke-virtual {v4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 594
    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->TRAILING_TRAILER_SUFFIX:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 595
    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->TRAILING_SEP_METADATA:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 596
    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->TRAILING_PAREN_DUB_PHRASE:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 598
    sget-object v6, Lapp/patches/ui/PlayerFeedFilterHelper;->END_BRACKET_GROUP:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 599
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_f3

    .line 600
    invoke-virtual {v6, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_ac

    move v7, v3

    goto :goto_ad

    :cond_ac
    move v7, v2

    .line 601
    :goto_ad
    if-eqz v7, :cond_b4

    invoke-virtual {v6, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_b9

    :cond_b4
    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    .line 602
    :goto_b9
    if-nez v8, :cond_bd

    move-object v8, v0

    goto :goto_c1

    :cond_bd
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 603
    :goto_c1
    sget-object v9, Lapp/patches/ui/PlayerFeedFilterHelper;->PRESERVE_SEQUEL_MARKER:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-nez v9, :cond_f3

    if-nez v7, :cond_e7

    sget-object v7, Lapp/patches/ui/PlayerFeedFilterHelper;->YEAR_ONLY:Ljava/util/regex/Pattern;

    .line 605
    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-nez v7, :cond_e7

    sget-object v7, Lapp/patches/ui/PlayerFeedFilterHelper;->METADATA_INSIDE_BRACKET:Ljava/util/regex/Pattern;

    .line 606
    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-eqz v7, :cond_f3

    .line 607
    :cond_e7
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    invoke-virtual {v4, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 610
    :cond_f3
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 611
    xor-int/2addr p0, v3

    move-object v10, v4

    move v4, p0

    move-object p0, v10

    goto/16 :goto_57

    .line 613
    :cond_fd
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->NON_ALNUM_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 614
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->MULTI_SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 615
    return-object p0
.end method

.method public static resetAutoLoadMoreState(Ljava/lang/Object;)V
    .registers 3

    .line 489
    if-nez p0, :cond_3

    .line 490
    return-void

    .line 492
    :cond_3
    sget-object v0, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 493
    :try_start_6
    sget-object v1, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    monitor-exit v0

    .line 495
    return-void

    .line 494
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

    .line 465
    const/4 v0, 0x0

    if-eqz p2, :cond_19

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_19

    .line 466
    if-eqz p0, :cond_18

    .line 467
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 468
    :try_start_e
    sget-object p2, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    monitor-exit p1

    goto :goto_18

    :catchall_15
    move-exception p0

    monitor-exit p1
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_15

    throw p0

    .line 471
    :cond_18
    :goto_18
    return v0

    .line 473
    :cond_19
    if-eqz p0, :cond_4d

    if-eqz p1, :cond_4d

    .line 475
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4d

    if-lt p3, p4, :cond_26

    goto :goto_4d

    .line 480
    :cond_26
    sget-object p1, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 481
    :try_start_29
    sget-object p2, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    .line 482
    if-nez p2, :cond_35

    move p2, v0

    goto :goto_39

    :cond_35
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_39
    const/4 p3, 0x1

    add-int/2addr p2, p3

    .line 483
    sget-object p4, Lapp/patches/ui/PlayerFeedFilterHelper;->sEmptyPageStreaks:Ljava/util/WeakHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p4, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    monitor-exit p1

    .line 485
    const/4 p0, 0x3

    if-gt p2, p0, :cond_49

    move v0, p3

    :cond_49
    return v0

    .line 484
    :catchall_4a
    move-exception p0

    monitor-exit p1
    :try_end_4c
    .catchall {:try_start_29 .. :try_end_4c} :catchall_4a

    throw p0

    .line 477
    :cond_4d
    :goto_4d
    return v0
.end method
