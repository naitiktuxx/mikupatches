.class final Lcom/miku/tc/HeaderAndDockViews$AzIndexView;
.super Landroid/view/View;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AzIndexView"
.end annotation


# static fields
.field private static final LETTERS:[Ljava/lang/String;


# instance fields
.field private lastIdx:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 29

    .line 960
    const-string v27, "Y"

    const-string v28, "Z"

    const-string v1, "\u2605"

    const-string v2, "#"

    const-string v3, "A"

    const-string v4, "B"

    const-string v5, "C"

    const-string v6, "D"

    const-string v7, "E"

    const-string v8, "F"

    const-string v9, "G"

    const-string v10, "H"

    const-string v11, "I"

    const-string v12, "J"

    const-string v13, "K"

    const-string v14, "L"

    const-string v15, "M"

    const-string v16, "N"

    const-string v17, "O"

    const-string v18, "P"

    const-string v19, "Q"

    const-string v20, "R"

    const-string v21, "S"

    const-string v22, "T"

    const-string v23, "U"

    const-string v24, "V"

    const-string v25, "W"

    const-string v26, "X"

    filled-new-array/range {v1 .. v28}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 968
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 964
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    .line 965
    const/4 v0, -0x1

    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->lastIdx:I

    .line 969
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    const v1, -0x70695e

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 970
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 971
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x1f4

    invoke-static {v1}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 972
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a80000    # 21.0f

    invoke-static {p1, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 973
    return-void
.end method

.method private jumpToLetter(Ljava/lang/String;)V
    .locals 6

    .line 1009
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getContactsList()Landroid/view/ViewGroup;

    move-result-object v0

    .line 1010
    if-nez v0, :cond_0

    return-void

    .line 1012
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getAdapter"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1013
    if-nez v1, :cond_1

    return-void

    .line 1014
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getItemCount"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1015
    if-gtz v1, :cond_2

    return-void

    .line 1017
    :cond_2
    const-string v2, "\u2605"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_4

    const-string v2, "#"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 1020
    :cond_3
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x41

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1021
    sub-int/2addr v1, v4

    int-to-float p1, p1

    const/high16 v2, 0x41c80000    # 25.0f

    div-float/2addr p1, v2

    int-to-float v2, v1

    mul-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_1

    .line 1018
    :cond_4
    :goto_0
    move p1, v3

    .line 1023
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "scrollToPosition"

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v3

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    invoke-static {v3}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1025
    :catchall_0
    move-exception p1

    :goto_2
    nop

    .line 1026
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 977
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->getWidth()I

    move-result v0

    .line 978
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->getHeight()I

    move-result v1

    .line 979
    if-lez v0, :cond_2

    if-gtz v1, :cond_0

    goto :goto_1

    .line 980
    :cond_0
    int-to-float v1, v1

    sget-object v2, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    array-length v2, v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 981
    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    .line 982
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    iget-object v4, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    .line 983
    const/4 v4, 0x0

    :goto_0
    sget-object v5, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_1

    .line 984
    int-to-float v5, v4

    add-float/2addr v5, v2

    mul-float/2addr v5, v1

    sub-float/2addr v5, v3

    .line 985
    sget-object v6, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    aget-object v6, v6, v4

    iget-object v7, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v0, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 983
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 987
    :cond_1
    return-void

    .line 979
    :cond_2
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 991
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 992
    const/4 v1, 0x1

    if-eqz v0, :cond_3

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 1001
    :cond_0
    if-eq v0, v1, :cond_2

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 1005
    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1002
    :cond_2
    :goto_0
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->lastIdx:I

    .line 1003
    return v1

    .line 993
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->getHeight()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 994
    sget-object v2, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    array-length v2, v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    sget-object v0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    array-length v0, v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 995
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->lastIdx:I

    if-eq p1, v0, :cond_4

    .line 996
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->lastIdx:I

    .line 997
    sget-object v0, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->LETTERS:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-direct {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->jumpToLetter(Ljava/lang/String;)V

    .line 999
    :cond_4
    return v1
.end method
