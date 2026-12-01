.class public final Lapp/patches/ui/ComposeBounceIndication;
.super Ljava/lang/Object;
.source "ComposeBounceIndication.java"

# interfaces
.implements Landroidx/compose/foundation/b0;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/ComposeBounceIndication$AnimListener;,
        Lapp/patches/ui/ComposeBounceIndication$CollectTask;,
        Lapp/patches/ui/ComposeBounceIndication$Collector;,
        Lapp/patches/ui/ComposeBounceIndication$Node;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lapp/patches/ui/ComposeBounceIndication;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lapp/patches/ui/ComposeBounceIndication;

    invoke-direct {v0}, Lapp/patches/ui/ComposeBounceIndication;-><init>()V

    sput-object v0, Lapp/patches/ui/ComposeBounceIndication;->INSTANCE:Lapp/patches/ui/ComposeBounceIndication;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clickable(Landroidx/compose/ui/f;Lkotlin/jvm/functions/Function0;)Landroidx/compose/ui/f;
    .locals 7

    move-object v0, p0

    const/4 v1, 0x0

    sget-object v2, Lapp/patches/ui/ComposeBounceIndication;->INSTANCE:Lapp/patches/ui/ComposeBounceIndication;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/ClickableKt;->a(Landroidx/compose/ui/f;Lp/i;Landroidx/compose/foundation/x;ZLjava/lang/String;Landroidx/compose/ui/semantics/f;Lkotlin/jvm/functions/Function0;)Landroidx/compose/ui/f;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public synthetic a(Lp/g;Landroidx/compose/runtime/i;I)Landroidx/compose/foundation/y;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Landroidx/compose/foundation/w;->a(Landroidx/compose/foundation/x;Lp/g;Landroidx/compose/runtime/i;I)Landroidx/compose/foundation/y;

    move-result-object p1

    return-object p1
.end method

.method public b(Lp/g;)Landroidx/compose/ui/node/f;
    .locals 1

    new-instance v0, Lapp/patches/ui/ComposeBounceIndication$Node;

    invoke-direct {v0, p1}, Lapp/patches/ui/ComposeBounceIndication$Node;-><init>(Lp/g;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method
