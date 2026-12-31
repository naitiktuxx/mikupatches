.class Lcom/miku/tc/GestureController$UnifiedCallback$5;
.super Ljava/lang/Object;
.source "GestureController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GestureController$UnifiedCallback;->startFlingWatch(Landroid/view/ViewGroup;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

.field final synthetic val$estSpeed:[F

.field final synthetic val$gen:I

.field final synthetic val$lastNs:[J

.field final synthetic val$lastOff:[F

.field final synthetic val$releaseVy:F

.field final synthetic val$rv:Landroid/view/ViewGroup;

.field final synthetic val$sawMove:[Z

.field final synthetic val$startNs:J

.field final synthetic val$still:[I

.field final synthetic val$towardTop:Z

.field final synthetic val$watchTab:I


# direct methods
.method constructor <init>(Lcom/miku/tc/GestureController$UnifiedCallback;IILandroid/view/ViewGroup;J[J[F[Z[I[FZF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    iput p2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$gen:I

    iput p3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$watchTab:I

    iput-object p4, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$rv:Landroid/view/ViewGroup;

    iput-wide p5, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$startNs:J

    iput-object p7, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$lastNs:[J

    iput-object p8, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$lastOff:[F

    iput-object p9, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$sawMove:[Z

    iput-object p10, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$still:[I

    iput-object p11, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$estSpeed:[F

    iput-boolean p12, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$towardTop:Z

    iput p13, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$releaseVy:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 276
    iget v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$gen:I

    iget-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$fgetflingGen(Lcom/miku/tc/GestureController$UnifiedCallback;)I

    move-result v1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$fgetactivity(Lcom/miku/tc/GestureController$UnifiedCallback;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/GestureController;->readLiveTab(Landroid/app/Activity;)I

    move-result v0

    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$watchTab:I

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$rv:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 277
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 278
    iget-wide v2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$startNs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x6b49d200

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 279
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$mstopFlingWatch(Lcom/miku/tc/GestureController$UnifiedCallback;)V

    .line 280
    return-void

    .line 282
    :cond_1
    iget-object v2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$rv:Landroid/view/ViewGroup;

    invoke-static {v2}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result v2

    .line 283
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$lastNs:[J

    const/4 v4, 0x0

    aget-wide v5, v3, v4

    sub-long v5, v0, v5

    long-to-float v3, v5

    const v5, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v5

    const v5, 0x3a83126f    # 0.001f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 284
    iget-object v5, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$lastOff:[F

    aget v5, v5, v4

    sub-float v5, v2, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 285
    const/high16 v6, 0x3f000000    # 0.5f

    cmpl-float v6, v5, v6

    const/4 v7, 0x1

    if-lez v6, :cond_2

    const/high16 v6, 0x44fa0000    # 2000.0f

    cmpg-float v6, v5, v6

    if-gez v6, :cond_2

    .line 286
    iget-object v6, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$sawMove:[Z

    aput-boolean v7, v6, v4

    .line 287
    iget-object v6, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$still:[I

    aput v4, v6, v4

    .line 288
    iget-object v6, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$estSpeed:[F

    iget-object v8, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$estSpeed:[F

    aget v8, v8, v4

    const v9, 0x3f0ccccd    # 0.55f

    mul-float/2addr v8, v9

    div-float/2addr v5, v3

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v3

    add-float/2addr v8, v5

    aput v8, v6, v4

    goto :goto_0

    .line 289
    :cond_2
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$sawMove:[Z

    aget-boolean v3, v3, v4

    if-eqz v3, :cond_3

    .line 290
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$still:[I

    aget v5, v3, v4

    add-int/2addr v5, v7

    aput v5, v3, v4

    goto :goto_0

    .line 292
    :cond_3
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$estSpeed:[F

    aget v5, v3, v4

    const v6, 0x3f70a3d7    # 0.94f

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 293
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$still:[I

    aget v5, v3, v4

    add-int/2addr v5, v7

    aput v5, v3, v4

    .line 295
    :goto_0
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$lastOff:[F

    aput v2, v3, v4

    .line 296
    iget-object v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$lastNs:[J

    aput-wide v0, v3, v4

    .line 298
    iget-boolean v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$towardTop:Z

    .line 300
    iget-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$rv:Landroid/view/ViewGroup;

    .line 298
    if-eqz v0, :cond_5

    .line 299
    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v0

    if-eqz v0, :cond_7

    const/high16 v0, 0x40400000    # 3.0f

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_4

    goto :goto_1

    :cond_4
    move v7, v4

    goto :goto_1

    .line 300
    :cond_5
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_1

    :cond_6
    move v7, v4

    .line 301
    :cond_7
    :goto_1
    if-eqz v7, :cond_a

    .line 302
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$estSpeed:[F

    aget v0, v0, v4

    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$releaseVy:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 303
    iget-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$mstopFlingWatch(Lcom/miku/tc/GestureController$UnifiedCallback;)V

    .line 304
    const/high16 v1, 0x43a00000    # 320.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_9

    .line 305
    iget-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    iget-object v2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$rv:Landroid/view/ViewGroup;

    iget-boolean v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$towardTop:Z

    if-eqz v3, :cond_8

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_8
    const/high16 v3, -0x40800000    # -1.0f

    :goto_2
    invoke-static {v1, v2, v3, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$mstartMomentumOvershoot(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;FF)V

    .line 307
    :cond_9
    return-void

    .line 309
    :cond_a
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$still:[I

    aget v0, v0, v4

    const/16 v1, 0x18

    if-lt v0, v1, :cond_b

    .line 310
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$mstopFlingWatch(Lcom/miku/tc/GestureController$UnifiedCallback;)V

    .line 311
    return-void

    .line 313
    :cond_b
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$5;->val$rv:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 314
    return-void

    .line 276
    :cond_c
    :goto_3
    return-void
.end method
