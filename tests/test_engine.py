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

    def test_moviebox_gpu_acceleration_predictive_back_profile(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("gpu_acceleration_predictive_back")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_gpu_and_predictive_back.py"])
        self.assertIn("smali_classes2/app/patches/ui/GpuUiCompat.smali", group.files)
        self.assertIn("smali_classes2/app/patches/ui/PredictiveBackHelper.smali", group.files)
        self.assertEqual(len(group.files), 13)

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

    def test_moviebox_remove_player_tutorial_hints_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("remove_player_tutorial_hints")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)

        rel_smali = "smali_classes6/com/transsion/postdetail/layer/local/q1$a.smali"
        self.assertIn(rel_smali, group.files)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"remove_player_tutorial_hints": True},
        )
        patched_smali = os.path.join(self.temp_dir, rel_smali)
        self.assertTrue(os.path.isfile(patched_smali))
        with open(patched_smali, "r", encoding="utf-8") as f:
            txt = f.read()
        self.assertIn(".method public final f(Lho/j;)V\n    .locals 0\n\n    return-void\n.end method", txt)
        self.assertNotIn("video_show_guide", txt)

    def test_moviebox_miku_thumbnail_placeholders_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("miku_thumbnail_placeholders")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)

        expected_assets = [
            "res/mipmap-xhdpi/ic_img_placeholder.png",
            "res/mipmap-xxhdpi/home_ic_default_res.webp",
            "res/mipmap-xxhdpi/ic_default_cover.webp",
            "res/mipmap-xxhdpi/ic_default_push.webp",
            "res/mipmap-xxhdpi/logo_moviebox_ad.webp",
            "res/mipmap-night-xxhdpi/logo_moviebox_ad.webp",
            "res/mipmap-xxhdpi/ic_forground_logo.png",
            "res/mipmap-xxhdpi/ic_default_video.webp",
            "res/mipmap-xxhdpi/short_tv_ic_default_video.webp",
        ]
        for rel in expected_assets:
            self.assertIn(rel, group.files)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"miku_thumbnail_placeholders": True},
        )
        for rel in expected_assets:
            dst = os.path.join(self.temp_dir, rel)
            self.assertTrue(os.path.isfile(dst), f"Missing patched asset: {dst}")
            self.assertGreater(os.path.getsize(dst), 0)

    def test_moviebox_fix_player_loading_and_autoplay_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("fix_player_loading_and_autoplay")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)

        expected_files = [
            "res/layout/item_loading.xml",
            "res/layout/default_movie_detail_skeleton_drawing_layout.xml",
            "res/layout/default_movie_detail_skeleton_drawing_layout_2.xml",
            "res/layout/fragment_trailer.xml",
            "res/layout/fragment_music_trailer_layout.xml",
            "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
            "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali",
            "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali",
            "smali_classes6/com/transsion/player/longvideo/intercept/PlaybackInterceptionManager.smali",
        ]
        for rel in expected_files:
            self.assertIn(rel, group.files)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"fix_player_loading_and_autoplay": True},
        )

        for layout_rel in expected_files[:5]:
            with open(os.path.join(self.temp_dir, layout_rel), "r", encoding="utf-8") as f:
                xml = f.read()
            self.assertIn("@drawable/player_loading_spinner", xml, layout_rel)
            self.assertNotIn('indeterminateTint="@color/main"', xml, layout_rel)
            self.assertNotIn("@string/post_loading", xml, layout_rel)

        with open(os.path.join(self.temp_dir, expected_files[5]), "r", encoding="utf-8") as f:
            stream_txt = f.read()
        self.assertIn("if-nez v0, :cond_5\n\n    invoke-direct {p0}, Lcom/transsion/videodetail/StreamDetailFragment;->showLoading()V", stream_txt)

        with open(os.path.join(self.temp_dir, expected_files[6]), "r", encoding="utf-8") as f:
            player_txt = f.read()
        self.assertIn(":cond_c\n    const/4 v0, 0x1\n\n    invoke-direct {p0, v0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->w2(Z)V", player_txt)

        with open(os.path.join(self.temp_dir, expected_files[7]), "r", encoding="utf-8") as f:
            listener_txt = f.read()
        start_idx = listener_txt.index(".method public onRenderFirstFrame()V")
        end_idx = listener_txt.index(".end method", start_idx)
        self.assertNotIn("->pause()V", listener_txt[start_idx:end_idx])

        with open(os.path.join(self.temp_dir, expected_files[8]), "r", encoding="utf-8") as f:
            mgr_txt = f.read()
        h_start = mgr_txt.index(".method public final H(")
        h_end = mgr_txt.index(".end method", h_start)
        self.assertIn("com/transsion/player/longvideo/intercept/d;->onComplete()V", mgr_txt[h_start:h_end])

    def test_moviebox_modern_home_top_header_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("modern_home_top_header")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)

        expected_files = [
            "res/drawable/ic_home_search_icon.xml",
            "res/drawable/home_title_gradient_bg.xml",
            "res/layout/fragment_home.xml",
            "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali",
            "smali_classes2/app/patches/ui/HomePillTabTitleView.smali",
            "smali_classes5/com/transsion/home/fragment/home/HomeSearchViewManager.smali",
            "smali_classes5/com/transsion/home/fragment/home/HomeSearchViewManager$a.smali",
            "smali_classes5/com/transsion/home/fragment/tab/BaseHomeSubFragment.smali",
        ]
        for rel in expected_files:
            self.assertIn(rel, group.files)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"modern_home_top_header": True},
        )

        self.assertTrue(os.path.isfile(os.path.join(self.temp_dir, expected_files[0])))
        self.assertTrue(os.path.isfile(os.path.join(self.temp_dir, expected_files[3])))

        with open(os.path.join(self.temp_dir, expected_files[1]), "r", encoding="utf-8") as f:
            self.assertIn("#00000000", f.read())

        with open(os.path.join(self.temp_dir, expected_files[2]), "r", encoding="utf-8") as f:
            home_xml = f.read()
        self.assertIn("app.patches.ui.ProgressiveBlurHeaderView", home_xml)
        self.assertIn("@drawable/ic_home_search_icon", home_xml)
        ll_tab_idx = home_xml.index('@id/ll_tab')
        magic_idx = home_xml.index('@id/magic_indicator')
        search_idx = home_xml.index('@id/tv_search_container')
        self.assertLess(ll_tab_idx, magic_idx)
        self.assertLess(magic_idx, search_idx)

        with open(os.path.join(self.temp_dir, expected_files[4]), "r", encoding="utf-8") as f:
            pill_txt = f.read()
        self.assertIn("-0x1dd2e2", pill_txt)

        with open(os.path.join(self.temp_dir, expected_files[5]), "r", encoding="utf-8") as f:
            mgr_txt = f.read()
        self.assertIn("Lapp/patches/ui/HomePillTabTitleView;->onSelected(II)V", mgr_txt)
        self.assertIn("setAdjustMode(Z)V", mgr_txt)
        self.assertNotIn("applyGlassSearchBar", mgr_txt)

        with open(os.path.join(self.temp_dir, expected_files[6]), "r", encoding="utf-8") as f:
            adapter_txt = f.read()
        self.assertIn("new-instance v2, Lapp/patches/ui/HomePillTabTitleView;", adapter_txt)

        with open(os.path.join(self.temp_dir, expected_files[7]), "r", encoding="utf-8") as f:
            self.assertIn("0x42400000", f.read())

        with open(os.path.join(self.temp_dir, expected_files[3]), "r", encoding="utf-8") as f:
            blur_txt = f.read()
        self.assertIn("-0x3fedede8", blur_txt)
        self.assertIn("Landroidx/recyclerview/widget/RecyclerView;", blur_txt)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"modern_home_top_header": True, "modern_search_panel": True},
        )
        with open(os.path.join(self.temp_dir, "res/layout/fragment_search_subject.xml"), "r", encoding="utf-8") as f:
            search_subj = f.read()
        self.assertIn('app:layout_constraintTop_toTopOf="parent" />', search_subj)
        self.assertIn('android:id="@id/top_line" android:visibility="gone"', search_subj)
        with open(os.path.join(self.temp_dir, "res/layout/fragment_search_result_list.xml"), "r", encoding="utf-8") as f:
            search_res = f.read()
        self.assertIn("app.patches.ui.ProgressiveBlurHeaderView", search_res)
        self.assertIn('android:paddingTop="116.0dp"', search_res)
        self.assertIn('android:layout_height="40.0dp"', search_res)
        self.assertIn('android:tag="40"', search_res)
        kids_filter_path = os.path.join(
            self.temp_dir, "smali_classes5/com/transsion/home/adapter/suboperate/provider/w.smali"
        )
        self.assertTrue(os.path.isfile(kids_filter_path))
        with open(kids_filter_path, "r", encoding="utf-8") as f:
            w_txt = f.read()
        self.assertIn("0x42080000", w_txt)
        self.assertIn("HomeTabFilter;->isKidsTabId", w_txt)
        sub_tab_path = os.path.join(
            self.temp_dir, "smali_classes5/com/transsion/home/fragment/tab/SubTabFragment.smali"
        )
        self.assertTrue(os.path.isfile(sub_tab_path))
        with open(sub_tab_path, "r", encoding="utf-8") as f:
            self.assertIn("setPadding(IIII)V", f.read())

    def test_moviebox_modern_search_panel_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("modern_search_panel")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)

        expected_files = [
            "res/drawable/bg_search_pill.xml",
            "res/drawable/bg_search_pill_result.xml",
            "res/drawable/ic_search_submit_arrow.xml",
            "res/drawable/bg_search_submit_btn.xml",
            "res/drawable/ic_search_clear_cross.xml",
            "res/drawable/bg_search_clear_btn.xml",
            "res/drawable/ic_search_history_clock.xml",
            "res/drawable/ic_search_history_remove.xml",
            "res/layout/fragment_search_subject.xml",
            "res/layout/fragment_search_result_list.xml",
            "res/layout/fragment_search_suggest_layout.xml",
            "res/layout/fragment_search_suggest_copy_writing_layout.xml",
            "res/layout/fragment_hot_search.xml",
            "res/layout/pugc_fragment_hot_search.xml",
            "res/layout/item_search_history_word.xml",
            "smali_classes6/com/transsion/search/activity/SearchManagerActivity.smali",
            "smali_classes6/com/transsion/search_pugc/activity/SearchManagerActivity.smali",
            "smali_classes5/com/transsion/search/SearchManager.smali",
            "smali_classes6/com/transsion/search_pugc/SearchManager.smali",
            "smali_classes6/com/transsion/search/fragment/hot/adapter/d$b.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/hot/adapter/c$b.smali",
            "smali_classes6/com/transsion/search/fragment/hot/SearchHotFragment.smali",
            "smali_classes6/com/transsion/search/fragment/hot/SearchHotFragment$g.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/hot/SearchHotFragment.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/hot/SearchHotFragment$g.smali",
            "smali_classes6/com/transsion/search/fragment/suggest/SearchSuggestFragment.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/suggest/SearchSuggestFragment.smali",
            "smali_classes6/com/transsion/search/fragment/result/SearchResultTabFragment.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/result/SearchResultTabFragment.smali",
            "smali_classes7/rq/c.smali",
            "smali_classes7/rq/j.smali",
            "smali_classes7/rq/n.smali",
            "smali_classes6/com/transsion/search/fragment/SearchSubjectFragment.smali",
            "smali_classes6/com/transsion/search/fragment/SearchSubjectFragment$e.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/SearchSubjectFragment.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/SearchSubjectFragment$f.smali",
        ]
        for rel in expected_files:
            self.assertIn(rel, group.files)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"modern_search_panel": True},
        )

        for rel in expected_files:
            self.assertTrue(os.path.isfile(os.path.join(self.temp_dir, rel)), rel)

        with open(os.path.join(self.temp_dir, "res/layout/fragment_search_subject.xml"), "r", encoding="utf-8") as f:
            subj_xml = f.read()
        self.assertIn("@drawable/bg_search_pill", subj_xml)
        self.assertIn("@drawable/bg_search_submit_btn", subj_xml)
        self.assertIn('android:hint="Search movies, anime, TV..."', subj_xml)

        with open(os.path.join(self.temp_dir, "res/layout/item_search_history_word.xml"), "r", encoding="utf-8") as f:
            row_xml = f.read()
        self.assertIn("@drawable/ic_search_history_clock", row_xml)
        self.assertIn("@drawable/ic_search_history_remove", row_xml)
        self.assertIn("@id/search_history_text", row_xml)
        self.assertIn("@id/search_hot_history_more_image", row_xml)

        for mgr_rel in (
            "smali_classes5/com/transsion/search/SearchManager.smali",
            "smali_classes6/com/transsion/search_pugc/SearchManager.smali",
        ):
            with open(os.path.join(self.temp_dir, mgr_rel), "r", encoding="utf-8") as f:
                mgr_txt = f.read()
            self.assertIn("const/16 v3, 0x14", mgr_txt, mgr_rel)
            self.assertIn("const/16 v2, 0x14", mgr_txt, mgr_rel)
            self.assertNotIn("const/16 v3, 0x1e", mgr_txt, mgr_rel)
            self.assertIn(".method public final removeHistory(Ljava/lang/String;)V", mgr_txt, mgr_rel)

        for hot_rel in (
            "smali_classes6/com/transsion/search/fragment/hot/SearchHotFragment.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/hot/SearchHotFragment.smali",
        ):
            with open(os.path.join(self.temp_dir, hot_rel), "r", encoding="utf-8") as f:
                hot_txt = f.read()
            self.assertIn("Landroidx/recyclerview/widget/LinearLayoutManager;", hot_txt, hot_rel)
            self.assertIn(".method public final removeHistoryAt(I)V", hot_txt, hot_rel)
            self.assertIn("const/16 v0, 0x14", hot_txt, hot_rel)
            self.assertNotIn("const/16 v0, 0x1e", hot_txt, hot_rel)
            rb_start = hot_txt.index(".method public onRightButtonClick(")
            rb_end = hot_txt.index(".end method", rb_start)
            self.assertNotIn("LinesFlexBoxLayoutManager", hot_txt[rb_start:rb_end], hot_rel)

        for subj_rel in (
            "smali_classes6/com/transsion/search/fragment/SearchSubjectFragment.smali",
            "smali_classes6/com/transsion/search_pugc/fragment/SearchSubjectFragment.smali",
        ):
            with open(os.path.join(self.temp_dir, subj_rel), "r", encoding="utf-8") as f:
                subj_txt = f.read()
            self.assertIn(".method private final updateSearchBarMode(Z)V", subj_txt, subj_rel)
            self.assertIn("bg_search_pill_result", subj_txt, subj_rel)
            self.assertIn("Lcom/blankj/utilcode/util/d;->c()I", subj_txt, subj_rel)
            self.assertIn("attachTouchBounce", subj_txt, subj_rel)

        self.assertIn("@drawable/bg_search_clear_btn", subj_xml)
        for blur_layout in (
            "res/layout/fragment_search_suggest_layout.xml",
            "res/layout/fragment_hot_search.xml",
            "res/layout/pugc_fragment_hot_search.xml",
            "res/layout/fragment_search_result_list.xml",
        ):
            with open(os.path.join(self.temp_dir, blur_layout), "r", encoding="utf-8") as f:
                self.assertIn("app.patches.ui.ProgressiveBlurHeaderView", f.read(), blur_layout)

        for act_rel in (
            "smali_classes6/com/transsion/search/activity/SearchManagerActivity.smali",
            "smali_classes6/com/transsion/search_pugc/activity/SearchManagerActivity.smali",
        ):
            with open(os.path.join(self.temp_dir, act_rel), "r", encoding="utf-8") as f:
                act_txt = f.read()
            self.assertIn(".method public r0()Z", act_txt, act_rel)
            self.assertIn(".method public isChangeStatusBar()Z", act_txt, act_rel)
            self.assertIn(".method public isStatusDark()Z", act_txt, act_rel)

    def test_moviebox_dock_press_hold_bounce_consistency(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"tab_bounce_animation": True, "modern_home_top_header": True},
        )
        with open(os.path.join(self.temp_dir, "smali_classes6/com/miku/animation/BounceAnimationHelper$2.smali"), "r", encoding="utf-8") as f:
            touch_txt = f.read()
        self.assertIn("0x3f51eb85", touch_txt)
        self.assertIn("0x55", touch_txt)
        self.assertIn("0x12c", touch_txt)
        self.assertIn("0x404ccccd", touch_txt)
        with open(os.path.join(self.temp_dir, "smali_classes5/com/transsion/home/fragment/home/HomeSearchViewManager$a$b.smali"), "r", encoding="utf-8") as f:
            self.assertNotIn("animateBounce", f.read())
        with open(os.path.join(self.temp_dir, "smali_classes6/com/transsion/search_pugc/fragment/result/adapter/c.smali"), "r", encoding="utf-8") as f:
            self.assertIn("attachTouchBounce", f.read())

        with open(os.path.join(self.temp_dir, "smali_classes6/com/transsion/search/fragment/result/SearchResultTabFragment.smali"), "r", encoding="utf-8") as f:
            res_tab_txt = f.read()
        self.assertIn(":cond_tabs_vis_skip", res_tab_txt)
        self.assertIn("applySearchBlurInsets", res_tab_txt)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"netflix_dark_theme": True, "movies_only_search": True},
        )
        with open(os.path.join(self.temp_dir, "res/drawable/bg_search_secondtab_seleted.xml"), "r", encoding="utf-8") as f:
            sel_bg = f.read()
        self.assertIn("#24e22d1e", sel_bg)
        self.assertIn("#ffe22d1e", sel_bg)
        with open(os.path.join(self.temp_dir, "res/layout/item_search_result_tab.xml"), "r", encoding="utf-8") as f:
            self.assertIn("@drawable/bg_search_secondtab_seleted", f.read())

    def test_moviebox_modern_filter_blur_header_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        self.assertIn("modern_filter_blur_header", [g.id for g in profile.patch_groups])
        for rel in (
            "res/layout/activity_movie_filter.xml",
            "res/layout/fragment_movie.xml",
            "smali_classes5/com/transsion/home/activity/MovieFilterActivity.smali",
            "smali_classes5/com/transsion/home/activity/MovieFilterActivity$c.smali",
            "smali_classes5/com/transsion/home/fragment/tab/MovieFragment.smali",
            "smali_classes5/com/transsion/home/view/filter/popup/PopupFilterView.smali",
            "smali_classes5/com/transsion/home/view/filter/popup/e.smali",
            "smali_classes5/com/transsion/home/view/filter/popup/e$a.smali",
            "smali_classes7/ul/w$a$a.smali",
            "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali",
            "smali_classes2/app/patches/ui/HomePillTabTitleView.smali",
            "smali_classes2/app/patches/ui/ComposeBounceIndication.smali",
        ):
            os.makedirs(os.path.dirname(os.path.join(self.temp_dir, rel)), exist_ok=True)
            with open(os.path.join(self.temp_dir, rel), "w", encoding="utf-8") as f:
                f.write("<placeholder/>")

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"modern_filter_blur_header": True},
        )

        with open(os.path.join(self.temp_dir, "res/layout/activity_movie_filter.xml"), "r", encoding="utf-8") as f:
            filter_xml = f.read()
        self.assertNotIn("app.patches.ui.ProgressiveBlurHeaderView", filter_xml)
        self.assertIn('app:layout_constraintBottom_toBottomOf="@id/tool_bar"', filter_xml)
        self.assertIn('app:showLine="false"', filter_xml)

        with open(os.path.join(self.temp_dir, "res/layout/fragment_movie.xml"), "r", encoding="utf-8") as f:
            frag_xml = f.read()
        self.assertIn("app.patches.ui.ProgressiveBlurHeaderView", frag_xml)
        self.assertLess(frag_xml.index("ProgressiveBlurHeaderView"), frag_xml.index("PopupFilterView"))
        self.assertIn('android:clipToPadding="false"', frag_xml)
        self.assertIn("FrameLayout", frag_xml)
        self.assertIn("popup_filter_view", frag_xml)

        with open(os.path.join(self.temp_dir, "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali"), "r", encoding="utf-8") as f:
            self.assertIn("Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;", f.read())

        with open(os.path.join(self.temp_dir, "smali_classes2/app/patches/ui/HomePillTabTitleView.smali"), "r", encoding="utf-8") as f:
            pill_smali = f.read()
        self.assertIn(".method protected onMeasure(II)V", pill_smali)
        self.assertIn("measureText", pill_smali)

        with open(os.path.join(self.temp_dir, "smali_classes5/com/transsion/home/activity/MovieFilterActivity.smali"), "r", encoding="utf-8") as f:
            act_smali = f.read()
        self.assertNotIn("R$string;->filter", act_smali)
        self.assertIn("setTitleBackgroundColor", act_smali)
        self.assertIn("setViewLineVisible", act_smali)
        self.assertIn("attachTouchBounce", act_smali)

        with open(os.path.join(self.temp_dir, "smali_classes5/com/transsion/home/activity/MovieFilterActivity$c.smali"), "r", encoding="utf-8") as f:
            self.assertIn("HomePillTabTitleView", f.read())

        with open(os.path.join(self.temp_dir, "smali_classes5/com/transsion/home/fragment/tab/MovieFragment.smali"), "r", encoding="utf-8") as f:
            frag_smali = f.read()
        self.assertIn("setClipToPadding", frag_smali)
        self.assertIn("setProgressViewOffset", frag_smali)

        for smali_rel, expect_red in (
            ("smali_classes5/com/transsion/home/view/filter/popup/PopupFilterView.smali", True),
            ("smali_classes5/com/transsion/home/view/filter/popup/e.smali", True),
            ("smali_classes5/com/transsion/home/view/filter/popup/e$a.smali", True),
            ("smali_classes7/ul/w$a$a.smali", False),
        ):
            with open(os.path.join(self.temp_dir, smali_rel), "r", encoding="utf-8") as f:
                content = f.read()
            self.assertIn("ComposeBounceIndication;->clickable", content)
            if expect_red:
                self.assertIn("0xffe22d1eL", content)

        for suffix in ("", "$Node", "$CollectTask", "$Collector", "$AnimListener"):
            self.assertTrue(
                os.path.isfile(os.path.join(self.temp_dir, f"smali_classes2/app/patches/ui/ComposeBounceIndication{suffix}.smali"))
            )

    def test_moviebox_modern_home_feed_redesign_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        self.assertIn("modern_home_feed_redesign", [g.id for g in profile.patch_groups])
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"modern_home_feed_redesign": True},
        )

        for drawable_rel in (
            "res/drawable/bg_home_hero_card.xml",
            "res/drawable/bg_home_watch_pill.xml",
            "res/drawable/ic_home_watch_play.xml",
            "res/drawable/bg_home_poster_card_border.xml",
            "res/drawable/bg_home_feed_card_border.xml",
            "res/drawable/bg_home_poster_footer.xml",
        ):
            self.assertTrue(os.path.isfile(os.path.join(self.temp_dir, drawable_rel)), drawable_rel)

        with open(os.path.join(self.temp_dir, "res/layout/item_sub_top_banner_card.xml"), "r", encoding="utf-8") as f:
            hero_xml = f.read()
        self.assertIn("home_watch_pill", hero_xml)
        self.assertIn("@drawable/bg_home_hero_card", hero_xml)

        with open(os.path.join(self.temp_dir, "res/layout/item_main_operation_movie_rank.xml"), "r", encoding="utf-8") as f:
            rank_xml = f.read()
        self.assertIn("bg_home_poster_card_border", rank_xml)
        self.assertIn("bg_home_poster_footer", rank_xml)

        with open(os.path.join(self.temp_dir, "res/layout/home_item_new_style_rank_content.xml"), "r", encoding="utf-8") as f:
            trend_xml = f.read()
        self.assertIn("bg_home_poster_card_border", trend_xml)
        self.assertIn("bg_home_poster_footer", trend_xml)

        with open(os.path.join(self.temp_dir, "res/layout/item_sub_operation_variable_item.xml"), "r", encoding="utf-8") as f:
            var_xml = f.read()
        self.assertIn("bg_home_poster_card_border", var_xml)
        self.assertIn("bg_home_poster_footer", var_xml)

        for feed_layout in (
            "res/layout/post_list_item_subject_single_img.xml",
            "res/layout/post_list_item_subject.xml",
            "res/layout/post_list_item_single_image.xml",
            "res/layout/post_list_item_subject_education.xml",
        ):
            with open(os.path.join(self.temp_dir, feed_layout), "r", encoding="utf-8") as f:
                feed_xml = f.read()
            self.assertIn("bg_home_feed_card_border", feed_xml, feed_layout)
            self.assertIn("#ff16161d", feed_xml, feed_layout)

        with open(os.path.join(self.temp_dir, "res/layout/post_list_item_subject_tag.xml"), "r", encoding="utf-8") as f:
            self.assertIn("bg_home_watch_pill", f.read())

        with open(os.path.join(self.temp_dir, "smali_classes5/com/transsion/home/adapter/suboperate/adapter/SubFilterAdapter.smali"), "r", encoding="utf-8") as f:
            flt_smali = f.read()
        self.assertIn("0x4dffffff", flt_smali)
        self.assertNotIn("0x24e22d1e", flt_smali)
        self.assertIn("SubFilterAdapter$convert$1", flt_smali)
        self.assertIn("Lej/f$b;", flt_smali)
        self.assertIn("attachTouchBounce", flt_smali)

        with open(os.path.join(self.temp_dir, "res/layout/item_sub_operation_filter_item.xml"), "r", encoding="utf-8") as f:
            flt_item_xml = f.read()
        self.assertIn('android:id="@id/sub_operation_filter_icon"', flt_item_xml)
        self.assertIn('android:scaleType="centerCrop"', flt_item_xml)

        with open(os.path.join(self.temp_dir, "smali_classes5/com/transsion/home/adapter/suboperate/adapter/a.smali"), "r", encoding="utf-8") as f:
            tab_smali = f.read()
        self.assertIn("0x24e22d1e", tab_smali)
        self.assertIn("attachTouchBounce", tab_smali)

    def test_download_dialog_centered_red_spinner_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active = {g.id: g.default for g in profile.patch_groups}
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active,
        )

        with open(os.path.join(self.temp_dir, "res/layout/fragment_download_res_group_main.xml"), "r", encoding="utf-8") as f:
            main_xml = f.read()
        self.assertIn('android:id="@id/fl_loading"', main_xml)
        self.assertIn('app:bl_solid_color="@color/transparent"', main_xml)
        self.assertIn('app:layout_constraintBottom_toBottomOf="@id/cl_root"', main_xml)
        self.assertIn('app:layout_constraintTop_toTopOf="@id/cl_root"', main_xml)
        self.assertIn('android:layout_width="26.0dp"', main_xml)
        self.assertIn('android:indeterminateTint="@color/brand"', main_xml)
        self.assertIn('android:id="@id/tv_tips" android:visibility="gone"', main_xml)
        self.assertNotIn('@color/black_70', main_xml)

        with open(os.path.join(self.temp_dir, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment.smali"), "r", encoding="utf-8") as f:
            grp_smali = f.read()
        # H1/J1/F1/R1/V1 must pass isShowLoading=true (1) to e2
        self.assertIn(":cond_15", grp_smali)
        self.assertIn(":cond_11", grp_smali)
        self.assertIn(":cond_ret", grp_smali)

    def test_moviebox_modern_filter_collection_redesign_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        self.assertIn("modern_filter_collection_redesign", [g.id for g in profile.patch_groups])
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"modern_filter_collection_redesign": True},
        )

        for drawable_rel in (
            "res/drawable/bg_filter_poster_card_border.xml",
            "res/drawable/bg_collection_item_card.xml",
            "res/drawable/bg_collection_item_border.xml",
            "res/drawable/bg_collection_play_pill.xml",
            "res/drawable/bg_category_gradient.xml",
        ):
            self.assertTrue(os.path.isfile(os.path.join(self.temp_dir, drawable_rel)), drawable_rel)

        with open(os.path.join(self.temp_dir, "res/layout/home_adapter_movie.xml"), "r", encoding="utf-8") as f:
            filter_card_xml = f.read()
        self.assertIn("RoundedConstraintLayout", filter_card_xml)
        self.assertIn("bg_filter_poster_card_border", filter_card_xml)
        self.assertIn("#ff16161d", filter_card_xml)

        for list_layout in (
            "res/layout/adapter_play_list.xml",
            "res/layout/short_tv_adapter_play_list.xml",
            "res/layout/adapter_play_list_music.xml",
            "res/layout/item_movie_rank_subject.xml",
        ):
            with open(os.path.join(self.temp_dir, list_layout), "r", encoding="utf-8") as f:
                xml_text = f.read()
            self.assertIn("bg_collection_item_card", xml_text, list_layout)
            self.assertIn("bg_collection_item_border", xml_text, list_layout)
            self.assertIn("bg_collection_play_pill", xml_text, list_layout)

        for smali_rel in (
            "smali_classes5/com/transsion/home/category/adapter/k.smali",
            "smali_classes5/com/transsion/home/category/adapter/f.smali",
            "smali_classes5/com/transsion/home/category/adapter/m.smali",
            "smali_classes5/com/transsion/home/category/adapter/g.smali",
            "smali_classes5/com/transsion/home/fragment/rank/RankListFragment$b.smali",
        ):
            with open(os.path.join(self.temp_dir, smali_rel), "r", encoding="utf-8") as f:
                content = f.read()
            self.assertNotIn("attachSubtleTouchBounce", content, smali_rel)
            self.assertIn("attachTouchBounce", content, smali_rel)

    def test_gpu_acceleration_predictive_back_patch_and_idempotency(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)

        # Seed synthetic manifest, software-layer layout, and Shimmer widget
        manifest_path = os.path.join(self.temp_dir, "AndroidManifest.xml")
        with open(manifest_path, "w", encoding="utf-8") as f:
            f.write(
                '<?xml version="1.0" encoding="utf-8"?>\n'
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.community.newroom">\n'
                '    <application android:hardwareAccelerated="false" android:name=".MyApp">\n'
                '        <activity android:name=".MainActivity"/>\n'
                '    </application>\n'
                '</manifest>\n'
            )

        layout_dir = os.path.join(self.temp_dir, "res", "layout")
        os.makedirs(layout_dir, exist_ok=True)
        banner_xml = os.path.join(layout_dir, "item_sub_operation_horizontal_banner.xml")
        with open(banner_xml, "w", encoding="utf-8") as f:
            f.write('<FrameLayout android:id="@id/root" android:layerType="software" />\n')

        shimmer_dir = os.path.join(
            self.temp_dir, "smali_classes5", "com", "transsion", "baseui", "widget", "shimmer"
        )
        os.makedirs(shimmer_dir, exist_ok=True)
        shimmer_smali = os.path.join(shimmer_dir, "ShimmerFrameLayout.smali")
        with open(shimmer_smali, "w", encoding="utf-8") as f:
            f.write(
                ".class public Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;\n"
                ".super Landroid/widget/FrameLayout;\n\n"
                ".method private a(Landroid/content/Context;Landroid/util/AttributeSet;)V\n"
                "    .locals 2\n\n"
                "    const/4 v0, 0x1\n\n"
                "    const/4 v1, 0x0\n\n"
                "    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V\n\n"
                "    return-void\n"
                ".end method\n"
            )

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"gpu_acceleration_predictive_back": True},
        )
        # Re-apply to assert idempotency
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"gpu_acceleration_predictive_back": True},
        )

        with open(manifest_path, "r", encoding="utf-8") as f:
            manifest_out = f.read()
        self.assertIn('android:hardwareAccelerated="true"', manifest_out)
        self.assertIn('android:enableOnBackInvokedCallback="true"', manifest_out)
        self.assertNotIn('android:hardwareAccelerated="false"', manifest_out)

        with open(banner_xml, "r", encoding="utf-8") as f:
            banner_out = f.read()
        self.assertNotIn('android:layerType="software"', banner_out)

        with open(shimmer_smali, "r", encoding="utf-8") as f:
            shimmer_out = f.read()
        self.assertIn("const/4 v0, 0x2", shimmer_out)
        self.assertNotIn("const/4 v0, 0x1", shimmer_out)

        self.assertTrue(
            os.path.isfile(os.path.join(self.temp_dir, "smali_classes2/app/patches/ui/GpuUiCompat.smali"))
        )
        self.assertTrue(
            os.path.isfile(os.path.join(self.temp_dir, "smali_classes2/app/patches/ui/PredictiveBackHelper.smali"))
        )


if __name__ == "__main__":
    unittest.main()
