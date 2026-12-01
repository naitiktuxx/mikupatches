.class public final Lcom/transsion/search/SearchManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/transsion/search/SearchManager$a;
    }
.end annotation


# static fields
.field public static final f:Lcom/transsion/search/SearchManager$a;

.field private static final g:Lkotlin/Lazy;


# instance fields
.field private a:Lcom/tencent/mmkv/MMKV;

.field private final b:Ljava/lang/String;

.field private final c:Ljava/lang/String;

.field private d:I

.field private e:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/transsion/search/SearchManager$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/transsion/search/SearchManager$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/transsion/search/SearchManager;->f:Lcom/transsion/search/SearchManager$a;

    sget-object v0, Lkotlin/LazyThreadSafetyMode;->SYNCHRONIZED:Lkotlin/LazyThreadSafetyMode;

    new-instance v1, Lcom/transsion/search/d;

    invoke-direct {v1}, Lcom/transsion/search/d;-><init>()V

    invoke-static {v0, v1}, Lkotlin/LazyKt;->a(Lkotlin/LazyThreadSafetyMode;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/transsion/search/SearchManager;->g:Lkotlin/Lazy;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "kv_search_group"

    iput-object v0, p0, Lcom/transsion/search/SearchManager;->b:Ljava/lang/String;

    const-string v0, "kv_search_work"

    iput-object v0, p0, Lcom/transsion/search/SearchManager;->c:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    const-string v0, "kv_search_list"

    invoke-static {v0}, Lcom/tencent/mmkv/MMKV;->I(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    return-void
.end method

.method public static synthetic a(Lcom/transsion/search/SearchManager;)V
    .locals 0

    invoke-static {p0}, Lcom/transsion/search/SearchManager;->k(Lcom/transsion/search/SearchManager;)V

    return-void
.end method

.method public static synthetic b(Lcom/transsion/search/SearchManager;Lcom/transsion/search/a;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/transsion/search/SearchManager;->n(Lcom/transsion/search/SearchManager;Lcom/transsion/search/a;)V

    return-void
.end method

.method public static synthetic c()Lcom/transsion/search/SearchManager;
    .locals 1

    invoke-static {}, Lcom/transsion/search/SearchManager;->e()Lcom/transsion/search/SearchManager;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic d(Lcom/transsion/search/SearchManager;)V
    .locals 0

    invoke-static {p0}, Lcom/transsion/search/SearchManager;->h(Lcom/transsion/search/SearchManager;)V

    return-void
.end method

.method private static final e()Lcom/transsion/search/SearchManager;
    .locals 1

    new-instance v0, Lcom/transsion/search/SearchManager;

    invoke-direct {v0}, Lcom/transsion/search/SearchManager;-><init>()V

    return-object v0
.end method

.method public static final synthetic f()Lkotlin/Lazy;
    .locals 1

    sget-object v0, Lcom/transsion/search/SearchManager;->g:Lkotlin/Lazy;

    return-object v0
.end method

.method private static final h(Lcom/transsion/search/SearchManager;)V
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    sget-object v2, Llg/a;->a:Llg/a$a;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "add"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v3, "VS_SM"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Llg/a$a;->f(Llg/a$a;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V

    iget v1, p0, Lcom/transsion/search/SearchManager;->d:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/transsion/search/SearchManager;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/blankj/utilcode/util/o;->j(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/transsion/search/SearchManager;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/blankj/utilcode/util/o;->j(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    :goto_0
    return-void
.end method

.method private final i(Ljava/lang/Runnable;)V
    .locals 1

    sget-object v0, Lcom/transsion/search/h;->b:Lcom/transsion/search/h$a;

    invoke-virtual {v0}, Lcom/transsion/search/h$a;->a()Lcom/transsion/search/h;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/search/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final k(Lcom/transsion/search/SearchManager;)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget v0, p0, Lcom/transsion/search/SearchManager;->d:I

    const/4 v1, 0x1

    const-string v2, ""

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/transsion/search/SearchManager;->b:Ljava/lang/String;

    invoke-virtual {v0, p0, v2}, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/transsion/search/SearchManager;->c:Ljava/lang/String;

    invoke-virtual {v0, p0, v2}, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    :goto_0
    return-void
.end method

.method private static final n(Lcom/transsion/search/SearchManager;Lcom/transsion/search/a;)V
    .locals 0

    invoke-virtual {p0}, Lcom/transsion/search/SearchManager;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/transsion/search/a;->a(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/String;)V
    .locals 4

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    iget v0, p0, Lcom/transsion/search/SearchManager;->d:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x14

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v3, :cond_3

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :cond_1

    :cond_2
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v3, :cond_3

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :cond_2

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    iget-object p1, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    :cond_4
    new-instance p1, Lcom/transsion/search/b;

    invoke-direct {p1, p0}, Lcom/transsion/search/b;-><init>(Lcom/transsion/search/SearchManager;)V

    invoke-direct {p0, p1}, Lcom/transsion/search/SearchManager;->i(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final j()V
    .locals 1

    new-instance v0, Lcom/transsion/search/e;

    invoke-direct {v0, p0}, Lcom/transsion/search/e;-><init>(Lcom/transsion/search/SearchManager;)V

    invoke-direct {p0, v0}, Lcom/transsion/search/SearchManager;->i(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final l()Ljava/util/List;
    .locals 9

    iget v0, p0, Lcom/transsion/search/SearchManager;->d:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, ""

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/transsion/search/SearchManager;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->a:Lcom/tencent/mmkv/MMKV;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/transsion/search/SearchManager;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    :goto_0
    sget-object v3, Llg/a;->a:Llg/a$a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "findSearch"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "VS_SM"

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Llg/a$a;->f(Llg/a$a;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "{}"

    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Lcom/transsion/search/SearchManager$findSearch$list$type$1;

    invoke-direct {v0}, Lcom/transsion/search/SearchManager$findSearch$list$type$1;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/blankj/utilcode/util/o;->e(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->e(Ljava/lang/Object;)V

    check-cast v0, Ljava/util/List;

    goto :goto_2

    :cond_3
    :goto_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_2
    :goto_trim_load
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x14

    if-le v1, v2, :cond_after_trim_load

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_trim_load

    :cond_after_trim_load
    iput-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    return-object v0
.end method

.method public final removeHistory(Ljava/lang/String;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_rm
    iget-object v0, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :goto_rm

    iget-object p1, p0, Lcom/transsion/search/SearchManager;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_persist

    invoke-virtual {p0}, Lcom/transsion/search/SearchManager;->j()V

    return-void

    :cond_persist
    new-instance p1, Lcom/transsion/search/b;

    invoke-direct {p1, p0}, Lcom/transsion/search/b;-><init>(Lcom/transsion/search/SearchManager;)V

    invoke-direct {p0, p1}, Lcom/transsion/search/SearchManager;->i(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final m(ILcom/transsion/search/a;)V
    .locals 1

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iput p1, p0, Lcom/transsion/search/SearchManager;->d:I

    new-instance p1, Lcom/transsion/search/c;

    invoke-direct {p1, p0, p2}, Lcom/transsion/search/c;-><init>(Lcom/transsion/search/SearchManager;Lcom/transsion/search/a;)V

    invoke-direct {p0, p1}, Lcom/transsion/search/SearchManager;->i(Ljava/lang/Runnable;)V

    return-void
.end method
