import os
import re

PLAY_ANYWAY_FIELD = ".field private mPlayAnywayUnlocked:Z"

MOVIE_DETAIL_METHOD = """.method public final playAnyway()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/moviedetailapi/bean/Subject;->setRestrictKid(I)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->m:Z

    iput-boolean v1, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->mPlayAnywayUnlocked:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->a:Lcom/transsnet/downloader/widget/DownloadView;

    iput-object v1, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->J:Landroidx/fragment/app/Fragment;

    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object v1

    check-cast v1, Lcn/h;

    if-eqz v1, :cond_rest

    iget-object v2, v1, Lcn/h;->h:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_restore_u

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_restore_u

    const/4 v1, 0x0

    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object v1

    check-cast v1, Lcn/h;

    :cond_restore_u
    if-eqz v1, :cond_rest

    iget-object v2, v1, Lcn/h;->u:Landroid/view/View;

    if-eqz v2, :cond_restore_v

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_restore_v
    iget-object v2, v1, Lcn/h;->v:Landroid/view/View;

    if-eqz v2, :cond_rest

    const v3, 0x106000c

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_rest
    invoke-direct {p0, v0}, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->Y1(Lcom/transsion/moviedetailapi/bean/Subject;)V

    :cond_0
    return-void
.end method
"""

STREAM_DETAIL_METHOD = """.method public final playAnyway()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/moviedetailapi/bean/Subject;->setRestrictKid(I)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->m:Z

    iput-boolean v1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->mPlayAnywayUnlocked:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->M:Lcom/transsion/videodetail/bean/VideoDetailStreamList;

    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object v1

    check-cast v1, Ljx/i;

    if-eqz v1, :cond_rest

    iget-object v2, v1, Ljx/i;->h:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_restore_v

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_restore_v

    const/4 v1, 0x0

    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object v1

    check-cast v1, Ljx/i;

    :cond_restore_v
    if-eqz v1, :cond_rest

    iget-object v2, v1, Ljx/i;->v:Landroid/view/View;

    if-eqz v2, :cond_restore_w

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_restore_w
    iget-object v2, v1, Ljx/i;->w:Landroid/view/View;

    if-eqz v2, :cond_rest

    const v3, 0x106000c

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_rest
    invoke-direct {p0, v0}, Lcom/transsion/videodetail/StreamDetailFragment;->w2(Lcom/transsion/moviedetailapi/bean/Subject;)V

    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->e1()V

    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->n2()V

    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->u2()V

    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->o1()Lcom/transsion/videodetail/VideoDetailViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/transsion/videodetail/VideoDetailViewModel;->w()Landroidx/lifecycle/LiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/videodetail/bean/VideoDetailStreamList;

    if-eqz v2, :cond_try_media

    invoke-virtual {v1}, Lcom/transsion/videodetail/VideoDetailViewModel;->x()Landroidx/lifecycle/LiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    if-eqz v3, :cond_try_media

    iput-object v2, p0, Lcom/transsion/videodetail/StreamDetailFragment;->M:Lcom/transsion/videodetail/bean/VideoDetailStreamList;

    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->e1()V

    invoke-direct {p0, v2}, Lcom/transsion/videodetail/StreamDetailFragment;->W1(Lcom/transsion/videodetail/bean/VideoDetailStreamList;)V

    goto :goto_0

    :cond_try_media
    invoke-virtual {v1}, Lcom/transsion/videodetail/VideoDetailViewModel;->x()Landroidx/lifecycle/LiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    if-eqz v1, :cond_0

    invoke-direct {p0, v1}, Lcom/transsion/videodetail/StreamDetailFragment;->g1(Lcom/transsion/videodetail/bean/VideoDetailMediaSource;)V

    :cond_0
    :goto_0
    return-void
.end method
"""


def _ensure_unlocked_field_and_guard(content: str, class_desc: str, dialog_method: str) -> str:
    if PLAY_ANYWAY_FIELD not in content:
        content = content.replace(
            "# instance fields\n",
            f"# instance fields\n{PLAY_ANYWAY_FIELD}\n\n",
            1,
        )

    guard_marker = ":cond_allow_restrict_tips"
    if guard_marker not in content:
        guard_snippet = (
            f"    iget-boolean v0, p0, {class_desc}->mPlayAnywayUnlocked:Z\n\n"
            f"    if-eqz v0, :cond_allow_restrict_tips\n\n"
            f"    return-void\n\n"
            f"    :cond_allow_restrict_tips\n"
        )
        pattern = re.compile(
            r'(\.method private final ' + re.escape(dialog_method) + r'\(Lcom/transsion/moviedetailapi/bean/Subject;\)V\n\s+\.locals \d+\n)'
        )
        content = pattern.sub(lambda m: m.group(1) + "\n" + guard_snippet, content, count=1)

    return content


def _patch_stream_g1_cached_replay(content: str) -> str:
    if ":cond_g1_done" in content:
        return content
    target = (
        "    if-ne v0, v1, :cond_1\n\n"
        "    return-void\n\n"
        "    :cond_1"
    )
    replacement = (
        "    if-ne v0, v1, :cond_1\n\n"
        "    iget-object v2, p0, Lcom/transsion/videodetail/StreamDetailFragment;->M:Lcom/transsion/videodetail/bean/VideoDetailStreamList;\n\n"
        "    if-nez v2, :cond_g1_done\n\n"
        "    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->o1()Lcom/transsion/videodetail/VideoDetailViewModel;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->w()Landroidx/lifecycle/LiveData;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n"
        "    move-result-object v2\n\n"
        "    check-cast v2, Lcom/transsion/videodetail/bean/VideoDetailStreamList;\n\n"
        "    if-eqz v2, :cond_g1_done\n\n"
        "    iput-object v2, p0, Lcom/transsion/videodetail/StreamDetailFragment;->M:Lcom/transsion/videodetail/bean/VideoDetailStreamList;\n\n"
        "    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->e1()V\n\n"
        "    invoke-direct {p0, v2}, Lcom/transsion/videodetail/StreamDetailFragment;->W1(Lcom/transsion/videodetail/bean/VideoDetailStreamList;)V\n\n"
        "    :cond_g1_done\n"
        "    return-void\n\n"
        "    :cond_1"
    )
    if target in content:
        content = content.replace(target, replacement, 1)
    return content


def _upsert_play_anyway(content: str, method_body: str) -> str:
    pattern = re.compile(r'\.method public final playAnyway\(\)V.*?\.end method\s*', re.DOTALL)
    if pattern.search(content):
        return pattern.sub(method_body, content, count=1)
    return content.rstrip() + "\n\n" + method_body


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Ensures playAnyway() handler, restriction dialog bypass after user consent,
    player container restoration, and stream playback replay are injected into
    MovieDetailFragment and StreamDetailFragment.
    """
    # 1. MovieDetailFragment
    movie_smali = os.path.join(
        decompiled_dir,
        "smali_classes6",
        "com",
        "transsion",
        "moviedetail",
        "fragment",
        "MovieDetailFragment.smali",
    )
    if os.path.exists(movie_smali):
        with open(movie_smali, "r", encoding="utf-8") as f:
            content = f.read()

        content = _ensure_unlocked_field_and_guard(
            content, "Lcom/transsion/moviedetail/fragment/MovieDetailFragment;", "l1"
        )
        content = _upsert_play_anyway(content, MOVIE_DETAIL_METHOD)
        with open(movie_smali, "w", encoding="utf-8") as f:
            f.write(content)
        if verbose:
            print("  -> Updated playAnyway() in MovieDetailFragment.smali")

    # 2. StreamDetailFragment
    stream_smali = os.path.join(
        decompiled_dir,
        "smali_classes7",
        "com",
        "transsion",
        "videodetail",
        "StreamDetailFragment.smali",
    )
    if os.path.exists(stream_smali):
        with open(stream_smali, "r", encoding="utf-8") as f:
            content = f.read()

        content = _ensure_unlocked_field_and_guard(
            content, "Lcom/transsion/videodetail/StreamDetailFragment;", "C1"
        )
        content = _patch_stream_g1_cached_replay(content)
        content = _upsert_play_anyway(content, STREAM_DETAIL_METHOD)
        with open(stream_smali, "w", encoding="utf-8") as f:
            f.write(content)
        if verbose:
            print("  -> Updated playAnyway() in StreamDetailFragment.smali")
