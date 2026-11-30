"""
Unit and integration tests for MikuPatches dynamic modular architecture, universal cloner, and reliability.
"""

import unittest
import os
import sys
import tempfile
import shutil
import json

# Add workspace to path
WORKSPACE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if WORKSPACE not in sys.path:
    sys.path.insert(0, WORKSPACE)

from mikupatches.models import BuildOptions, AppProfile, PatchGroup
from mikupatches.patcher import AppManager, PatchEngine
from mikupatches.cloner import AppCloner
from mikupatches.extractor import Extractor
from mikupatches.cli import parse_cli_options, build_parser
from mikupatches.bundler import Bundler
from mikupatches.adb import AdbManager
from mikupatches.constants import SUPPORTED_ARCHITECTURES, DEFAULT_PATCHES_DIR


class TestAppProfiles(unittest.TestCase):
    def test_list_supported_apps(self):
        apps = AppManager.list_supported_apps()
        self.assertGreaterEqual(len(apps), 1)
        pkg_names = [a.package_name for a in apps]
        self.assertIn("io.appground.blek", pkg_names)

    def test_blek_profile(self):
        profile = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile)
        self.assertEqual(profile.package_name, "io.appground.blek")
        self.assertEqual(profile.target_version_name, "6.22.0")
        self.assertEqual(profile.target_version_code, "255")
        self.assertGreaterEqual(len(profile.patch_groups), 6)
        patch_ids = [g.id for g in profile.patch_groups]
        self.assertIn("pairip", patch_ids)
        self.assertIn("pro_unlock", patch_ids)
        self.assertIn(AppCloner.CLONE_PATCH_ID, patch_ids)

    def test_truecaller_profile(self):
        profile = AppManager.find_app_profile("com.truecaller")
        self.assertIsNotNone(profile)
        self.assertEqual(profile.package_name, "com.truecaller")
        self.assertEqual(profile.target_version_name, "26.31.5")
        self.assertEqual(profile.target_version_code, "2631005")
        self.assertIn("arm64-v8a", profile.supported_arches)
        self.assertIn("armeabi-v7a", profile.supported_arches)
        patch_ids = [g.id for g in profile.patch_groups]
        for expected_id in (
            "remove_ads",
            "unlock_premium",
            "caller_tools",
            "clean_ui",
            "disable_telemetry",
            "block_updates_bloat",
            AppCloner.CLONE_PATCH_ID,
        ):
            self.assertIn(expected_id, patch_ids)
        for hook_gid in (
            "unlock_premium",
            "caller_tools",
            "clean_ui",
            "disable_telemetry",
            "block_updates_bloat",
        ):
            group = profile.get_patch_group(hook_gid)
            self.assertIsNotNone(group)
            self.assertTrue(group.default)
            self.assertEqual(len(group.hooks), 1)
            hook_file = os.path.join(profile.profile_dir, "hooks", group.hooks[0])
            self.assertTrue(os.path.isfile(hook_file), f"Missing hook file: {hook_file}")

    def test_moviebox_disable_media_player_status_profile(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("disable_media_player_status")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.files, {})
        self.assertEqual(group.hooks, ["disable_media_player_status.py"])

    def test_sarthak_profile(self):
        profile = AppManager.find_app_profile("com.mpssdi.sarthak")
        self.assertIsNotNone(profile)
        self.assertEqual(profile.package_name, "com.mpssdi.sarthak")
        self.assertEqual(profile.app_title, "Sarthak")
        self.assertEqual(profile.target_version_name, "8.0.1")
        self.assertEqual(profile.target_version_code, "295")
        self.assertEqual(profile.supported_arches, ["arm64-v8a"])
        self.assertGreaterEqual(len(profile.patch_groups), 3)
        patch_ids = [g.id for g in profile.patch_groups]
        self.assertIn("pairip", patch_ids)
        self.assertIn("dev_options", patch_ids)
        self.assertIn(AppCloner.CLONE_PATCH_ID, patch_ids)


class TestDynamicMetadata(unittest.TestCase):
    def test_dynamic_info_json_generation(self):
        info = Extractor.generate_dynamic_info_json(
            pkg_name="com.test.app",
            app_title="Test Application",
            ver_name="1.2.3",
            ver_code="123",
            arches=["arm64-v8a"],
            arch_variant="arm64-v8a",
        )
        self.assertEqual(info["pname"], "com.test.app")
        self.assertEqual(info["app_name"], "Test Application")
        self.assertEqual(info["release_version"], "1.2.3")
        self.assertEqual(info["versioncode"], "123")
        self.assertEqual(info["arches"], ["arm64-v8a"])
        self.assertIn("arm64-v8a", info["variant"])


class TestUniversalAppCloner(unittest.TestCase):
    def setUp(self):
        self.temp_dir = tempfile.mkdtemp()
        manifest_content = """<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.example.test">
    <permission android:name="com.example.test.DYNAMIC_PERMISSION" />
    <application android:name=".MainApp">
        <activity android:name=".MainActivity" />
        <provider android:name="androidx.core.content.FileProvider" android:authorities="com.example.test.fileprovider" />
        <meta-data android:name="com.android.vending.splits.required" android:value="true"/>
    </application>
</manifest>"""
        with open(os.path.join(self.temp_dir, "AndroidManifest.xml"), "w", encoding="utf-8") as f:
            f.write(manifest_content)

    def tearDown(self):
        shutil.rmtree(self.temp_dir, ignore_errors=True)

    def test_apply_clone_transformations(self):
        res = AppCloner.apply_clone(
            decompiled_dir=self.temp_dir,
            orig_pkg="com.example.test",
            suffix=".tux",
            dry_run=False,
        )
        self.assertEqual(res["cloned_package"], "com.example.test.tux")

        with open(os.path.join(self.temp_dir, "AndroidManifest.xml"), "r", encoding="utf-8") as f:
            updated = f.read()

        self.assertIn('package="com.example.test.tux"', updated)
        self.assertIn('android:name="com.example.test.tux.DYNAMIC_PERMISSION"', updated)
        self.assertIn('android:authorities="com.example.test.tux.fileprovider"', updated)
        self.assertIn('android:name="com.example.test.MainActivity"', updated)
        self.assertIn('android:name="com.example.test.MainApp"', updated)
        self.assertNotIn('com.android.vending.splits.required', updated)

    def _create_mock_axml(self, strings: list, is_utf8: bool = False) -> bytes:
        import struct
        str_count = len(strings)
        style_count = 0
        flags = (1 << 8) if is_utf8 else 0

        str_data = bytearray()
        offsets = []
        for s in strings:
            offsets.append(len(str_data))
            if is_utf8:
                s_bytes = s.encode("utf-8")
                str_data.append(len(s))
                str_data.append(len(s_bytes))
                str_data.extend(s_bytes)
                str_data.append(0)
            else:
                s_bytes = s.encode("utf-16le")
                str_data.extend(struct.pack("<H", len(s)))
                str_data.extend(s_bytes)
                str_data.extend(b"\x00\x00")

        while len(str_data) % 4 != 0:
            str_data.append(0)

        strings_start = 28 + str_count * 4
        styles_start = 0
        sp_total_sz = strings_start + len(str_data)
        while sp_total_sz % 4 != 0:
            sp_total_sz += 1

        sp_hdr = struct.pack("<HHI IIIII", 0x0001, 28, sp_total_sz, str_count, style_count, flags, strings_start, styles_start)
        offsets_bytes = struct.pack(f"<{str_count}I", *offsets)
        sp_chunk = sp_hdr + offsets_bytes + bytes(str_data)
        while len(sp_chunk) < sp_total_sz:
            sp_chunk += b"\x00"

        root_header_sz = 8
        root_total_sz = root_header_sz + len(sp_chunk)
        root_hdr = struct.pack("<HHI", 0x0003, root_header_sz, root_total_sz)
        return root_hdr + sp_chunk

    def test_patch_axml_strings_utf16(self):
        sample_strings = ["manifest", "package", "com.truecaller", "split", "config.arm64_v8a"]
        axml_bytes = self._create_mock_axml(sample_strings, is_utf8=False)
        patched_bytes = AppCloner.patch_axml_strings(axml_bytes, {"com.truecaller": "com.truecaller.tux"})
        self.assertNotEqual(axml_bytes, patched_bytes)

        # Parse back strings and check
        import struct
        sp_type, sp_hsz, sp_size = struct.unpack("<HHI", patched_bytes[8:16])
        str_count, style_count, flags, strings_start, styles_start = struct.unpack("<IIIII", patched_bytes[16:36])
        offsets = struct.unpack(f"<{str_count}I", patched_bytes[36 : 36+str_count*4])
        base_str = 8 + strings_start
        strings = []
        for off in offsets:
            p = base_str + off
            u16_len = struct.unpack("<H", patched_bytes[p:p+2])[0]
            s = patched_bytes[p+2 : p+2+u16_len*2].decode("utf-16le")
            strings.append(s)

        self.assertIn("com.truecaller.tux", strings)
        self.assertNotIn("com.truecaller", strings)
        self.assertIn("config.arm64_v8a", strings)

    def test_patch_axml_strings_utf8(self):
        sample_strings = ["manifest", "package", "io.appground.blek", "split", "config.en"]
        axml_bytes = self._create_mock_axml(sample_strings, is_utf8=True)
        patched_bytes = AppCloner.patch_axml_strings(axml_bytes, {"io.appground.blek": "io.appground.blek.tux"})
        self.assertNotEqual(axml_bytes, patched_bytes)

        import struct
        str_count, style_count, flags, strings_start, styles_start = struct.unpack("<IIIII", patched_bytes[16:36])
        offsets = struct.unpack(f"<{str_count}I", patched_bytes[36 : 36+str_count*4])
        base_str = 8 + strings_start
        strings = []
        for off in offsets:
            p = base_str + off
            c_len = patched_bytes[p]
            p += 1
            b_len = patched_bytes[p]
            p += 1
            s = patched_bytes[p : p + b_len].decode("utf-8")
            strings.append(s)

        self.assertIn("io.appground.blek.tux", strings)
        self.assertNotIn("io.appground.blek", strings)

    def test_patch_resources_arsc_and_res_xml(self):
        import struct

        # Build a mock resources.arsc (RES_TABLE_TYPE = 0x0002, hdr=12, pkgCount=1) + trailing dummy chunk
        axml_base = self._create_mock_axml(
            ["com.truecaller", "com.truecaller.account", "com.truecaller.provider", "com.truecaller.ui.TruecallerInit"],
            is_utf8=True,
        )
        sp_chunk = axml_base[8:]
        trailing_pkg_chunk = struct.pack("<HHI", 0x0200, 8, 12) + b"\x01\x00\x00\x00"
        arsc_bytes = (
            struct.pack("<HHI I", 0x0002, 12, 12 + len(sp_chunk) + len(trailing_pkg_chunk), 1)
            + sp_chunk
            + trailing_pkg_chunk
        )

        # Build a minimal valid AndroidManifest.xml + res/xml shortcut AXML + resources.arsc
        with open(os.path.join(self.temp_dir, "AndroidManifest.xml"), "w", encoding="utf-8") as f:
            f.write('<manifest package="com.truecaller"><application/></manifest>')
        with open(os.path.join(self.temp_dir, "resources.arsc"), "wb") as f:
            f.write(arsc_bytes)
        res_xml_dir = os.path.join(self.temp_dir, "res", "xml")
        os.makedirs(res_xml_dir, exist_ok=True)
        with open(os.path.join(res_xml_dir, "quick_shortcuts_main.xml"), "wb") as f:
            f.write(axml_base)

        AppCloner.apply_clone(self.temp_dir, orig_pkg="com.truecaller", suffix=".miku", dry_run=False)

        with open(os.path.join(self.temp_dir, "resources.arsc"), "rb") as f:
            patched_arsc = f.read()
        with open(os.path.join(res_xml_dir, "quick_shortcuts_main.xml"), "rb") as f:
            patched_qxml = f.read()

        # Trailing package chunk and packageCount=1 must remain intact
        ct, ch, csz, pkg_count = struct.unpack("<HHI I", patched_arsc[:12])
        self.assertEqual((ct, ch, pkg_count), (0x0002, 12, 1))
        self.assertEqual(csz, len(patched_arsc))
        self.assertTrue(patched_arsc.endswith(trailing_pkg_chunk))

        self.assertIn(b"com.truecaller.miku.account\x00", patched_arsc)
        self.assertIn(b"com.truecaller.miku.provider\x00", patched_arsc)
        self.assertNotIn(b"com.truecaller.account", patched_arsc)
        # Class names must NOT be prefixed with .miku
        self.assertIn(b"com.truecaller.ui.TruecallerInit\x00", patched_qxml)
        self.assertIn(b"com.truecaller.miku\x00", patched_qxml)
        self.assertNotIn(b"com.truecaller.miku.ui.TruecallerInit", patched_qxml)

    def test_clone_split_apk_integration(self):
        import zipfile
        mock_split_p = os.path.join(self.temp_dir, "split_config.arm64_v8a.apk")
        mock_out_p = os.path.join(self.temp_dir, "split_config.arm64_v8a.cloned.apk")

        sample_strings = ["manifest", "package", "com.truecaller", "split", "config.arm64_v8a"]
        axml_data = self._create_mock_axml(sample_strings, is_utf8=False)

        with zipfile.ZipFile(mock_split_p, "w") as z:
            z.writestr("AndroidManifest.xml", axml_data)
            z.writestr("lib/arm64-v8a/libtest.so", b"\x7fELFfake")
            z.writestr("META-INF/MANIFEST.MF", b"old signature")

        success = AppCloner.clone_split_apk(
            input_split_apk=mock_split_p,
            output_split_apk=mock_out_p,
            orig_pkg="com.truecaller",
            new_pkg="com.truecaller.tux",
        )
        self.assertTrue(success)
        self.assertTrue(os.path.exists(mock_out_p))

        with zipfile.ZipFile(mock_out_p, "r") as z:
            namelist = z.namelist()
            self.assertIn("AndroidManifest.xml", namelist)
            self.assertIn("lib/arm64-v8a/libtest.so", namelist)
            self.assertNotIn("META-INF/MANIFEST.MF", namelist)

    def test_clone_all_splits_staging(self):
        import zipfile
        staging_dir = os.path.join(self.temp_dir, "staging_splits")
        os.makedirs(staging_dir, exist_ok=True)

        sample_strings = ["manifest", "package", "com.example.app", "split"]
        axml_data = self._create_mock_axml(sample_strings, is_utf8=False)

        for split_name in ["split_config.arm64_v8a.apk", "split_config.xxhdpi.apk"]:
            sp_path = os.path.join(staging_dir, split_name)
            with zipfile.ZipFile(sp_path, "w") as z:
                z.writestr("AndroidManifest.xml", axml_data)

        cloned_count = AppCloner.clone_all_splits(
            bundle_staging=staging_dir,
            orig_pkg="com.example.app",
            new_pkg="com.example.app.tux",
        )
        self.assertEqual(cloned_count, 2)

    def test_clone_naming_convention(self):
        profile_orig = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile_orig)
        dir_orig = Bundler.get_clean_app_dirname(profile_orig)
        self.assertEqual(dir_orig, "Bluetooth_Keyboard_Mouse")

        profile_clone = AppProfile(
            package_name="io.appground.blek.tux",
            app_title="Bluetooth Keyboard & Mouse (Clone)",
            target_version_name="6.22.0",
            target_version_code="255",
            apkmirror_url="",
            main_activity="",
            supported_arches=[],
            patch_groups=[],
        )
        dir_clone = Bundler.get_clean_app_dirname(profile_clone)
        self.assertEqual(dir_clone, "Bluetooth_Keyboard_Mouse")
        slug_clone = Bundler.get_variant_slug(profile_clone)
        self.assertEqual(slug_clone, "Vanilla_Clone")

    def test_variant_slug_generation(self):
        profile = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile)

        # 1. Full variant (all default patches on, clone off)
        all_on = {g.id: True for g in profile.patch_groups}
        all_on["clone_dual_install"] = False
        slug_full = Bundler.get_variant_slug(profile, all_on)
        self.assertEqual(slug_full, "Full")

        # 2. Cloned Full variant
        all_on_clone = {g.id: True for g in profile.patch_groups}
        all_on_clone["clone_dual_install"] = True
        slug_clone = Bundler.get_variant_slug(profile, all_on_clone)
        self.assertEqual(slug_clone, "Full_Clone")

        # 3. Dynamic CamelCase subset without hardcoded maps
        slug_single = Bundler.get_variant_slug(profile, {"pairip": True, "pro_unlock": False, "clone_dual_install": False})
        self.assertEqual(slug_single, "Pairip")

        # 4. Arbitrary new future app with custom tag or auto-derived tag
        future_app = AppProfile(
            package_name="com.future.music",
            app_title="Future Music",
            target_version_name="1.0.0",
            target_version_code="100",
            apkmirror_url="",
            patch_groups=[
                PatchGroup(id="unlock_hifi", name="HiFi Audio", desc="Unlocks lossless audio", tag="HiFi"),
                PatchGroup(id="custom_equalizer_dsp", name="DSP Equalizer", desc="Custom equalizer"),
            ],
        )
        # Subset with custom tag + auto-derived camelcase
        slug_future = Bundler.get_variant_slug(future_app, {"unlock_hifi": True, "custom_equalizer_dsp": True, "clone_dual_install": False})
        self.assertEqual(slug_future, "Full")

        slug_future_single = Bundler.get_variant_slug(future_app, {"unlock_hifi": False, "custom_equalizer_dsp": True, "clone_dual_install": False})
        self.assertEqual(slug_future_single, "CustomEqualizerDsp")

        slug_future_tag = Bundler.get_variant_slug(future_app, {"unlock_hifi": True, "custom_equalizer_dsp": False, "clone_dual_install": False})
        self.assertEqual(slug_future_tag, "HiFi")

    def test_patches_txt_summary_content(self):
        profile = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile)
        summary = Bundler.generate_patches_summary(
            app_profile=profile,
            active_status={"pairip": True, "pro_unlock": False, "clone_dual_install": False},
            ver_name="6.22.0",
            ver_code="255",
            variant_slug="Pairip",
        )
        self.assertIn("Bluetooth Keyboard & Mouse v6.22.0 - Patched Release", summary)
        self.assertIn("Variant : Pairip", summary)
        self.assertIn("[✓] Bypass License & Play Store Check", summary)
        self.assertIn("[ ] Unlock Pro & Premium Features", summary)

    def test_incremental_output_directories(self):
        profile = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile)
        base_out = os.path.join(self.temp_dir, "dist")
        os.makedirs(base_out, exist_ok=True)

        # 1. No existing folder -> returns dist/Bluetooth_Keyboard_Mouse/Full
        d1 = Bundler.resolve_app_output_dir(base_out, profile, variant_slug="Full", overwrite=False)
        self.assertEqual(os.path.basename(d1), "Full")
        self.assertEqual(os.path.basename(os.path.dirname(d1)), "Bluetooth_Keyboard_Mouse")
        os.makedirs(d1, exist_ok=True)
        with open(os.path.join(d1, "dummy.txt"), "w") as f:
            f.write("test")

        # 2. Existing folder with overwrite=False -> returns dist/Bluetooth_Keyboard_Mouse/Full-1
        d2 = Bundler.resolve_app_output_dir(base_out, profile, variant_slug="Full", overwrite=False)
        self.assertEqual(os.path.basename(d2), "Full-1")
        os.makedirs(d2, exist_ok=True)
        with open(os.path.join(d2, "dummy.txt"), "w") as f:
            f.write("test")

        # 3. Existing folder with overwrite=False -> returns dist/Bluetooth_Keyboard_Mouse/Full-2
        d3 = Bundler.resolve_app_output_dir(base_out, profile, variant_slug="Full", overwrite=False)
        self.assertEqual(os.path.basename(d3), "Full-2")

    def test_launch_package_resolution(self):
        # Create a test dist structure
        dist_dir = os.path.join(self.temp_dir, "dist_launch")
        blek_clone_dir = os.path.join(dist_dir, "Bluetooth_Keyboard_Mouse", "Full_Clone", "arm64-v8a")
        os.makedirs(blek_clone_dir, exist_ok=True)

        info_path = os.path.join(dist_dir, "Bluetooth_Keyboard_Mouse", "Full_Clone", "info.json")
        with open(info_path, "w", encoding="utf-8") as f:
            json.dump({"pname": "io.appground.blek.tux"}, f)

        apk_path = os.path.join(blek_clone_dir, "base.apk")
        with open(apk_path, "w") as f:
            f.write("dummy")

        # Test resolution
        curr_dir = os.path.dirname(apk_path)
        pkg = None
        while curr_dir and os.path.abspath(curr_dir) != os.path.abspath(os.path.dirname(dist_dir)):
            cand = os.path.join(curr_dir, "info.json")
            if os.path.isfile(cand):
                with open(cand, "r") as f:
                    pkg = json.load(f).get("pname")
                    break
            if os.path.abspath(curr_dir) == os.path.abspath(dist_dir):
                break
            curr_dir = os.path.dirname(curr_dir)

        self.assertEqual(pkg, "io.appground.blek.tux")


class TestCLIParser(unittest.TestCase):
    def test_default_options(self):
        parsed, options = parse_cli_options([])
        self.assertFalse(options.force)
        self.assertFalse(options.dry_run)
        self.assertFalse(options.clone)
        self.assertEqual(options.clone_suffix, ".miku")
        self.assertEqual(options.output_formats, ["apkm", "apk"])
        self.assertEqual(set(options.arches), set(SUPPORTED_ARCHITECTURES))

    def test_custom_flags(self):
        args = [
            "input/app.apkm",
            "-a", "io.appground.blek",
            "-f",
            "--dry-run",
            "-y",
            "--clone",
            "--clone-suffix", ".tux",
            "--arch", "arm64-v8a",
            "-O", "apk,apkm",
            "--only-patches", "pairip,clone_dual_install",
            "-I",
            "--launch",
        ]
        parsed, options = parse_cli_options(args)
        self.assertEqual(options.input_file, "input/app.apkm")
        self.assertEqual(options.target_app, "io.appground.blek")
        self.assertTrue(options.force)
        self.assertTrue(options.dry_run)
        self.assertTrue(options.yes)
        self.assertTrue(options.clone)
        self.assertEqual(options.clone_suffix, ".tux")
        self.assertEqual(options.arches, ["arm64-v8a"])
        self.assertEqual(options.output_formats, ["apk", "apkm"])
        self.assertEqual(options.only_patches, ["pairip", "clone_dual_install"])
        self.assertTrue(options.install)
        self.assertTrue(options.launch)

    def test_skip_patches(self):
        args = ["--skip-patches", "clean_menu,theme_default"]
        parsed, options = parse_cli_options(args)
        self.assertEqual(options.skip_patches, ["clean_menu", "theme_default"])

class TestPatchEngine(unittest.TestCase):
    def setUp(self):
        self.temp_dir = tempfile.mkdtemp()

    def tearDown(self):
        shutil.rmtree(self.temp_dir, ignore_errors=True)

    def test_patch_application_simulation(self):
        profile = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile)
        active_status = {g.id: (g.id == "pro_unlock") for g in profile.patch_groups}

        results = PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active_status,
            dry_run=True,
        )

        applied = [r for r in results if r["applied"]]
        self.assertEqual(len(applied), 1)
        self.assertEqual(applied[0]["id"], "pro_unlock")

    def test_clone_flag_disabled_by_default(self):
        profile = AppManager.find_app_profile("io.appground.blek")
        self.assertIsNotNone(profile)
        active_status = {g.id: g.default for g in profile.patch_groups}
        self.assertFalse(active_status.get(AppCloner.CLONE_PATCH_ID, True))

    def _create_mock_mediasession_tree(self, smali_dir_name: str = "smali_classes6"):
        ms_dir = os.path.join(
            self.temp_dir, smali_dir_name, "com", "transsion", "player", "mediasession"
        )
        os.makedirs(ms_dir, exist_ok=True)

        files = {
            "MediaBrowserCompatHelper.smali": (
                ".class public final Lcom/transsion/player/mediasession/MediaBrowserCompatHelper;\n"
                ".super Ljava/lang/Object;\n\n"
                ".method private final w(Lkotlin/jvm/functions/Function1;)V\n"
                "    .locals 0\n    invoke-virtual {p0, p1}, Lcom/transsion/player/mediasession/MediaBrowserCompatHelper;->p(Lkotlin/jvm/functions/Function1;)V\n    return-void\n.end method\n\n"
                ".method public final p(Lkotlin/jvm/functions/Function1;)V\n"
                "    .locals 1\n    new-instance v0, Landroid/support/v4/media/MediaBrowserCompat;\n    return-void\n.end method\n\n"
                ".method public final r(Lcom/transsion/player/mediasession/MediaItem;)V\n"
                "    .locals 1\n    invoke-direct {p0, p1}, Lcom/transsion/player/mediasession/MediaBrowserCompatHelper;->w(Lkotlin/jvm/functions/Function1;)V\n    return-void\n.end method\n\n"
                ".method public final t(Lcom/transsion/player/mediasession/MediaItem;)V\n"
                "    .locals 1\n    invoke-direct {p0, p1}, Lcom/transsion/player/mediasession/MediaBrowserCompatHelper;->w(Lkotlin/jvm/functions/Function1;)V\n    return-void\n.end method\n"
            ),
            "MediaService.smali": (
                ".class public final Lcom/transsion/player/mediasession/MediaService;\n"
                ".super Landroidx/media/MediaBrowserServiceCompat;\n\n"
                ".method private final t()V\n"
                "    .locals 1\n    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat;\n    return-void\n.end method\n\n"
                ".method public f(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media/MediaBrowserServiceCompat$e;\n"
                "    .locals 0\n    new-instance p1, Landroidx/media/MediaBrowserServiceCompat$e;\n    return-object p1\n.end method\n\n"
                ".method public onCreate()V\n"
                "    .locals 0\n    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onCreate()V\n    invoke-direct {p0}, Lcom/transsion/player/mediasession/MediaService;->t()V\n    return-void\n.end method\n"
            ),
            "h.smali": (
                ".class public final Lcom/transsion/player/mediasession/h;\n"
                ".super Ljava/lang/Object;\n\n"
                ".method private final m(Lcom/transsion/player/mediasession/MediaService;Lcom/transsion/player/mediasession/MediaItem;Ljava/lang/Integer;Landroid/support/v4/media/session/MediaSessionCompat;)V\n"
                "    .locals 1\n    invoke-virtual {p1, v0, p3}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V\n    return-void\n.end method\n\n"
                ".method private final n()V\n"
                "    .locals 1\n    invoke-static {}, Lcom/bumptech/glide/Glide;->with()V\n    return-void\n.end method\n\n"
                ".method public final l()V\n"
                "    .locals 1\n    invoke-static {}, Lm/c;->a()V\n    return-void\n.end method\n\n"
                ".method public final o(Lcom/transsion/player/mediasession/MediaService;Lcom/transsion/player/mediasession/MediaItem;Ljava/lang/Integer;Landroid/support/v4/media/session/MediaSessionCompat;)V\n"
                "    .locals 0\n    invoke-direct {p0, p1, p2, p3, p4}, Lcom/transsion/player/mediasession/h;->m(Lcom/transsion/player/mediasession/MediaService;Lcom/transsion/player/mediasession/MediaItem;Ljava/lang/Integer;Landroid/support/v4/media/session/MediaSessionCompat;)V\n    return-void\n.end method\n\n"
                ".method public final p()V\n"
                "    .locals 0\n    return-void\n.end method\n"
            ),
            "f.smali": (
                ".class public final Lcom/transsion/player/mediasession/f;\n"
                ".super Landroid/support/v4/media/session/MediaSessionCompat$b;\n\n"
                ".method private final E(Landroid/support/v4/media/session/PlaybackStateCompat;)V\n"
                "    .locals 0\n    sget-object p1, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;\n    return-void\n.end method\n\n"
                ".method public e(Ljava/lang/String;Landroid/os/Bundle;)V\n"
                "    .locals 0\n    invoke-super {p0, p1, p2}, Landroid/support/v4/media/session/MediaSessionCompat$b;->e(Ljava/lang/String;Landroid/os/Bundle;)V\n    return-void\n.end method\n"
            ),
        }
        for fname, body in files.items():
            with open(os.path.join(ms_dir, fname), "w", encoding="utf-8") as fp:
                fp.write(body)
        return ms_dir

    def test_disable_media_player_status_independent_hook(self):
        ms_dir = self._create_mock_mediasession_tree(smali_dir_name="smali_classes7")
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active_status = {g.id: (g.id == "disable_media_player_status") for g in profile.patch_groups}

        results = PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active_status,
            dry_run=False,
        )
        applied = [r for r in results if r["applied"]]
        self.assertEqual(len(applied), 1)
        self.assertEqual(applied[0]["id"], "disable_media_player_status")
        self.assertEqual(applied[0]["files"], [])
        self.assertEqual(applied[0]["hook_results"], [("disable_media_player_status.py", True)])

        with open(os.path.join(ms_dir, "MediaBrowserCompatHelper.smali"), "r", encoding="utf-8") as fp:
            helper_smali = fp.read()
        self.assertNotIn("MediaBrowserCompat;", helper_smali)

        with open(os.path.join(ms_dir, "MediaService.smali"), "r", encoding="utf-8") as fp:
            service_smali = fp.read()
        self.assertNotIn("MediaSessionCompat;", service_smali)
        self.assertIn("invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V", service_smali)
        self.assertIn("const/4 v0, 0x0\n\n    return-object v0", service_smali)

        with open(os.path.join(ms_dir, "h.smali"), "r", encoding="utf-8") as fp:
            h_smali = fp.read()
        self.assertNotIn("startForeground", h_smali)
        self.assertNotIn("Glide", h_smali)
        self.assertIn("invoke-virtual {p0}, Lcom/transsion/player/mediasession/h;->p()V", h_smali)

        with open(os.path.join(ms_dir, "f.smali"), "r", encoding="utf-8") as fp:
            f_smali = fp.read()
        self.assertNotIn("MediaSessionCompat$b;->e", f_smali)

        # Idempotent re-application
        results_again = PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active_status,
            dry_run=False,
        )
        applied_again = [r for r in results_again if r["applied"]]
        self.assertEqual(applied_again[0]["hook_results"], [("disable_media_player_status.py", True)])

    def test_disable_media_player_status_missing_target_reports_failure(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active_status = {g.id: (g.id == "disable_media_player_status") for g in profile.patch_groups}

        results = PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active_status,
            dry_run=False,
        )
        applied = [r for r in results if r["applied"]]
        self.assertEqual(applied[0]["hook_results"], [("disable_media_player_status.py", False)])

    def test_disable_media_player_status_hardens_receivers_and_manifest(self):
        ms_dir = self._create_mock_mediasession_tree(smali_dir_name="smali_classes6")
        extra_files = {
            "MediaBrowserCompatHelper$b.smali": (
                ".class public final Lcom/transsion/player/mediasession/MediaBrowserCompatHelper$b;\n"
                ".super Landroid/support/v4/media/MediaBrowserCompat$c;\n\n"
                ".method public a()V\n"
                "    .locals 1\n    new-instance v0, Landroid/support/v4/media/session/MediaControllerCompat;\n    return-void\n.end method\n\n"
                ".method public b()V\n"
                "    .locals 0\n    invoke-super {p0}, Landroid/support/v4/media/MediaBrowserCompat$c;->b()V\n    return-void\n.end method\n\n"
                ".method public c()V\n"
                "    .locals 0\n    invoke-super {p0}, Landroid/support/v4/media/MediaBrowserCompat$c;->c()V\n    return-void\n.end method\n"
            ),
            "MusicIntentReceiver.smali": (
                ".class public final Lcom/transsion/player/mediasession/MusicIntentReceiver;\n"
                ".super Landroid/content/BroadcastReceiver;\n\n"
                ".method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V\n"
                "    .locals 1\n    sget-object v0, Lko/l0;->a:Lko/l0;\n    return-void\n.end method\n"
            ),
            "MusicNotificationBroadcastReceiver.smali": (
                ".class public final Lcom/transsion/player/mediasession/MusicNotificationBroadcastReceiver;\n"
                ".super Landroid/content/BroadcastReceiver;\n\n"
                ".method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V\n"
                "    .locals 1\n    const-string v0, \"swipe\"\n    return-void\n.end method\n"
            ),
        }
        for fname, body in extra_files.items():
            with open(os.path.join(ms_dir, fname), "w", encoding="utf-8") as fp:
                fp.write(body)

        with open(os.path.join(ms_dir, "MediaBrowserCompatHelper.smali"), "a", encoding="utf-8") as fp:
            fp.write(
                "\n.method public final x()V\n"
                "    .locals 1\n    sget-object v0, Lko/l0;->a:Lko/l0;\n    return-void\n.end method\n"
                "\n.method public final z()V\n"
                "    .locals 1\n    sget-object v0, Lko/l0;->a:Lko/l0;\n    return-void\n.end method\n"
            )

        with open(os.path.join(ms_dir, "f.smali"), "a", encoding="utf-8") as fp:
            fp.write(
                "\n.method public r()V\n"
                "    .locals 0\n    invoke-super {p0}, Landroid/support/v4/media/session/MediaSessionCompat$b;->r()V\n    return-void\n.end method\n"
                "\n.method public z()V\n"
                "    .locals 0\n    invoke-super {p0}, Landroid/support/v4/media/session/MediaSessionCompat$b;->z()V\n    return-void\n.end method\n"
            )

        manifest_path = os.path.join(self.temp_dir, "AndroidManifest.xml")
        with open(manifest_path, "w", encoding="utf-8") as fp:
            fp.write(
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'
                '    <application>\n'
                '        <receiver android:exported="true" android:name="com.transsion.player.mediasession.MusicIntentReceiver">\n'
                '            <intent-filter>\n'
                '                <action android:name="android.intent.action.MEDIA_BUTTON" />\n'
                '            </intent-filter>\n'
                '        </receiver>\n'
                '        <receiver android:exported="false" android:name="com.transsion.player.mediasession.MusicNotificationBroadcastReceiver" />\n'
                '        <service android:enabled="true" android:exported="true" android:foregroundServiceType="mediaPlayback" android:name="com.transsion.player.mediasession.MediaService" />\n'
                '        <service android:exported="false" android:name="com.transsnet.downloader.guard.DownloadGuardService" />\n'
                '    </application>\n'
                '</manifest>\n'
            )

        profile = AppManager.find_app_profile("com.community.newroom")
        active_status = {g.id: (g.id == "disable_media_player_status") for g in profile.patch_groups}
        results = PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active_status,
            dry_run=False,
        )
        applied = [r for r in results if r["applied"]]
        self.assertEqual(applied[0]["hook_results"], [("disable_media_player_status.py", True)])

        with open(manifest_path, "r", encoding="utf-8") as fp:
            manifest = fp.read()
        self.assertNotIn("com.transsion.player.mediasession.MediaService", manifest)
        self.assertNotIn("com.transsion.player.mediasession.MusicIntentReceiver", manifest)
        self.assertNotIn("com.transsion.player.mediasession.MusicNotificationBroadcastReceiver", manifest)
        self.assertIn("com.transsnet.downloader.guard.DownloadGuardService", manifest)

        with open(os.path.join(ms_dir, "MusicIntentReceiver.smali"), "r", encoding="utf-8") as fp:
            mir = fp.read()
        self.assertNotIn("Lko/l0;", mir)

        with open(os.path.join(ms_dir, "MusicNotificationBroadcastReceiver.smali"), "r", encoding="utf-8") as fp:
            mnr = fp.read()
        self.assertIn("Lcom/transsion/player/mediasession/h;->p()V", mnr)

        with open(os.path.join(ms_dir, "MediaBrowserCompatHelper$b.smali"), "r", encoding="utf-8") as fp:
            helper_cb = fp.read()
        self.assertNotIn("MediaControllerCompat;", helper_cb)

        with open(os.path.join(ms_dir, "f.smali"), "r", encoding="utf-8") as fp:
            f_smali = fp.read()
        self.assertNotIn("MediaSessionCompat$b;->r", f_smali)
        self.assertNotIn("MediaSessionCompat$b;->z", f_smali)


class TestHardeningAndEdgeCases(unittest.TestCase):
    def setUp(self):
        self.temp_dir = tempfile.mkdtemp()

    def tearDown(self):
        shutil.rmtree(self.temp_dir, ignore_errors=True)

    def test_pure_python_signature_stripping(self):
        from mikupatches.signer import ApkSigner
        import zipfile

        fake_apk = os.path.join(self.temp_dir, "test_signed.apk")
        with zipfile.ZipFile(fake_apk, "w") as zf:
            zf.writestr("classes.dex", b"DEX_CONTENT")
            zf.writestr("AndroidManifest.xml", b"MANIFEST_CONTENT")
            zf.writestr("META-INF/MANIFEST.MF", b"MANIFEST_MF")
            zf.writestr("META-INF/CERT.SF", b"CERT_SF")
            zf.writestr("META-INF/CERT.RSA", b"CERT_RSA")

        ApkSigner.strip_meta_inf(fake_apk, verbose=False)

        with zipfile.ZipFile(fake_apk, "r") as zf:
            names = zf.namelist()
            self.assertIn("classes.dex", names)
            self.assertIn("AndroidManifest.xml", names)
            self.assertNotIn("META-INF/MANIFEST.MF", names)
            self.assertNotIn("META-INF/CERT.SF", names)
            self.assertNotIn("META-INF/CERT.RSA", names)

    def test_apktool_manifest_fallback_parsing(self):
        from mikupatches.apktool import ApktoolRunner

        # Directory with only AndroidManifest.xml (no apktool.yml)
        manifest_content = """<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.example.fallback"
    android:versionCode="456"
    android:versionName="2.3.4">
    <application android:name=".App" />
</manifest>"""
        with open(os.path.join(self.temp_dir, "AndroidManifest.xml"), "w") as f:
            f.write(manifest_content)

        pkg, ver_name, ver_code = ApktoolRunner.parse_package_and_version(self.temp_dir)
        self.assertEqual(pkg, "com.example.fallback")
        self.assertEqual(ver_name, "2.3.4")
        self.assertEqual(ver_code, "456")

    def test_extractor_picks_largest_apk_in_xapk(self):
        import zipfile

        fake_bundle = os.path.join(self.temp_dir, "app.xapk")
        bundle_staging = os.path.join(self.temp_dir, "staging")

        with zipfile.ZipFile(fake_bundle, "w") as zf:
            zf.writestr("config.arm64_v8a.apk", b"X" * 100)
            zf.writestr("config.xxhdpi.apk", b"X" * 200)
            zf.writestr("com.example.realapp.apk", b"X" * 5000)

        base_apk = Extractor.prepare_bundle(fake_bundle, bundle_staging)
        self.assertTrue(os.path.exists(base_apk))
        self.assertEqual(os.path.getsize(base_apk), 5000)

    def test_build_sh_forwards_arguments(self):
        build_sh_path = os.path.join(WORKSPACE, "build.sh")
        self.assertTrue(os.path.exists(build_sh_path))
        with open(build_sh_path, "r") as f:
            content = f.read()
        self.assertIn('"$@"', content)

    def test_build_py_imports_bundler(self):
        import build
        self.assertTrue(hasattr(build, "Bundler"))

    def test_adb_bundle_install_candidate_priority(self):
        import build
        # Create a mock dist structure with multiple apps, variants, and inner architecture folders
        dist_dir = os.path.join(self.temp_dir, "dist_mock")
        
        # Variant 1: Bluetooth Keyboard & Mouse Full (with universal.apkm, base.apk, and arm64 subfolder)
        blek_full = os.path.join(dist_dir, "Bluetooth_Keyboard_Mouse", "Full")
        os.makedirs(os.path.join(blek_full, "arm64-v8a"), exist_ok=True)
        with open(os.path.join(blek_full, "universal.apkm"), "w") as f:
            f.write("apkm")
        with open(os.path.join(blek_full, "base.apk"), "w") as f:
            f.write("base")
        with open(os.path.join(blek_full, "arm64-v8a", "base.apk"), "w") as f:
            f.write("arm64_base")

        # Variant 2: Bluetooth Keyboard & Mouse Custom (ProUnlock)
        blek_custom = os.path.join(dist_dir, "Bluetooth_Keyboard_Mouse", "ProUnlock")
        os.makedirs(blek_custom, exist_ok=True)
        with open(os.path.join(blek_custom, "universal.apkm"), "w") as f:
            f.write("custom_apkm")

        # Variant 3: Sample App Full
        sample_full = os.path.join(dist_dir, "Sample_App", "Full")
        os.makedirs(sample_full, exist_ok=True)
        with open(os.path.join(sample_full, "universal.apkm"), "w") as f:
            f.write("sample_apkm")

        variants = build.scan_dist_variants(dist_dir)
        # Should contain exactly 3 clean entries (1 per variant), NOT 7 fragmented files
        self.assertEqual(len(variants), 3)

        titles = [v["display_title"] for v in variants]
        self.assertIn("Bluetooth Keyboard & Mouse [Full]", titles)
        self.assertIn("Bluetooth Keyboard & Mouse [ProUnlock]", titles)
        self.assertIn("Sample App [Full]", titles)

        # Ensure universal.apkm is selected as package_path for each
        for v in variants:
            self.assertTrue(v["package_path"].endswith("universal.apkm"))

    def test_docker_adb_disabled(self):
        from mikupatches.toolchain import Toolchain
        from mikupatches.adb import AdbManager

        # Test with DOCKER_CONTAINER env set
        old_val = os.environ.get("DOCKER_CONTAINER")
        try:
            os.environ["DOCKER_CONTAINER"] = "1"
            self.assertTrue(Toolchain.is_docker_env())
            self.assertIsNone(Toolchain.get_adb())
            self.assertEqual(AdbManager.list_devices(), [])
            self.assertIsNone(AdbManager.get_device_abi("dummy_serial"))
            self.assertFalse(AdbManager.install("dummy.apk"))
            self.assertFalse(AdbManager.uninstall("com.dummy.app"))
            self.assertFalse(AdbManager.launch_app("com.dummy.app"))
        finally:
            if old_val is None:
                os.environ.pop("DOCKER_CONTAINER", None)
    def test_prompt_download_no_name_error(self):
        from mikupatches.ui.menu import prompt_download
        from mikupatches.models import AppProfile
        from unittest.mock import patch

        profile = AppProfile(
            package_name="com.test.app",
            app_title="Test App",
            target_version_name="1.0.0",
            target_version_code="100",
            apkmirror_url="https://www.apkmirror.com/test",
        )

        # Test non-interactive return None without raising NameError
        with patch("sys.stdin.isatty", return_value=False), patch("builtins.input", side_effect=EOFError):
            res = prompt_download(profile, self.temp_dir)
            self.assertIsNone(res)

    def test_adb_device_diagnostics_states(self):
        from mikupatches.adb import AdbManager
        from mikupatches.toolchain import Toolchain
        from unittest.mock import patch
        import subprocess

        mock_adb_output = """List of devices attached
emulator-5554          device product:sdk_gphone64_arm64 model:sdk_gphone64_arm64 device:emu64a
1234567890ABCDEF       unauthorized usb:1-1
OFFLINE_DEVICE_99      offline
"""
        mock_proc = subprocess.CompletedProcess(args="adb devices -l", returncode=0, stdout=mock_adb_output, stderr="")

        with patch.object(Toolchain, "is_docker_env", return_value=False), \
             patch.object(Toolchain, "get_adb", return_value="/usr/bin/adb"), \
             patch.object(Toolchain, "run_cmd", return_value=mock_proc):

            diag = AdbManager.get_device_diagnostics()
            self.assertEqual(len(diag["ready"]), 1)
            self.assertEqual(diag["ready"][0][0], "emulator-5554")
            self.assertEqual(diag["unauthorized"], ["1234567890ABCDEF"])
            self.assertEqual(diag["offline"], ["OFFLINE_DEVICE_99"])

            # list_devices should only return ready devices
            devices = AdbManager.list_devices()
            self.assertEqual(len(devices), 1)
            self.assertEqual(devices[0][0], "emulator-5554")

    def test_bundler_is_valid_png(self):
        png_path = os.path.join(self.temp_dir, "valid.png")
        with open(png_path, "wb") as f:
            f.write(b"\x89PNG\r\n\x1a\n" + b"\x00" * 20)
        self.assertTrue(Bundler.is_valid_png(png_path))

        fake_path = os.path.join(self.temp_dir, "fake.png")
        with open(fake_path, "wb") as f:
            f.write(b"NOT A PNG")
        self.assertFalse(Bundler.is_valid_png(fake_path))

    def test_bundler_score_icon_candidate(self):
        # xxxhdpi ic_launcher should beat xxhdpi
        score_xxx = Bundler.score_icon_candidate("res/mipmap-xxxhdpi/ic_launcher.png", ["ic_launcher"])
        score_xx = Bundler.score_icon_candidate("res/mipmap-xxhdpi/ic_launcher.png", ["ic_launcher"])
        self.assertGreater(score_xxx, score_xx)

        # Default bucket should beat localized bucket
        score_default = Bundler.score_icon_candidate("res/mipmap-xxxhdpi/ic_launcher.webp", ["ic_launcher"])
        score_localized = Bundler.score_icon_candidate("res/mipmap-fr-xxxhdpi/ic_launcher.webp", ["ic_launcher"])
        self.assertGreater(score_default, score_localized)

        # Matched target name should beat generic icon
        score_target = Bundler.score_icon_candidate("res/mipmap-xxxhdpi/custom_icon.png", ["custom_icon"])
        score_other = Bundler.score_icon_candidate("res/mipmap-xxxhdpi/other_img.png", ["custom_icon"])
        self.assertGreater(score_target, 0)
        self.assertEqual(score_other, -1)

    def test_bundler_resolve_app_icon_from_decompiled(self):
        bundle_staging = os.path.join(self.temp_dir, "b_staging")
        build_staging = os.path.join(self.temp_dir, "build_staging")
        decompiled_dir = os.path.join(build_staging, "base")
        res_dir = os.path.join(decompiled_dir, "res", "mipmap-xxxhdpi")
        os.makedirs(res_dir, exist_ok=True)
        os.makedirs(bundle_staging, exist_ok=True)

        manifest_path = os.path.join(decompiled_dir, "AndroidManifest.xml")
        with open(manifest_path, "w") as f:
            f.write('<manifest><application android:icon="@mipmap/my_launcher" /></manifest>')

        png_icon = os.path.join(res_dir, "my_launcher.png")
        with open(png_icon, "wb") as f:
            f.write(b"\x89PNG\r\n\x1a\n" + b"\x00" * 50)

        profile = AppProfile(
            package_name="com.test.app",
            app_title="Test App",
            target_version_name="1.0.0",
            target_version_code="100",
            apkmirror_url="",
            main_activity="",
            supported_arches=["arm64-v8a"],
            patch_groups=[],
            profile_dir="",
        )

        resolved = Bundler.resolve_app_icon(
            bundle_staging=bundle_staging,
            build_staging=build_staging,
            staged_base_apk="",
            app_profile=profile,
            decompiled_dir=decompiled_dir,
        )
        self.assertIsNotNone(resolved)
        self.assertTrue(os.path.isfile(resolved))
        self.assertTrue(Bundler.is_valid_png(resolved))

    def test_bundler_resolve_app_icon_from_apk_zip(self):
        import zipfile
        bundle_staging = os.path.join(self.temp_dir, "b_staging_zip")
        build_staging = os.path.join(self.temp_dir, "build_staging_zip")
        os.makedirs(bundle_staging, exist_ok=True)
        os.makedirs(build_staging, exist_ok=True)

        fake_apk = os.path.join(build_staging, "staged_base.apk")
        with zipfile.ZipFile(fake_apk, "w") as zf:
            zf.writestr("res/mipmap-xxxhdpi/ic_launcher.png", b"\x89PNG\r\n\x1a\n" + b"REAL_ICON_DATA")

        profile = AppProfile(
            package_name="com.zip.app",
            app_title="Zip App",
            target_version_name="2.0.0",
            target_version_code="200",
            apkmirror_url="",
            main_activity="",
            supported_arches=["arm64-v8a"],
            patch_groups=[],
            profile_dir="",
        )

        resolved = Bundler.resolve_app_icon(
            bundle_staging=bundle_staging,
            build_staging=build_staging,
            staged_base_apk=fake_apk,
            app_profile=profile,
            decompiled_dir=os.path.join(build_staging, "nonexistent_dir"),
        )
        self.assertIsNotNone(resolved)
        self.assertTrue(os.path.isfile(resolved))
        self.assertTrue(Bundler.is_valid_png(resolved))

    def test_get_apk_architectures(self):
        import zipfile
        fake_apk = os.path.join(self.temp_dir, "multi_arch.apk")
        with zipfile.ZipFile(fake_apk, "w") as zf:
            zf.writestr("classes.dex", b"DEX")
            zf.writestr("lib/arm64-v8a/libnative.so", b"ARM64_SO")
            zf.writestr("lib/armeabi-v7a/libnative.so", b"ARM32_SO")

        arches = Bundler.get_apk_architectures(fake_apk)
        self.assertEqual(arches, ["arm64-v8a", "armeabi-v7a"])

    def test_create_arch_specific_apk_stripping(self):
        import zipfile
        from unittest.mock import patch

        fake_apk = os.path.join(self.temp_dir, "multi_arch_fat.apk")
        with zipfile.ZipFile(fake_apk, "w") as zf:
            zf.writestr("classes.dex", b"DEX")
            zf.writestr("AndroidManifest.xml", b"MANIFEST")
            zf.writestr("lib/arm64-v8a/libnative64.so", b"SO_64")
            zf.writestr("lib/armeabi-v7a/libnative32.so", b"SO_32")

        staging_dir = os.path.join(self.temp_dir, "strip_staging")
        os.makedirs(staging_dir, exist_ok=True)
        options = BuildOptions()

        with patch("mikupatches.signer.ApkSigner.align_and_sign") as mock_sign:
            # Mock align_and_sign to simply copy input to output
            mock_sign.side_effect = lambda input_apk, output_apk, **kwargs: shutil.copyfile(input_apk, output_apk)

            # 1. Target 64-bit: Ensure 32-bit library is completely stripped
            target_64 = os.path.join(self.temp_dir, "arm64.apk")
            Bundler.create_arch_specific_apk(fake_apk, target_64, "arm64-v8a", staging_dir, options)
            self.assertTrue(os.path.isfile(target_64))
            with zipfile.ZipFile(target_64, "r") as zf:
                names = zf.namelist()
                self.assertIn("lib/arm64-v8a/libnative64.so", names)
                self.assertNotIn("lib/armeabi-v7a/libnative32.so", names)

            # 2. Target 32-bit: Ensure 64-bit library is completely stripped
            target_32 = os.path.join(self.temp_dir, "armeabi.apk")
            Bundler.create_arch_specific_apk(fake_apk, target_32, "armeabi-v7a", staging_dir, options)
            self.assertTrue(os.path.isfile(target_32))
            with zipfile.ZipFile(target_32, "r") as zf:
                names = zf.namelist()
                self.assertIn("lib/armeabi-v7a/libnative32.so", names)
                self.assertNotIn("lib/arm64-v8a/libnative64.so", names)

    def test_assemble_bundles_multi_arch_clean_output(self):
        import zipfile
        from unittest.mock import patch

        fake_apk = os.path.join(self.temp_dir, "multi_arch_base.apk")
        with zipfile.ZipFile(fake_apk, "w") as zf:
            zf.writestr("classes.dex", b"DEX")
            zf.writestr("AndroidManifest.xml", b"MANIFEST")
            zf.writestr("lib/arm64-v8a/libtest64.so", b"SO_64")
            zf.writestr("lib/armeabi-v7a/libtest32.so", b"SO_32")

        bundle_staging = os.path.join(self.temp_dir, "b_stage")
        build_staging = os.path.join(self.temp_dir, "build_stage")
        dist_dir = os.path.join(self.temp_dir, "dist_clean_test")
        os.makedirs(bundle_staging, exist_ok=True)
        os.makedirs(build_staging, exist_ok=True)
        os.makedirs(dist_dir, exist_ok=True)

        profile = AppProfile(
            package_name="com.test.app",
            app_title="Test App",
            target_version_name="1.0.0",
            target_version_code="100",
            apkmirror_url="",
            main_activity="",
            supported_arches=["arm64-v8a", "armeabi-v7a"],
            patch_groups=[],
            profile_dir="",
        )

        options = BuildOptions(
            output_dir=dist_dir,
            output_formats=["apkm"],
            staging_dir=build_staging,
        )

        with patch("mikupatches.signer.ApkSigner.align_and_sign") as mock_sign:
            mock_sign.side_effect = lambda input_apk, output_apk, **kwargs: shutil.copyfile(input_apk, output_apk)

            generated = Bundler.assemble_bundles(
                staged_base_apk=fake_apk,
                bundle_staging=bundle_staging,
                build_staging=build_staging,
                staged_splits={},
                app_profile=profile,
                options=options,
            )

        app_output_dir = os.path.join(dist_dir, "Test_App")
        self.assertTrue(os.path.isdir(app_output_dir))

        # Ensure NO subdirectories exist inside dist/Test_App
        subdirs = [d for d in os.listdir(app_output_dir) if os.path.isdir(os.path.join(app_output_dir, d))]
        self.assertEqual(subdirs, [])

        # Ensure exactly the 2 architecture APKMs exist (no loose APKs, no [Full] tag)
        apkms = sorted([f for f in os.listdir(app_output_dir) if f.endswith(".apkm")])
        self.assertEqual(apkms, ["Test_App-v1.0.0-arm64-v8a.apkm", "Test_App-v1.0.0-armeabi-v7a.apkm"])

        for fname in apkms:
            self.assertNotIn("[Full]", fname)
            self.assertNotIn("[Custom]", fname)

    def test_moviebox_unlock_restricted_content_hook(self):
        import importlib.util

        hook_path = os.path.join(
            WORKSPACE, "patches", "com.community.newroom", "hooks", "patch_unlock_restricted_content.py"
        )
        base_dir = os.path.join(WORKSPACE, "patches", "com.community.newroom", "base")
        rel_files = [
            os.path.join("smali_classes6", "com", "transsion", "moviedetail", "fragment", "MovieDetailFragment.smali"),
            os.path.join("smali_classes7", "com", "transsion", "videodetail", "StreamDetailFragment.smali"),
        ]
        for rel in rel_files:
            dst = os.path.join(self.temp_dir, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(os.path.join(base_dir, rel), dst)

        spec = importlib.util.spec_from_file_location("patch_unlock_restricted_content", hook_path)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        mod.apply_hook(self.temp_dir, None, verbose=False)

        with open(os.path.join(self.temp_dir, rel_files[0]), "r", encoding="utf-8") as f:
            movie_txt = f.read()
        self.assertIn(".field private mPlayAnywayUnlocked:Z", movie_txt)
        self.assertIn(":cond_allow_restrict_tips", movie_txt)
        self.assertIn("Lcom/transsion/core/utils/e;->f()I", movie_txt)
        self.assertIn("const v3, 0x106000c", movie_txt)

        with open(os.path.join(self.temp_dir, rel_files[1]), "r", encoding="utf-8") as f:
            stream_txt = f.read()
        self.assertIn(".field private mPlayAnywayUnlocked:Z", stream_txt)
        self.assertIn(":cond_allow_restrict_tips", stream_txt)
        self.assertIn(":cond_g1_done", stream_txt)
        self.assertIn("Lcom/transsion/core/utils/e;->f()I", stream_txt)
        self.assertIn("->W1(Lcom/transsion/videodetail/bean/VideoDetailStreamList;)V", stream_txt)
        self.assertIn("->g1(Lcom/transsion/videodetail/bean/VideoDetailMediaSource;)V", stream_txt)




if __name__ == "__main__":
    unittest.main()
