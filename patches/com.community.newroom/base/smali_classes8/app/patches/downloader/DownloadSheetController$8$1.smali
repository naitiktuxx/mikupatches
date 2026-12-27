.class Lapp/patches/downloader/DownloadSheetController$8$1;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/downloader/DownloadSheetController$8;


# direct methods
.method constructor <init>(Lapp/patches/downloader/DownloadSheetController$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1571
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$8$1;->this$0:Lapp/patches/downloader/DownloadSheetController$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1574
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$8$1;->this$0:Lapp/patches/downloader/DownloadSheetController$8;

    iget-wide v0, v0, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    iget-object v2, p0, Lapp/patches/downloader/DownloadSheetController$8$1;->this$0:Lapp/patches/downloader/DownloadSheetController$8;

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->access$1000(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 1575
    return-void
.end method
