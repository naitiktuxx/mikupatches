import base64
import os
import re
import shutil

# Minimal valid binary stubs to shrink unused res/ entries by ~99.9% while preserving
# public.xml and R$* resource IDs for AAPT/Apktool compilation and runtime safety.
_PNG_1X1 = (
    b"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x01\x00\x00\x00\x01"
    b"\x08\x06\x00\x00\x00\x1f\x15\xc4\x89\x00\x00\x00\x0bIDATx\xdac`\x00"
    b"\x02\x00\x00\x05\x00\x01\xe9\xfa\xdc\xd8\x00\x00\x00\x00IEND\xaeB`\x82"
)

# Valid 3x3 RGBA 9-patch PNG with 1px black (#FF000000) stretch markers at (1,0) and (0,1).
_NINE_PATCH_3X3 = (
    b"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x03\x00\x00\x00\x03"
    b"\x08\x06\x00\x00\x00V(\xb5\xbf\x00\x00\x00\x11IDATx\xdac`\x80\x80\xff"
    b"\x0c\xe8\x0c\x14\x00\x004\xf2\x01\xff4\xf3\xc1\x07\x00\x00\x00\x00IEND\xaeB`\x82"
)

_WEBP_1X1 = base64.b64decode(
    b"UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAADABAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
)

_JPG_1X1 = base64.b64decode(
    b"/9j/4AAQSkZJRgABAQAASABIAAD/4QBMRXhpZgAATU0AKgAAAAgAAYdpAAQAAAABAAAAGgAAAAAAA6ABAAMAAAABAAEAAKACAAQAAAABAAAAAaADAAQAAAABAAAAAQAAAAD/7QA4UGhvdG9zaG9wIDMuMAA4QklNBAQAAAAAAAA4QklNBCUAAAAAABDUHYzZjwCyBOmACZjs+EJ+/8AAEQgAAQABAwEiAAIRAQMRAf/EAB8AAAEFAQEBAQEBAAAAAAAAAAABAgMEBQYHCAkKC//EALUQAAIBAwMCBAMFBQQEAAABfQECAwAEEQUSITFBBhNRYQcicRQygZGhCCNCscEVUtHwJDNicoIJChYXGBkaJSYnKCkqNDU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6g4SFhoeIiYqSk5SVlpeYmZqio6Slpqeoqaqys7S1tre4ubrCw8TFxsfIycrS09TV1tfY2drh4uPk5ebn6Onq8fLz9PX29/j5+v/EAB8BAAMBAQEBAQEBAQEAAAAAAAABAgMEBQYHCAkKC//EALURAAIBAgQEAwQHBQQEAAECdwABAgMRBAUhMQYSQVEHYXETIjKBCBRCkaGxwQkjM1LwFWJy0QoWJDThJfEXGBkaJicoKSo1Njc4OTpDREVGR0hJSlNUVVZXWFlaY2RlZmdoaWpzdHV2d3h5eoKDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uLj5OXm5+jp6vLz9PX29/j5+v/bAEMAAgICAgICAwICAwUDAwMFBgUFBQUGCAYGBgYGCAoICAgICAgKCgoKCgoKCgwMDAwMDA4ODg4ODw8PDw8PDw8PD//bAEMBAgICBAQEBwQEBxALCQsQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEP/dAAQAAf/aAAwDAQACEQMRAD8A/fyiiigD/9k="
)

_JS_STUB = b"// stripped\n"

# Dead assets (modder leftovers, offline Trending/Room/Post preloaders, unused Lottie/fonts, ad SDKs)
_DEAD_ASSET_PATHS = [
    # Existing modder watermarks & dead ad/H5 bundles
    "assets/mini_offline",
    "assets/elamods.png",
    "assets/Modder_Hub_Title",
    "assets/Modder_Hub_Msg",
    "assets/El_a credit.xml",
    "assets/push",
    "assets/test_h5_ad.html",
    "assets/ShellJSBridge",
    "assets/injectjavascript",
    "assets/image/posts",
    # Leftover modder social/brand images (0 Smali refs)
    "assets/logo_icon.png",
    "assets/logo.png",
    "assets/icon.png",
    "assets/telegram_icon.png",
    "assets/youtube_icon.png",
    "assets/instagram_icon.png",
    "assets/mini_add_screen_default_logo.webp",
    # Dead Trending/Room/Post offline preload bundles (try/catch-wrapped in loaders)
    "assets/image/operating",
    "assets/main_operating.json",
    "assets/image/rooms",
    "assets/room_recommend.json",
    "assets/room_top_tab.json",
    "assets/post_list.json",
    # Unused Lottie animations, fonts, scripts, and ad/IAP configs
    "assets/immersion_video_guide_swipe_more.json",
    "assets/post_video_res_playing.json",
    "assets/video_land_double_click_forward.json",
    "assets/video_land_double_click_backward.json",
    "assets/loading.json",
    "assets/google_sans.ttf",
    "assets/font.ttf",
    "assets/mbridge_download_dialog_view.xml",
    "assets/rv_binddatas.xml",
    "assets/hisavana_ab_data.json",
    "assets/hisavana_rsa_public_key.pem",
    "assets/ads.txt",
    "assets/skulist.json",
    "assets/watch_info.js",
    "assets/license.crt",
    "assets/builddatas.json",
]

# Unused build/doc/proto/modder metadata bundled in unknown/ (preserves OkHttp publicsuffixes, Kotlin builtins, services)
_DEAD_UNKNOWN_PATHS = [
    "unknown/E_l_a_Mods.xml",
    "unknown/images/ant_logo_large.gif",
    "unknown/org/apache/tools/ant",
    "unknown/META-INF/CHANGES",
    "unknown/META-INF/README.md",
    "unknown/META-INF/COPYRIGHT",
    "unknown/META-INF/androidx/room/room-common/LICENSE.txt",
    "unknown/META-INF/androidx/annotation/annotation/LICENSE.txt",
    "unknown/google/protobuf",
    "unknown/google/logging",
    "unknown/firebase/perf",
    "unknown/messaging_event.proto",
    "unknown/com/google/android/search/verification/client/c.java",
]

# Active Miku UI, branding, placeholders, notifications, and error states that must NEVER be stubbed
_PROTECTED_RES_STEMS = {
    "ic_me_tv_download_web_link",
    "movie_detail_player",
    "ic_tag_movie",
    "icon_white_back",
    "ic_arrow_down",
    "ic_update_app",
    "base_back_black",
    "ic_no_content",
    "ic_no_network",
    "ic_no_error",
    "ic_no_net_new",
    "bg_network_view",
    "no_wifi_tip",
    "no_wifi_tip_big",
    "ic_download_allow_access",
    "ic_list_cover",
    "ic_tab_home_active",
    "ic_tab_downloads_active",
    "ic_tab_me_active",
    "launch_tips",
    "launch_logo",
    "ic_home_mb_logo",
    "logo_about_us",
    "ic_notification_logo",
    "player_ic_notification_icon",
    "player_ic_push_small_logo",
    "tpush_notify_icon",
    "push_small_logo",
    "ic_img_placeholder",
    "home_ic_default_res",
    "ic_default_cover",
    "ic_default_push",
    "ic_default_video",
    "short_tv_ic_default_video",
    "logo_moviebox_ad",
    "ic_forground_logo",
    "ic_banner_play",
    "short_tv_ic_banner_play",
    "movie_detail_gradient_play",
    "cover_widget_42",
    "cover_widget_22",
    "bg_img_widget_small",
}

_DEAD_RES_PATTERN = re.compile(
    r"^(?:"
    # VIP / Member / Payment / Fission / Treasure Wheel / Rewards
    r"bg_member_|member_|treasure_|p_v2_|ic_monthly_|ic_purchased_|bg_rewards_|"
    r"bg_premium_|ic_premium_|payment_|bg_one_click|bg_zero_treasure|btn_claim_|"
    r"ic_redeem_|icon_member_|bg_basic_member_|bg_pro_member_|ic_rc_header_bg|"
    r"ic_floating_state_|loading_green_|loading_2_red|loading_1_whit|loading_3_gray|"
    r"ic_no_content_dark|ic_member_|img_member_|bg_vip_|ic_points_bg|fission_|lottery_|"
    # Ad SDKs (Mintegral, Hisavana, ByteDance/Pangle, Vungle, OMID, Places)
    r"mbridge_|hisavana_|ssp_|tt_|ad_finger_|ad_hs_|ad_ssp_|ad_ic_avatar|"
    r"omid_|omsdk_|bidding_|vungle_|applovin_|bigo_|places_powered_by_google_|"
    # Transfer / Wi-Fi Direct
    r"transfer_|ic_transfer_|ic_loading_transfer|img_download_transfer_|"
    r"image_transfer_tips_|ic_no_permission$|"
    # Community / Rooms / Comments / UGC / Publishing
    r"ic_room_|icon_room_|bg_trending_room_|icon_comment_empty|ic_tab_big_community|"
    r"ic_default_audio|profile_staff_avatar_empty|more$|ugc_imm_video_|"
    r"post_audio_scroll_table|post_video_play$|"
    # Study Mode (Kids) / Interests / Courses
    r"bg_kids_dialog_|ic_kids_avatar|ic_kid_mode_tips|home_img_preferences_|"
    r"login_interest_|ic_preferences_|ic_default_avatar|ic_user_avatar|ic_my_course_add|"
    # QR Scanner & Update Dialogs
    r"bg_device_management_scan_illustration|zxing_beep|icon_update_top|"
    r"icon_update_sdk_default|app_icon_upgrade_host_app_hint|"
    # Disabled Push Notification SDK UI
    r"ic_notice_permission_tips|notification_placeholder|img_toolbar_notification_bg|"
    r"ic_notification_permission_tips|ic_notification_search|ic_notification_setting|"
    r"ic_notification_top_10|tpush_|music_notification_|player_music_notification_|"
    # MiniApp / NovelHub
    r"mini_open_app_bg|mini_ic_|mini_icon_|drawable_app_icon_place_holder|"
    # ShortTV dead UI
    r"short_tv_ic_no_error|short_tv_ic_no_content|short_tv_ic_no_network|"
    r"short_tv_icon_error_no_network|short_tv_download|ic_short_tv_download|"
    r"short_tv_ic_favorite|short_tv_favorite|post_detail_short_tv_favorite|"
    r"short_tv_ic_rank_|short_tv_ic_latest|short_tv_ic_hottest|short_tv_ic_like|"
    r"short_tv_pause|short_tv_bg_appointment_corner|short_tv_ic_download_ad|"
    r"ic_short_tv_ad|ic_download_short_tv_ad|short_tv_ic_playing|post_detail_short_tv_playing|"
    # Widget guides & Sports tab/widgets
    r"bg_widget_guide_|widget_add_guide|img_widget_subject_default_|"
    r"bg_football_|bg_basketball_|bg_cricket_|bg_default_layer2|ic_match_push|"
    r"ic_search_cup|ic_match_default|"
    # Unused MovieBox UI elements, tutorial hints, and test fixtures
    r"test_movie|bg_op_filter_all|bg_op_filter_kids|bg_user_profile_top_bg|"
    r"sr_icon_normal|ic_tab_music_|ic_tab_novel_|ic_tab_short_tv_|bottom_tab_ic_group_|"
    r"movie_detail_icon_whatapp|finger_swipe_right|ic_video_double_click_guide_|"
    r"img_bottom_angle_gradient_bg"
    r")"
)

_STUB_EXTENSIONS = (".9.png", ".png", ".webp", ".jpg", ".jpeg", ".js", ".ogg")


def _dir_or_file_size(path):
    """Return total byte size of a file or directory tree."""
    if os.path.isfile(path):
        return os.path.getsize(path)
    total = 0
    for root, _, files in os.walk(path):
        for fname in files:
            fpath = os.path.join(root, fname)
            if os.path.isfile(fpath):
                total += os.path.getsize(fpath)
    return total


def _remove_path(full_path):
    """Delete a file or directory if it exists and return (removed_count, bytes_freed)."""
    if not os.path.exists(full_path):
        return 0, 0
    freed = _dir_or_file_size(full_path)
    if os.path.isdir(full_path):
        shutil.rmtree(full_path)
    else:
        os.remove(full_path)
    return 1, freed


def _collect_protected_overlay_paths(app_profile):
    """Collect relative paths from patches/<pkg>/base so Miku overlays are never clobbered."""
    protected = set()
    profile_dir = getattr(app_profile, "profile_dir", None) if app_profile else None
    if not profile_dir:
        return protected
    base_dir = os.path.join(profile_dir, "base")
    if not os.path.isdir(base_dir):
        return protected
    for root, _, files in os.walk(base_dir):
        for fname in files:
            if fname.startswith("."):
                continue
            rel = os.path.relpath(os.path.join(root, fname), base_dir)
            protected.add(rel.replace(os.sep, "/"))
    return protected


def _stub_bytes_for_filename(filename):
    """Return minimal format-valid stub bytes for a given resource filename."""
    lower = filename.lower()
    if lower.endswith(".9.png"):
        return _NINE_PATCH_3X3
    if lower.endswith(".png"):
        return _PNG_1X1
    if lower.endswith(".webp"):
        return _WEBP_1X1
    if lower.endswith((".jpg", ".jpeg")):
        return _JPG_1X1
    if lower.endswith(".js"):
        return _JS_STUB
    if lower.endswith(".ogg"):
        return b""
    return None


def _stub_unused_res_files(decompiled_dir, protected_rel_paths, verbose=False):
    """Stub unused MovieBox placeholders, logos, and dead UI assets in res/ in-place."""
    res_dir = os.path.join(decompiled_dir, "res")
    if not os.path.isdir(res_dir):
        return 0, 0

    stubbed_count = 0
    saved_bytes = 0

    for root, _, files in os.walk(res_dir):
        dir_name = os.path.basename(root)
        if not dir_name.startswith(("drawable", "mipmap", "raw")):
            continue

        for fname in sorted(files):
            if not fname.lower().endswith(_STUB_EXTENSIONS):
                continue

            full_path = os.path.join(root, fname)
            rel_path = os.path.relpath(full_path, decompiled_dir).replace(os.sep, "/")
            if rel_path in protected_rel_paths:
                continue

            stem = fname[:-6] if fname.lower().endswith(".9.png") else os.path.splitext(fname)[0]
            if stem in _PROTECTED_RES_STEMS or not _DEAD_RES_PATTERN.search(stem):
                continue

            stub_data = _stub_bytes_for_filename(fname)
            if stub_data is None:
                continue

            orig_size = os.path.getsize(full_path)
            if orig_size <= len(stub_data):
                continue

            with open(full_path, "wb") as fh:
                fh.write(stub_data)

            stubbed_count += 1
            saved_bytes += orig_size - len(stub_data)
            if verbose:
                print(f"    Stubbed {rel_path} ({orig_size} -> {len(stub_data)} B)")

    return stubbed_count, saved_bytes


# Dead native libraries belonging to disabled Ad (Pangle/ByteDance) and Crashlytics/APM SDKs.
# Every loader for these libraries wraps System.loadLibrary in try/catch.
_DEAD_NATIVE_LIBS = (
    "El-a Mo-ds.so",
    "libpglarmor.so",
    "libbuffer_pgl.so",
    "libtobEmbedPagEncrypt.so",
    "libnms.so",
    "libapminsighta.so",
    "libapminsightb.so",
    "libcrashlytics.so",
    "libcrashlytics-common.so",
    "libcrashlytics-handler.so",
    "libcrashlytics-trampoline.so",
)


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Strips modder watermarks, dead ad-armor/APM native libraries, unused MovieBox assets,
    dead preloads, unused metadata, and stubs dead MovieBox logos, placeholders, and
    disabled UI resources in-place.
    Architecture-specific native library isolation (arm64-v8a vs armeabi-v7a) is handled
    automatically during APKM packaging.
    """
    total_removed = 0
    total_bytes_freed = 0

    # 1. Strip modder watermark dummy library and dead ad/telemetry native libs
    lib_root = os.path.join(decompiled_dir, "lib")
    if os.path.isdir(lib_root):
        for arch in sorted(os.listdir(lib_root)):
            arch_dir = os.path.join(lib_root, arch)
            if not os.path.isdir(arch_dir):
                continue
            for lib_name in _DEAD_NATIVE_LIBS:
                cnt, freed = _remove_path(os.path.join(arch_dir, lib_name))
                if cnt > 0:
                    total_removed += cnt
                    total_bytes_freed += freed
                    if verbose:
                        print(f"    Removed {os.path.join('lib', arch, lib_name)} ({freed / 1024:.1f} KB)")

    # 2. Strip dead assets/ bundles and unknown/ metadata
    for rel_path in _DEAD_ASSET_PATHS + _DEAD_UNKNOWN_PATHS:
        cnt, freed = _remove_path(os.path.join(decompiled_dir, rel_path))
        if cnt > 0:
            total_removed += cnt
            total_bytes_freed += freed
            if verbose:
                print(f"    Removed {rel_path} ({freed / 1024:.1f} KB)")

    # 3. Stub unused MovieBox placeholders, logos, and dead UI resources in res/
    protected_paths = _collect_protected_overlay_paths(app_profile)
    stubbed_count, stub_saved = _stub_unused_res_files(
        decompiled_dir, protected_paths, verbose=verbose
    )
    total_bytes_freed += stub_saved

    if total_removed > 0 or stubbed_count > 0:
        mb = total_bytes_freed / (1024 * 1024)
        print(
            f"  -> Stripped {total_removed} dead asset/metadata paths & "
            f"stubbed {stubbed_count} unused MovieBox UI/placeholder resources ({mb:.2f} MiB saved)"
        )
