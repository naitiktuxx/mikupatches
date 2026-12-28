.class Lapp/patches/ui/MikuUpdateHelper$1;
.super Ljava/lang/Object;
.source "MikuUpdateHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MikuUpdateHelper;->checkForUpdateAsync(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$cachedEtag:Ljava/lang/String;

.field final synthetic val$localCode:J

.field final synthetic val$localVer:Ljava/lang/String;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;JLandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    iput-object p2, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$cachedEtag:Ljava/lang/String;

    iput-object p3, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$sp:Landroid/content/SharedPreferences;

    iput-wide p4, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localCode:J

    iput-object p6, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 302
    const-string v0, "installed="

    const-string v1, "<unknown>"

    const-string v2, ""

    .line 303
    nop

    .line 304
    nop

    .line 305
    nop

    .line 308
    const/4 v3, 0x0

    :try_start_0
    const-string v4, "https://github.com/naitiktuxx/miku-release/releases/latest"

    iget-object v5, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    invoke-static {v4, v5}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smtryFetchRedirectTag(Ljava/lang/String;Ljava/lang/String;)Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object v4

    .line 309
    iget-boolean v5, v4, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->success:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 310
    nop

    .line 311
    iget-object v5, v4, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    invoke-static {v5, v2}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smisCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 312
    iget-object v5, v4, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    .line 313
    iget-object v4, v4, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->tag:Ljava/lang/String;

    .line 314
    const-string v7, "redirect"

    move v8, v6

    goto :goto_0

    .line 311
    :cond_0
    move-object v4, v2

    move-object v5, v4

    move-object v7, v5

    move v8, v6

    goto :goto_0

    .line 309
    :cond_1
    move-object v4, v2

    move-object v5, v4

    move-object v7, v5

    move v8, v3

    .line 318
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://raw.githubusercontent.com/naitiktuxx/miku-release/metadata/latest.json?t="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    invoke-static {v9, v10, v2, v3}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smtryFetchJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object v9

    .line 319
    iget-boolean v10, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->success:Z

    if-eqz v10, :cond_3

    .line 320
    nop

    .line 321
    iget-object v8, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    invoke-static {v8, v5}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smisCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 322
    iget-object v5, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    .line 323
    iget-object v4, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->tag:Ljava/lang/String;

    .line 324
    const-string v7, "metadata"

    move v8, v6

    goto :goto_1

    .line 321
    :cond_2
    move v8, v6

    .line 328
    :cond_3
    :goto_1
    const-string v9, "https://api.github.com/repos/naitiktuxx/miku-release/releases/latest"

    iget-object v10, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    iget-object v11, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$cachedEtag:Ljava/lang/String;

    invoke-static {v9, v10, v11, v6}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smtryFetchJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    move-result-object v9

    .line 329
    iget-boolean v10, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->notModified:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v11, "remote_tag"

    const-string v12, "remote_ver"

    if-eqz v10, :cond_5

    .line 330
    :try_start_1
    iget-object v9, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v9, v12, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lapp/patches/ui/MikuUpdateHelper;->normalizeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 331
    iget-object v10, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v10, v11, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 332
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_8

    .line 333
    nop

    .line 334
    invoke-static {v9, v5}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smisCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 335
    nop

    .line 336
    nop

    .line 337
    const-string v7, "api-304-cache"

    move v8, v6

    move-object v5, v9

    move-object v4, v10

    goto :goto_2

    .line 334
    :cond_4
    move v8, v6

    goto :goto_2

    .line 340
    :cond_5
    iget-boolean v10, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->success:Z

    if-eqz v10, :cond_8

    .line 341
    nop

    .line 342
    iget-object v8, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    invoke-static {v8, v5}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smisCandidateBetter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 343
    iget-object v5, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    .line 344
    iget-object v4, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->tag:Ljava/lang/String;

    .line 345
    const-string v7, "api"

    .line 347
    :cond_6
    iget-object v8, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->etag:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    .line 348
    iget-object v8, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v10, "etag"

    iget-object v9, v9, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->etag:Ljava/lang/String;

    invoke-interface {v8, v10, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 352
    :cond_7
    move v8, v6

    goto :goto_3

    .line 340
    :cond_8
    :goto_2
    nop

    .line 352
    :goto_3
    if-eqz v8, :cond_c

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    .line 353
    invoke-static {v6}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionCheckSucceeded(Z)V

    .line 354
    invoke-static {v5}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionRemoteVer(Ljava/lang/String;)V

    .line 355
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "v"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_9
    invoke-static {v4}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionRemoteTag(Ljava/lang/String;)V

    .line 356
    iget-object v4, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 357
    invoke-interface {v4, v12, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfgetsSessionRemoteTag()Ljava/lang/String;

    move-result-object v6

    .line 358
    invoke-interface {v4, v11, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "last_check_ms"

    .line 359
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-interface {v4, v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "cached_local_ver"

    iget-object v8, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    .line 360
    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "cached_local_code"

    iget-wide v8, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localCode:J

    .line 361
    invoke-interface {v4, v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 362
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 364
    iget-object v4, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    invoke-static {v5, v4}, Lapp/patches/ui/MikuUpdateHelper;->isNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 365
    iget-object v6, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    move-object v6, v1

    goto :goto_4

    :cond_a
    iget-object v6, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    .line 368
    :goto_4
    if-eqz v4, :cond_b

    const-string v4, "UPDATE_AVAILABLE"

    goto :goto_5

    :cond_b
    const-string v4, "UP_TO_DATE"

    :goto_5
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " latest="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " source="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " result="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 365
    invoke-static {v4}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smsafeLog(Ljava/lang/String;)V

    .line 369
    goto :goto_7

    .line 370
    :cond_c
    invoke-static {v3}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionCheckSucceeded(Z)V

    .line 371
    invoke-static {v2}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionRemoteVer(Ljava/lang/String;)V

    .line 372
    invoke-static {v2}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionRemoteTag(Ljava/lang/String;)V

    .line 373
    iget-object v4, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    move-object v4, v1

    goto :goto_6

    :cond_d
    iget-object v4, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " latest=<none> result=OFFLINE_OR_ERROR"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smsafeLog(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 383
    :goto_7
    invoke-static {v3}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsInFlight(Z)V

    .line 384
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/MikuUpdateHelper$1$1;

    invoke-direct {v1, p0}, Lapp/patches/ui/MikuUpdateHelper$1$1;-><init>(Lapp/patches/ui/MikuUpdateHelper$1;)V

    goto :goto_9

    .line 376
    :catchall_0
    move-exception v4

    .line 377
    :try_start_2
    invoke-static {v3}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionCheckSucceeded(Z)V

    .line 378
    invoke-static {v2}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionRemoteVer(Ljava/lang/String;)V

    .line 379
    invoke-static {v2}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsSessionRemoteTag(Ljava/lang/String;)V

    .line 380
    iget-object v2, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_8

    :cond_e
    iget-object v1, p0, Lapp/patches/ui/MikuUpdateHelper$1;->val$localVer:Ljava/lang/String;

    .line 381
    :goto_8
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " latest=<none> result=ERROR("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 380
    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$smsafeLog(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 383
    invoke-static {v3}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsInFlight(Z)V

    .line 384
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/MikuUpdateHelper$1$1;

    invoke-direct {v1, p0}, Lapp/patches/ui/MikuUpdateHelper$1$1;-><init>(Lapp/patches/ui/MikuUpdateHelper$1;)V

    :goto_9
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 390
    nop

    .line 391
    return-void

    .line 383
    :catchall_1
    move-exception v0

    invoke-static {v3}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfputsInFlight(Z)V

    .line 384
    invoke-static {}, Lapp/patches/ui/MikuUpdateHelper;->-$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lapp/patches/ui/MikuUpdateHelper$1$1;

    invoke-direct {v2, p0}, Lapp/patches/ui/MikuUpdateHelper$1$1;-><init>(Lapp/patches/ui/MikuUpdateHelper$1;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 390
    throw v0
.end method
