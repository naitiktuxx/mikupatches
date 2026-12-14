import os
import re


def _replace_method_body(content, signature, new_body_lines):
    """Replace the body of a Smali method matching `signature` idempotently."""
    pattern = re.compile(
        rf"^(\.method [^\r\n]*{re.escape(signature)}\r?\n)(.*?)^(?=\.end method)",
        re.MULTILINE | re.DOTALL,
    )
    match = pattern.search(content)
    if not match:
        return content, False

    replacement_body = "\n".join(new_body_lines) + "\n"
    if match.group(2) == replacement_body:
        return content, False

    updated = content[: match.start(2)] + replacement_body + content[match.end(2) :]
    return updated, True


def _clean_manifest(decompiled_dir):
    """Remove unused Tinker hotfix stubs, dead TranPay activities, and disabled ad/QR entries."""
    manifest_path = os.path.join(decompiled_dir, "AndroidManifest.xml")
    if not os.path.isfile(manifest_path):
        return 0

    with open(manifest_path, "r", encoding="utf-8", errors="ignore") as f:
        content = f.read()

    patterns = [
        r'^[ \t]*<service [^\r\n]*android:name="com\.tencent\.tinker\.lib\.service\.TinkerPatchService\$InnerService"[^\r\n]*/>\r?\n?',
        r'^[ \t]*<activity [^\r\n]*android:name="com\.tencent\.tinker\.loader\.hotplug\.ActivityStubs\$[^"]+"[^\r\n]*/>\r?\n?',
        r'^[ \t]*<activity [^\r\n]*android:name="com\.tn\.tranpay\.activity\.[^"]+"[^\r\n]*/>\r?\n?',
        r'^[ \t]*<activity [^\r\n]*android:name="com\.mbridge\.msdk\.(?:new)?reward\.player\.MBRewardVideoActivity"[^\r\n]*/>\r?\n?',
        r'^[ \t]*<activity [^\r\n]*android:name="com\.journeyapps\.barcodescanner\.CaptureActivity"[^\r\n]*/>\r?\n?',
    ]

    removed = 0
    new_content = content
    for pat in patterns:
        new_content, cnt = re.subn(pat, "", new_content, flags=re.MULTILINE)
        removed += cnt

    if removed > 0:
        with open(manifest_path, "w", encoding="utf-8") as f:
            f.write(new_content)
    return removed


def _disable_tinker_hotfix(decompiled_dir):
    """Neutralize Tinker hotfix initialization and download triggers without breaking TinkerApplication."""
    changed = 0

    app_like_path = os.path.join(
        decompiled_dir, "smali_classes6", "com", "transsion", "subroom", "app", "SubRoomAppLike.smali"
    )
    if os.path.isfile(app_like_path):
        with open(app_like_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()
        content, did = _replace_method_body(
            content,
            "applyHotfixConfig()V",
            ["    .locals 0", "", "    return-void"],
        )
        if did:
            with open(app_like_path, "w", encoding="utf-8") as f:
                f.write(content)
            changed += 1

    hotfix_helper_path = os.path.join(decompiled_dir, "smali_classes7", "nu", "h.smali")
    if os.path.isfile(hotfix_helper_path):
        with open(hotfix_helper_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()
        file_changed = False
        for sig in (
            "k(Landroid/content/Context;J)V",
            "t(Landroid/content/Context;Lou/c;)V",
            "u(Lcom/tencent/tinker/entry/ApplicationLike;)V",
        ):
            content, did = _replace_method_body(
                content, sig, ["    .locals 0", "", "    return-void"]
            )
            file_changed = file_changed or did
        if file_changed:
            with open(hotfix_helper_path, "w", encoding="utf-8") as f:
                f.write(content)
            changed += 1

    return changed


def _disable_paynicorn_init(decompiled_dir):
    """Prevent Paynicorn / TranPay SDK initialization on cold startup."""
    payment_mgr_path = os.path.join(
        decompiled_dir, "smali_classes6", "com", "transsion", "payment", "lib", "f.smali"
    )
    if not os.path.isfile(payment_mgr_path):
        return 0

    with open(payment_mgr_path, "r", encoding="utf-8", errors="ignore") as f:
        content = f.read()

    content, did = _replace_method_body(
        content, "g()V", ["    .locals 0", "", "    return-void"]
    )
    if did:
        with open(payment_mgr_path, "w", encoding="utf-8") as f:
            f.write(content)
        return 1
    return 0


def _neutralize_telephony_fingerprinting(decompiled_dir):
    """Remove TelephonyManager subscriber/IMEI/cell-location fingerprinting and reflection calls."""
    changed = 0

    device_utils_path = os.path.join(
        decompiled_dir, "smali", "com", "transsion", "api", "gateway", "utils", "DeviceUtils.smali"
    )
    if os.path.isfile(device_utils_path):
        with open(device_utils_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()
        file_changed = False
        for sig, body in (
            ("getIMEI(I)Ljava/lang/String;", ["    .locals 0", "", '    const-string p0, ""', "", "    return-object p0"]),
            (
                "getIMSI()Ljava/lang/String;",
                [
                    "    .locals 1",
                    "",
                    "    invoke-static {}, Lcom/transsion/api/gateway/utils/DeviceUtils;->getSimOperator()Ljava/lang/String;",
                    "",
                    "    move-result-object v0",
                    "",
                    "    return-object v0",
                ],
            ),
            ("getIMSI(I)Ljava/lang/String;", ["    .locals 0", "", '    const-string p0, ""', "", "    return-object p0"]),
        ):
            content, did = _replace_method_body(content, sig, body)
            file_changed = file_changed or did
        if file_changed:
            with open(device_utils_path, "w", encoding="utf-8") as f:
                f.write(content)
            changed += 1

    cloud_init_path = os.path.join(decompiled_dir, "smali", "i7", "a.smali")
    if os.path.isfile(cloud_init_path):
        with open(cloud_init_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()
        new_content, cnt = re.subn(
            r"^[ \t]*invoke-virtual \{v1\}, Landroid/telephony/TelephonyManager;->getSubscriberId\(\)Ljava/lang/String;\r?\n\r?\n[ \t]*move-result-object v0",
            '    const-string v0, ""',
            content,
            flags=re.MULTILINE,
        )
        if cnt > 0:
            with open(cloud_init_path, "w", encoding="utf-8") as f:
                f.write(new_content)
            changed += 1

    cloud_device_util_path = os.path.join(
        decompiled_dir, "smali", "com", "cloud", "sdk", "commonutil", "util", "DeviceUtil.smali"
    )
    if os.path.isfile(cloud_device_util_path):
        with open(cloud_device_util_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()
        new_content, cnt = re.subn(
            r"^[ \t]*invoke-virtual \{v1\}, Landroid/telephony/TelephonyManager;->getCellLocation\(\)Landroid/telephony/CellLocation;\r?\n\r?\n[ \t]*move-result-object v2",
            "    const/4 v2, 0x0",
            content,
            flags=re.MULTILINE,
        )
        if cnt > 0:
            with open(cloud_device_util_path, "w", encoding="utf-8") as f:
                f.write(new_content)
            changed += 1

    return changed


def _replace_baidu_connectivity_check(decompiled_dir):
    """Replace www.baidu.com default connectivity probes and dead ad test URLs."""
    rel_targets = [
        (os.path.join("smali_classes2", "com", "blankj", "utilcode", "util", "NetworkUtils.smali"), '"www.baidu.com"', '"dns.google"'),
        (os.path.join("smali_classes3", "com", "cloud", "tmc", "miniutils", "util", "NetworkUtils.smali"), '"www.baidu.com"', '"dns.google"'),
        (os.path.join("smali_classes5", "com", "transsion", "ad", "test", "ad_example", "TestAdH5Activity.smali"), '"https://www.baidu.com"', '"about:blank"'),
        (os.path.join("smali_classes5", "com", "transsion", "ad", "test", "ad_example", "TestAdH5V1Activity.smali"), '"https://www.baidu.com"', '"about:blank"'),
    ]
    changed = 0
    for rel_path, old_str, new_str in rel_targets:
        full_path = os.path.join(decompiled_dir, rel_path)
        if not os.path.isfile(full_path):
            continue
        with open(full_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()
        if old_str not in content:
            continue
        with open(full_path, "w", encoding="utf-8") as f:
            f.write(content.replace(old_str, new_str))
        changed += 1
    return changed


_DEXLOADER_BIN_PATCHES = {
    "arm64-v8a": [
        # com.facebook.ads.A.b(Activity, boolean, String)V -> ret
        (0x46078, bytes.fromhex("fd7bbaa9fc6f01a9"), bytes.fromhex("c0035fd6")),
        # com.facebook.ads.A.c(Activity)V -> ret
        (0x4a904, bytes.fromhex("ff0302d1fd7b04a9"), bytes.fromhex("c0035fd6")),
        # com.facebook.ads.A.d()JSONObject -> mov x0, xzr; ret (returns null)
        (0x4ab14, bytes.fromhex("ffc304d1fd7b0da9"), bytes.fromhex("e0031faac0035fd6")),
        # com.facebook.ads.A.e(Activity, JSONObject)V -> ret
        (0x4b828, bytes.fromhex("ffc302d1fd7b06a9"), bytes.fromhex("c0035fd6")),
    ],
    "armeabi-v7a": [
        # Thumb-2: com.facebook.ads.A.b -> bx lr; nop
        (0x23f88, bytes.fromhex("f0b503af2de9000f"), bytes.fromhex("704700bf")),
        # Thumb-2: com.facebook.ads.A.c -> bx lr; nop
        (0x270e4, bytes.fromhex("f0b503af2de9000b"), bytes.fromhex("704700bf")),
        # Thumb-2: com.facebook.ads.A.d -> movs r0, #0; bx lr (returns null)
        (0x27264, bytes.fromhex("f0b503af2de9000f"), bytes.fromhex("00207047")),
        # Thumb-2: com.facebook.ads.A.e -> bx lr; nop
        (0x27c24, bytes.fromhex("f0b503af2de9000f"), bytes.fromhex("704700bf")),
    ],
}

_DEXLOADER_WIPE_URLS = (
    b"https://raw.githubusercontent.net/abpremiumapps/MovieBox-v2/refs/heads/main/MovieBox",
    b"https://google.com",
)


def _patch_dexloader_binary(so_path, arch):
    """Neutralize hidden modder update-check functions/URLs and rename DT_SONAME."""
    with open(so_path, "rb") as f:
        buf = bytearray(f.read())

    changed = False
    for offset, expected_prefix, replacement in _DEXLOADER_BIN_PATCHES.get(arch, ()):
        if offset + len(expected_prefix) <= len(buf) and bytes(buf[offset : offset + len(expected_prefix)]) == expected_prefix:
            buf[offset : offset + len(replacement)] = replacement
            changed = True

    for url in _DEXLOADER_WIPE_URLS:
        idx = buf.find(url)
        while idx != -1:
            buf[idx : idx + len(url)] = b"\x00" * len(url)
            changed = True
            idx = buf.find(url, idx + len(url))

    old_soname = b"libdexloader.so"
    new_soname = b"libmikucore.so\x00"
    soname_idx = buf.find(old_soname)
    if soname_idx != -1:
        buf[soname_idx : soname_idx + len(old_soname)] = new_soname
        changed = True

    if changed:
        with open(so_path, "wb") as f:
            f.write(buf)
    return changed


def _neutralize_and_rename_dexloader(decompiled_dir):
    """
    Neutralize the hidden remote updater inside libdexloader.so (com.facebook.ads.A)
    and rebrand libdexloader.so / Abdullah.loader into libmikucore.so / app.miku.mikucoreloader.
    """
    changed = 0
    lib_root = os.path.join(decompiled_dir, "lib")
    if os.path.isdir(lib_root):
        for arch in sorted(os.listdir(lib_root)):
            arch_dir = os.path.join(lib_root, arch)
            if not os.path.isdir(arch_dir):
                continue
            old_so = os.path.join(arch_dir, "libdexloader.so")
            new_so = os.path.join(arch_dir, "libmikucore.so")
            target_so = old_so if os.path.isfile(old_so) else (new_so if os.path.isfile(new_so) else None)
            if target_so:
                if _patch_dexloader_binary(target_so, arch):
                    changed += 1
                if target_so == old_so:
                    os.replace(old_so, new_so)
                    changed += 1

    old_loader = os.path.join(decompiled_dir, "smali", "Abdullah", "loader.smali")
    new_loader = os.path.join(decompiled_dir, "smali", "app", "miku", "mikucoreloader.smali")
    if os.path.isfile(old_loader):
        with open(old_loader, "r", encoding="utf-8", errors="ignore") as f:
            loader_src = f.read()
        loader_src = loader_src.replace("LAbdullah/loader;", "Lapp/miku/mikucoreloader;")
        loader_src = loader_src.replace('const-string v0, "dexloader"', 'const-string v0, "mikucore"')
        os.makedirs(os.path.dirname(new_loader), exist_ok=True)
        with open(new_loader, "w", encoding="utf-8") as f:
            f.write(loader_src)
        os.remove(old_loader)
        abdullah_dir = os.path.dirname(old_loader)
        if os.path.isdir(abdullah_dir) and not os.listdir(abdullah_dir):
            os.rmdir(abdullah_dir)
        changed += 1

    subroom_app = os.path.join(
        decompiled_dir, "smali", "com", "transsion", "subroom", "app", "SubRoomApp.smali"
    )
    if os.path.isfile(subroom_app):
        with open(subroom_app, "r", encoding="utf-8", errors="ignore") as f:
            app_src = f.read()
        if "LAbdullah/loader;" in app_src:
            with open(subroom_app, "w", encoding="utf-8") as f:
                f.write(app_src.replace("LAbdullah/loader;", "Lapp/miku/mikucoreloader;"))
            changed += 1

    return changed


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Hardens security hygiene and eliminates common AV false-positive triggers
    (neutralizing and renaming libdexloader.so -> libmikucore.so, Tinker hotfix stubs,
    Paynicorn startup init, TelephonyManager reflection/ID harvesting, and Baidu DNS pings)
    without impacting streaming or UI features.
    """
    manifest_removed = _clean_manifest(decompiled_dir)
    tinker_patched = _disable_tinker_hotfix(decompiled_dir)
    paynicorn_patched = _disable_paynicorn_init(decompiled_dir)
    telephony_patched = _neutralize_telephony_fingerprinting(decompiled_dir)
    baidu_patched = _replace_baidu_connectivity_check(decompiled_dir)
    dexloader_patched = _neutralize_and_rename_dexloader(decompiled_dir)

    print(
        f"  -> Security hygiene applied "
        f"(manifest={manifest_removed}, tinker={tinker_patched}, "
        f"paynicorn={paynicorn_patched}, telephony={telephony_patched}, "
        f"dns={baidu_patched}, mikucore={dexloader_patched})"
    )
