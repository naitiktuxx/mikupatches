.class public Lcom/miku/filter/SearchMovieFilter;
.super Ljava/lang/Object;
.source "SearchMovieFilter.java"


# static fields
.field private static final STOP_TOKENS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "MikuSearchFilter"


# direct methods
.method static constructor <clinit>()V
    .registers 22

    .line 16
    const-string v20, "2025"

    const-string v21, "2026"

    const-string v1, "the"

    const-string v2, "and"

    const-string v3, "for"

    const-string v4, "with"

    const-string v5, "from"

    const-string v6, "part"

    const-string v7, "season"

    const-string v8, "episode"

    const-string v9, "movie"

    const-string v10, "movies"

    const-string v11, "series"

    const-string v12, "show"

    const-string v13, "full"

    const-string v14, "hindi"

    const-string v15, "english"

    const-string v16, "dubbed"

    const-string v17, "subbed"

    const-string v18, "2023"

    const-string v19, "2024"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/miku/filter/SearchMovieFilter;->STOP_TOKENS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsSpamMarker(Ljava/lang/String;)Z
    .registers 2

    .line 142
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 143
    const-string v0, "also watched"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 144
    const-string v0, "you may like"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 145
    const-string v0, "more like"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 146
    const-string v0, "guess you like"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_29

    :cond_27
    const/4 p0, 0x0

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 p0, 0x1

    .line 143
    :goto_2a
    return p0
.end method

.method public static filterSearchResultEntity(Lcom/transsion/search/bean/SearchResultEntity;)V
    .registers 6

    .line 23
    if-nez p0, :cond_3

    .line 24
    return-void

    .line 26
    :cond_3
    invoke-virtual {p0}, Lcom/transsion/search/bean/SearchResultEntity;->getTabs()Ljava/util/List;

    move-result-object v0

    .line 27
    if-eqz v0, :cond_a0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_a0

    .line 30
    :cond_11
    nop

    .line 31
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/search/bean/TabItem;

    .line 32
    if-eqz v2, :cond_4e

    invoke-virtual {v2}, Lcom/transsion/search/bean/TabItem;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4e

    .line 33
    invoke-virtual {v2}, Lcom/transsion/search/bean/TabItem;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 34
    const-string v4, "movie"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4c

    const-string v4, "series"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4c

    const-string v4, "film"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 35
    :cond_4c
    nop

    .line 36
    goto :goto_50

    .line 39
    :cond_4e
    goto :goto_16

    .line 31
    :cond_4f
    const/4 v2, 0x0

    .line 40
    :goto_50
    if-nez v2, :cond_5a

    .line 41
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/transsion/search/bean/TabItem;

    .line 43
    :cond_5a
    if-eqz v2, :cond_9f

    .line 44
    invoke-virtual {v2}, Lcom/transsion/search/bean/TabItem;->getTabId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsion/search/bean/SearchResultEntity;->setTabId(Ljava/lang/String;)V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 46
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    invoke-virtual {p0, v0}, Lcom/transsion/search/bean/SearchResultEntity;->setTabs(Ljava/util/List;)V

    .line 48
    invoke-virtual {v2}, Lcom/transsion/search/bean/TabItem;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2}, Lcom/transsion/search/bean/TabItem;->getTabId()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Locked search tabs to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " ("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MikuSearchFilter"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    :cond_9f
    return-void

    .line 28
    :cond_a0
    :goto_a0
    return-void
.end method

.method public static filterSuggestEntities(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/transsion/search/bean/SuggestEntity;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/transsion/search/bean/SuggestEntity;",
            ">;"
        }
    .end annotation

    .line 179
    if-eqz p0, :cond_59

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_59

    .line 182
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 183
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_16
    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/search/bean/SuggestEntity;

    .line 184
    if-nez v1, :cond_25

    goto :goto_16

    .line 185
    :cond_25
    invoke-virtual {v1}, Lcom/transsion/search/bean/SuggestEntity;->getVerticalRank()Lcom/transsion/search/bean/VerticalRank;

    move-result-object v2

    if-eqz v2, :cond_2c

    goto :goto_16

    .line 186
    :cond_2c
    invoke-virtual {v1}, Lcom/transsion/search/bean/SuggestEntity;->getType()Ljava/lang/Integer;

    move-result-object v2

    .line 187
    if-eqz v2, :cond_3a

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3a

    goto :goto_16

    .line 189
    :cond_3a
    invoke-virtual {v1}, Lcom/transsion/search/bean/SuggestEntity;->getSubject()Lcom/transsion/moviedetailapi/bean/Subject;

    move-result-object v2

    .line 190
    if-eqz v2, :cond_4d

    .line 191
    invoke-static {v2}, Lcom/miku/filter/SearchMovieFilter;->isMovieOrSeries(Lcom/transsion/moviedetailapi/bean/Subject;)Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-static {v2}, Lcom/miku/filter/SearchMovieFilter;->isAdultOrNsfwReflective(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 192
    goto :goto_16

    .line 195
    :cond_4d
    invoke-static {v1}, Lcom/miku/filter/SearchMovieFilter;->isAdultOrNsfwReflective(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 196
    goto :goto_16

    .line 198
    :cond_54
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    goto :goto_16

    .line 200
    :cond_58
    return-object v0

    .line 180
    :cond_59
    :goto_59
    return-object p0
.end method

.method private static isAdultOrNsfwReflective(Ljava/lang/Object;)Z
    .registers 8

    .line 204
    const-class v0, Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return v1

    .line 206
    :cond_6
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_8
    const-string v4, "com.miku.filter.NsfwFilter"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 207
    const-string v5, "isNsfw"

    new-array v6, v3, [Ljava/lang/Class;

    aput-object v0, v6, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 208
    instance-of v5, v4, Ljava/lang/Boolean;

    if-eqz v5, :cond_2d

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_2e

    if-eqz v4, :cond_2d

    .line 209
    return v3

    .line 212
    :cond_2d
    goto :goto_2f

    .line 211
    :catchall_2e
    move-exception v4

    .line 214
    :goto_2f
    :try_start_2f
    const-string v4, "app.patches.ui.PlayerFeedFilterHelper"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 215
    const-string v5, "isAdultSubject"

    new-array v6, v3, [Ljava/lang/Class;

    aput-object v0, v6, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 216
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_54

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_51
    .catchall {:try_start_2f .. :try_end_51} :catchall_55

    if-eqz p0, :cond_54

    .line 217
    return v3

    .line 220
    :cond_54
    goto :goto_56

    .line 219
    :catchall_55
    move-exception p0

    .line 221
    :goto_56
    return v1
.end method

.method public static isMovieOrSeries(Lcom/transsion/moviedetailapi/bean/Subject;)Z
    .registers 4

    .line 53
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 54
    return v0

    .line 57
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->isEduType()Z

    move-result v1

    if-nez v1, :cond_67

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->isMusicType()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_67

    .line 60
    :cond_11
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectType()Ljava/lang/Integer;

    move-result-object v1

    .line 61
    if-eqz v1, :cond_29

    .line 62
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 63
    const/4 v2, 0x4

    if-eq v1, v2, :cond_28

    const/4 v2, 0x5

    if-eq v1, v2, :cond_28

    const/4 v2, 0x6

    if-eq v1, v2, :cond_28

    const/16 v2, 0x9

    if-ne v1, v2, :cond_29

    .line 64
    :cond_28
    return v0

    .line 67
    :cond_29
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getCategory()Ljava/lang/String;

    move-result-object p0

    .line 68
    if-eqz p0, :cond_66

    .line 69
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 70
    const-string v1, "sport"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "cricket"

    .line 71
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "football"

    .line 72
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "music"

    .line 73
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "education"

    .line 74
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "game"

    .line 75
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_63
    .catchall {:try_start_4 .. :try_end_63} :catchall_68

    if-eqz p0, :cond_66

    .line 76
    :cond_65
    return v0

    .line 81
    :cond_66
    goto :goto_85

    .line 58
    :cond_67
    :goto_67
    return v0

    .line 79
    :catchall_68
    move-exception p0

    .line 80
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isMovieOrSeries check error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MikuSearchFilter"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :goto_85
    const/4 p0, 0x1

    return p0
.end method

.method private static isUnrelatedRecommendation(Lcom/transsion/search/bean/SearchList;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;)Z
    .registers 8

    .line 103
    nop

    .line 104
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getCountryName()Ljava/lang/String;

    move-result-object v0

    .line 105
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_31

    .line 106
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 107
    const-string v3, "also watched"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2f

    const-string v3, "you may like"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 108
    const-string v3, "more like"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2f

    const-string v3, "guess you like"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 109
    :cond_2f
    move v0, v1

    goto :goto_32

    .line 112
    :cond_31
    move v0, v2

    :goto_32
    if-nez v0, :cond_4f

    if-eqz p0, :cond_4f

    .line 113
    invoke-virtual {p0}, Lcom/transsion/search/bean/SearchList;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 114
    invoke-virtual {p0}, Lcom/transsion/search/bean/SearchList;->getTopicType()Ljava/lang/String;

    move-result-object p0

    .line 115
    if-eqz v3, :cond_46

    invoke-static {v3}, Lcom/miku/filter/SearchMovieFilter;->containsSpamMarker(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4e

    :cond_46
    if-eqz p0, :cond_4f

    .line 116
    invoke-static {p0}, Lcom/miku/filter/SearchMovieFilter;->containsSpamMarker(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4f

    .line 117
    :cond_4e
    move v0, v1

    .line 120
    :cond_4f
    if-nez v0, :cond_72

    .line 122
    :try_start_51
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v3, "getExplains"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 123
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 124
    if-eqz p0, :cond_70

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/miku/filter/SearchMovieFilter;->containsSpamMarker(Ljava/lang/String;)Z

    move-result p0
    :try_end_6d
    .catchall {:try_start_51 .. :try_end_6d} :catchall_71

    if-eqz p0, :cond_70

    .line 125
    move v0, v1

    .line 128
    :cond_70
    goto :goto_72

    .line 127
    :catchall_71
    move-exception p0

    .line 130
    :cond_72
    :goto_72
    if-nez v0, :cond_75

    .line 131
    return v2

    .line 135
    :cond_75
    if-eqz p2, :cond_99

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_82

    goto :goto_99

    .line 138
    :cond_82
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getTitle()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/miku/filter/SearchMovieFilter;->titleMatchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_97

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getAka()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/miku/filter/SearchMovieFilter;->titleMatchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_97

    goto :goto_98

    :cond_97
    move v1, v2

    :goto_98
    return v1

    .line 136
    :cond_99
    :goto_99
    return v1
.end method

.method public static shouldKeepSearchSubject(Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;)Z
    .registers 3

    .line 99
    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/miku/filter/SearchMovieFilter;->shouldKeepSearchSubject(Lcom/transsion/search/bean/SearchList;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static shouldKeepSearchSubject(Lcom/transsion/search/bean/SearchList;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;)Z
    .registers 5

    .line 86
    invoke-static {p1}, Lcom/miku/filter/SearchMovieFilter;->isMovieOrSeries(Lcom/transsion/moviedetailapi/bean/Subject;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 87
    return v1

    .line 89
    :cond_8
    invoke-static {p1}, Lcom/miku/filter/SearchMovieFilter;->isAdultOrNsfwReflective(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 90
    return v1

    .line 92
    :cond_f
    invoke-static {p0, p1, p2}, Lcom/miku/filter/SearchMovieFilter;->isUnrelatedRecommendation(Lcom/transsion/search/bean/SearchList;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 93
    return v1

    .line 95
    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method private static titleMatchesQuery(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 11

    .line 150
    const/4 v0, 0x0

    if-eqz p0, :cond_84

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_84

    .line 153
    :cond_f
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "[^\\p{L}\\p{Nd}]+"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 154
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_83

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_83

    .line 158
    :cond_3c
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_44

    .line 159
    return v2

    .line 161
    :cond_44
    const-string v1, "\\s+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 162
    array-length v1, p1

    move v3, v0

    :goto_4c
    if-ge v3, v1, :cond_82

    aget-object v4, p1, v3

    .line 163
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-ge v5, v6, :cond_58

    goto :goto_7f

    .line 164
    :cond_58
    nop

    .line 165
    sget-object v5, Lcom/miku/filter/SearchMovieFilter;->STOP_TOKENS:[Ljava/lang/String;

    array-length v6, v5

    move v7, v0

    :goto_5d
    if-ge v7, v6, :cond_6d

    aget-object v8, v5, v7

    .line 166
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6a

    .line 167
    nop

    .line 168
    move v5, v2

    goto :goto_6e

    .line 165
    :cond_6a
    add-int/lit8 v7, v7, 0x1

    goto :goto_5d

    :cond_6d
    move v5, v0

    .line 171
    :goto_6e
    if-nez v5, :cond_7f

    const-string v5, "\\d+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7f

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7f

    .line 172
    return v2

    .line 162
    :cond_7f
    :goto_7f
    add-int/lit8 v3, v3, 0x1

    goto :goto_4c

    .line 175
    :cond_82
    return v0

    .line 156
    :cond_83
    :goto_83
    return v0

    .line 151
    :cond_84
    :goto_84
    return v0
.end method
