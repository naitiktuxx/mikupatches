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
from mikupatches.apktool import ApktoolRunner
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
        self.assertFalse(group.default)
        self.assertEqual(group.files, {})
        self.assertEqual(group.hooks, ["disable_media_player_status.py"])

    def test_moviebox_jiohotstar_pip_mode_profile(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("jiohotstar_pip_mode")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_pip_and_media_controls.py"])
        self.assertIn("smali_classes2/app/patches/ui/JioPipHelper.smali", group.files)
        self.assertIn("smali_classes2/app/patches/ui/JioPipUiPatchHelper.smali", group.files)
        self.assertIn("res/drawable/ic_pip_rewind_10.xml", group.files)
        self.assertEqual(len(group.files), 20)

    def test_moviebox_gpu_acceleration_predictive_back_profile(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = profile.get_patch_group("gpu_acceleration_predictive_back")
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_gpu_and_predictive_back.py"])
        self.assertIn("smali_classes2/app/patches/ui/GpuUiCompat.smali", group.files)
        self.assertIn("smali_classes2/app/patches/ui/PredictiveBackHelper.smali", group.files)
        self.assertIn("smali_classes2/app/patches/ui/PredictiveBackHelper$SearchImeObserver.smali", group.files)
        self.assertEqual(len(group.files), 14)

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
        self.assertTrue(
            os.path.isfile(
                os.path.join(self.temp_dir, "smali_classes2/app/patches/ui/PredictiveBackHelper$SearchImeObserver.smali")
            )
        )

    def test_search_predictive_back_ime_and_idempotency(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active = {g.id: g.default for g in profile.patch_groups}

        for pkg, reg_m, page_f, switch_m, sug_f, ign_f, back_m in [
            ("search", "s0", "f", "F0", "k", "j", "x0"),
            ("search_pugc", "x0", "g", "N0", "l", "k", "D0"),
        ]:
            cb_dir = os.path.join(self.temp_dir, "smali_classes6", "com", "transsion", pkg, "fragment")
            os.makedirs(cb_dir, exist_ok=True)
            with open(os.path.join(cb_dir, "SearchSubjectFragment$b.smali"), "w", encoding="utf-8") as f:
                f.write(
                    f".class public final Lcom/transsion/{pkg}/fragment/SearchSubjectFragment$b;\n"
                    ".super Landroidx/activity/u;\n"
                    f".field final synthetic b:Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;\n"
                    ".method constructor <init>(Lkotlin/jvm/functions/Function0;)V\n"
                    "    .locals 0\n\n"
                    "    const/4 p1, 0x1\n\n"
                    "    invoke-direct {p0, p1}, Landroidx/activity/u;-><init>(Z)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                    ".method public handleOnBackPressed()V\n"
                    "    .locals 1\n\n"
                    "    return-void\n"
                    ".end method\n"
                )
            with open(os.path.join(cb_dir, "SearchSubjectFragment.smali"), "w", encoding="utf-8") as f:
                f.write(
                    f".class public final Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;\n"
                    ".super Landroidx/fragment/app/Fragment;\n\n"
                    f".method private final {reg_m}(Landroidx/lifecycle/u;Lkotlin/jvm/functions/Function0;)Landroidx/activity/u;\n"
                    "    .locals 1\n\n"
                    "    invoke-virtual {p2, p1, v0}, Landroidx/activity/OnBackPressedDispatcher;->i(Landroidx/lifecycle/u;Landroidx/activity/u;)V\n\n"
                    "    return-object v0\n"
                    ".end method\n\n"
                    f".method private final {switch_m}(Landroidx/fragment/app/Fragment;)V\n"
                    "    .locals 3\n\n"
                    "    if-eqz p1, :cond_0\n\n"
                    f"    iput-object p1, p0, Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;->{page_f}:Landroidx/fragment/app/Fragment;\n\n"
                    "    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V\n\n"
                    "    invoke-static {p1}, Lcom/blankj/utilcode/util/KeyboardUtils;->e(Landroid/view/View;)V\n\n"
                    "    :cond_0\n"
                    "    return-void\n"
                    ".end method\n\n"
                    f".method private final {back_m}()V\n"
                    "    .locals 2\n\n"
                    f"    iget-boolean v1, p0, Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;->{sug_f}:Z\n\n"
                    "    const/4 v0, 0x0\n\n"
                    f"    iput-boolean v0, p0, Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;->{sug_f}:Z\n\n"
                    "    return-void\n"
                    ".end method\n"
                )

        # Apply full default groups once (note clean_search_page / modern_search_panel overlays overwrite SearchSubjectFragment.smali,
        # so re-run gpu_acceleration_predictive_back directly over decompiled files including SearchSubjectFragment$b.smali)
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active,
        )
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status={"gpu_acceleration_predictive_back": True},
        )

        for pkg, _, _, _, sug_f, ign_f, _ in [
            ("search", "s0", "f", "F0", "k", "j", "x0"),
            ("search_pugc", "x0", "g", "N0", "l", "k", "D0"),
        ]:
            frag_path = os.path.join(
                self.temp_dir, "smali_classes6", "com", "transsion", pkg, "fragment", "SearchSubjectFragment.smali"
            )
            cb_path = os.path.join(
                self.temp_dir, "smali_classes6", "com", "transsion", pkg, "fragment", "SearchSubjectFragment$b.smali"
            )
            with open(frag_path, "r", encoding="utf-8") as f:
                frag_out = f.read()
            with open(cb_path, "r", encoding="utf-8") as f:
                cb_out = f.read()

            self.assertIn("PredictiveBackHelper;->registerSearchCallback", frag_out)
            self.assertIn("PredictiveBackHelper;->syncSearchState", frag_out)
            self.assertIn(f"iput-boolean v0, p0, Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;->{ign_f}:Z", frag_out)
            self.assertIn(
                "    invoke-static {p1}, Lcom/blankj/utilcode/util/KeyboardUtils;->e(Landroid/view/View;)V\n\n"
                "    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V\n",
                frag_out,
            )
            self.assertIn("invoke-direct {p0, p1}, Landroidx/activity/u;-><init>(Z)", cb_out)
            self.assertIn("const/4 p1, 0x0", cb_out)
            self.assertIn("PredictiveBackHelper;->onSearchBackCommittedAndConsumeIme(Landroidx/fragment/app/Fragment;)Z", cb_out)
            self.assertEqual(cb_out.count("onSearchBackCommittedAndConsumeIme"), 1)
            self.assertEqual(frag_out.count(f"iput-boolean v0, p0, Lcom/transsion/{pkg}/fragment/SearchSubjectFragment;->{ign_f}:Z"), 1)

    def test_download_save_theme_and_remove_all_episodes(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active = {g.id: g.default for g in profile.patch_groups}
        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active,
        )

        with open(os.path.join(self.temp_dir, "res/drawable/bg_btn_save_new.xml"), "r", encoding="utf-8") as f:
            save_bg = f.read()
        self.assertIn("@color/brand_new_gradient_start", save_bg)
        self.assertNotIn("yellow_dark", save_bg)

        with open(os.path.join(self.temp_dir, "smali_classes7/ly/f.smali"), "r", encoding="utf-8") as f:
            ly_f = f.read()
        self.assertIn("invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V", ly_f)

        with open(
            os.path.join(self.temp_dir, "smali_classes7/com/transsnet/downloader/viewmodel/DownloadViewModel.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            dl_vm = f.read()
        self.assertIn(".method private final p0(Ljava/util/List;)V\n    .locals 0\n\n    return-void\n.end method", dl_vm)

        with open(
            os.path.join(self.temp_dir, "res/layout/layout_download_re_resolution_tab.xml"),
            "r",
            encoding="utf-8",
        ) as f:
            tab_xml = f.read()
        self.assertIn('android:id="@id/llLanguage"', tab_xml)
        self.assertLess(tab_xml.index('android:id="@id/llLanguage"'), tab_xml.index('android:id="@id/quality_recycler_view"'))
        self.assertIn('app:layout_constraintTop_toBottomOf="@id/llLanguage"', tab_xml)

        with open(
            os.path.join(self.temp_dir, "smali_classes7/com/transsnet/downloader/widget/DownloadResolutionTabView.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            tab_view_smali = f.read()
        self.assertIn("NpaGridLayoutManager", tab_view_smali)
        self.assertNotIn("NpaLinearLayoutManager", tab_view_smali)

    def test_unified_menu_animations_and_backgrounds(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active = {g.id: g.default for g in profile.patch_groups}
        active["oled_mode"] = False

        # Seed mock smali targets modified dynamically by modern_video_player_redesign
        mock_smali = {
            "smali_classes7/com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali": (
                ".class public Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;\n"
                ".super Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;\n"
                ".method public initViewData()V\n"
                "    .locals 7\n"
                "    sget v6, Lcom/tn/lib/widget/R$color;->gray_dark_00:I\n"
                "    :cond_3\n"
                "    iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali": (
                ".class public Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;\n"
                ".super Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;\n"
                ".method public initViewData()V\n"
                "    .locals 6\n"
                "    sget v4, Lcom/tn/lib/widget/R$color;->gray_dark_00:I\n"
                "    :cond_0\n"
                "    iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes6/com/transsion/play/detail/fragment/BaseBottomDialogFragment.smali": (
                ".class public abstract Lcom/transsion/play/detail/fragment/BaseBottomDialogFragment;\n"
                ".super Lcom/transsion/baseui/fragment/PageStatusFragment;\n"
                ".method public onCreateAnimation(IZI)Landroid/view/animation/Animation;\n"
                "    .locals 0\n"
                "    const/4 p1, 0x0\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali": (
                ".class public Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;\n"
                ".super Lcom/transsion/baseui/dialog/BaseDialog;\n"
                ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;\n"
                "    .locals 3\n"
                "    iget-boolean v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->p:Z\n\n"
                "    if-eqz v1, :cond_0\n\n"
                "    const/high16 v1, 0x3f000000    # 0.5f\n\n"
                "    goto :goto_0\n\n"
                "    :cond_0\n"
                "    const/4 v1, 0x0\n\n"
                "    :goto_0\n"
                "    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V\n"
                "    const/4 v2, 0x0\n\n"
                "    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
                "    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V\n\n"
                "    :cond_2\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali": (
                ".class public Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n"
                ".method public constructor <init>()V\n"
                "    .locals 2\n"
                "    const/16 v0, 0x14\n\n"
                "    iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->J:I\n"
                "    return-void\n"
                ".end method\n"
                ".method private final Y0()I\n"
                "    .locals 2\n"
                "    add-int/lit8 v1, v1, 0x13\n"
                "    return v1\n"
                ".end method\n"
                ".method private final startLoading()V\n"
                "    .locals 2\n"
                "    return-void\n"
                ".end method\n"
                ".method private final hideLoading()V\n"
                "    .locals 2\n"
                "    return-void\n"
                ".end method\n"
                ".method private static final i1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Lcom/transsnet/downloader/bean/DownloadListBean;)Lkotlin/Unit;\n"
                "    .locals 17\n"
                "    invoke-static/range {v6 .. v16}, Lcom/transsnet/downloader/util/DownloadUtil;->y(Lcom/transsnet/downloader/util/DownloadUtil;Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Ljava/util/List;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-direct {v0, v1, v2}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->y1(Ljava/util/List;Z)V\n\n"
                "    return-object v0\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1.smali": (
                ".class final Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;\n"
                ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 20\n"
                "    check-cast v11, Lkotlinx/coroutines/flow/c;\n\n"
                "    iget-object v0, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->this$0:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
                "    :goto_1\n"
                "    check-cast v0, Lcom/tn/lib/net/bean/BaseDto;\n\n"
                "    return-object v0\n"
                ".end method\n"
            ),
            "res/layout/long_vod_view_player.xml": (
                '<androidx.constraintlayout.widget.ConstraintLayout android:id="@id/clPlayer" '
                'xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">'
                '<androidx.appcompat.widget.AppCompatTextView android:id="@id/tv_center_progress" android:visibility="gone" />'
                '<androidx.appcompat.widget.AppCompatTextView android:textColor="@color/white" android:id="@id/tvPressSpeed" android:background="@drawable/bg_radius4_black60" android:text="2x" />'
                '</androidx.constraintlayout.widget.ConstraintLayout>'
            ),
        }
        for rel, body in mock_smali.items():
            full = os.path.join(self.temp_dir, rel)
            os.makedirs(os.path.dirname(full), exist_ok=True)
            with open(full, "w", encoding="utf-8") as f:
                f.write(body)

        PatchEngine.apply_patches(
            decompiled_dir=self.temp_dir,
            app_profile=profile,
            active_status=active,
        )

        # Unified enter/exit animations match PortraitSettingsSheetHelper (180ms enter / 140ms exit, Decelerate)
        for anim_in in ("libui_base_dialog_in_vertical.xml", "enter_bottom_menu.xml"):
            with open(os.path.join(self.temp_dir, "res/anim", anim_in), "r", encoding="utf-8") as f:
                txt = f.read()
            self.assertIn('android:duration="180"', txt)
            self.assertIn('decelerate_interpolator', txt)
            self.assertIn("<alpha", txt)
        for anim_out in ("libui_base_dialog_out_vertical.xml", "exit_bottom_menu.xml"):
            with open(os.path.join(self.temp_dir, "res/anim", anim_out), "r", encoding="utf-8") as f:
                txt = f.read()
            self.assertIn('android:duration="140"', txt)
            self.assertIn('decelerate_interpolator', txt)
            self.assertIn("<alpha", txt)

        with open(os.path.join(self.temp_dir, "res/layout/dialog_download_res_main.xml"), "r", encoding="utf-8") as f:
            dlg_xml = f.read()
        self.assertIn('android:background="@android:color/transparent"', dlg_xml)
        self.assertIn('android:layout_height="wrap_content"', dlg_xml)

        with open(
            os.path.join(self.temp_dir, "smali_classes6/com/transsion/play/detail/fragment/BaseBottomDialogFragment.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            base_btm = f.read()
        self.assertIn("PortraitSettingsSheetHelper;->applyBottomDialogSurface(Landroid/view/View;)V", base_btm)

        with open(
            os.path.join(self.temp_dir, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            dl_main = f.read()
        self.assertNotIn("0x3f000000", dl_main)
        self.assertIn("const/4 v1, 0x0", dl_main)

        for sub_rel in (
            "smali_classes7/com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali",
            "smali_classes7/com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali",
        ):
            with open(os.path.join(self.temp_dir, sub_rel), "r", encoding="utf-8") as f:
                content = f.read()
            self.assertIn("PortraitSettingsSheetHelper;->applySheetSurface(Landroid/view/View;)V", content)
            self.assertIn("R$color;->bg_01", content)

        # With oled_mode disabled, base background stays #ff0b0b0f
        with open(os.path.join(self.temp_dir, "res/values/colors.xml"), "r", encoding="utf-8") as f:
            self.assertIn('<color name="bg_01">#ff0b0b0f</color>', f.read())

    def test_independent_oled_mode_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        oled_group = next((g for g in profile.patch_groups if g.id == "oled_mode"), None)
        self.assertIsNotNone(oled_group)
        self.assertTrue(oled_group.default)

        # Case 1: oled_mode enabled with default patches + upstream setting/app files
        dir_with_dark = os.path.join(self.temp_dir, "oled_with_dark")
        os.makedirs(os.path.join(dir_with_dark, "smali_classes7/com/transsion/usercenter/setting/adapter"), exist_ok=True)

        adapter_g_src = os.path.join(
            os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
            "scratch/apk_full/smali_classes7/com/transsion/usercenter/setting/adapter/g.smali",
        )
        if os.path.exists(adapter_g_src):
            shutil.copy2(
                adapter_g_src,
                os.path.join(dir_with_dark, "smali_classes7/com/transsion/usercenter/setting/adapter/g.smali"),
            )

        active = {g.id: g.default for g in profile.patch_groups}
        active["oled_mode"] = True
        PatchEngine.apply_patches(
            decompiled_dir=dir_with_dark,
            app_profile=profile,
            active_status=active,
        )

        # Runtime OledModeHelper files and Settings toggle wiring exist
        for rel in (
            "smali_classes2/app/patches/ui/OledModeHelper.smali",
            "smali_classes2/app/patches/ui/OledModeHelper$LifecycleCallbacks.smali",
            "smali_classes2/app/patches/ui/OledModeHelper$FragmentCallbacks.smali",
        ):
            self.assertTrue(os.path.exists(os.path.join(dir_with_dark, rel)), rel)

        # Ensure OledModeHelper never triggers premature DecorView/ActionBar creation before SplashScreen postSplashScreenTheme
        with open(
            os.path.join(dir_with_dark, "smali_classes2/app/patches/ui/OledModeHelper.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            oled_smali = f.read()
        self.assertIn("Landroid/view/Window;->peekDecorView()Landroid/view/View;", oled_smali)
        self.assertNotIn("Landroid/view/Window;->getDecorView()Landroid/view/View;", oled_smali)
        self.assertIn("Landroid/graphics/drawable/LayerDrawable;->setDrawable(ILandroid/graphics/drawable/Drawable;)V", oled_smali)

        # Base XML stays toggleable (#ff0b0b0f) so disabling OLED Mode in Settings restores default dark live
        for rel in ("res/values/colors.xml", "res/values-night/colors.xml"):
            with open(os.path.join(dir_with_dark, rel), "r", encoding="utf-8") as f:
                cxml = f.read()
            self.assertIn('<color name="bg_01">#ff0b0b0f</color>', cxml)
            self.assertIn('<color name="module_02">#ff141414</color>', cxml)

        with open(
            os.path.join(dir_with_dark, "smali_classes7/com/mymovie/MyApp.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            self.assertIn("OledModeHelper;->install(Landroid/app/Application;)V", f.read())

        with open(
            os.path.join(dir_with_dark, "smali_classes2/app/patches/ui/PortraitSettingsSheetHelper.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            self.assertIn("OledModeHelper;->resolveBgColor(Landroid/content/Context;)I", f.read())

        with open(
            os.path.join(dir_with_dark, "smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            setting_smali = f.read()
        self.assertIn("oledModeItem:Lvw/b;", setting_smali)
        self.assertIn('"OLED Mode"', setting_smali)
        self.assertNotIn('"Pure black background"', setting_smali)
        self.assertIn("OledModeHelper;->isEnabled(Landroid/content/Context;)Z", setting_smali)
        self.assertIn("OledModeHelper;->toggle(Landroid/app/Activity;)Z", setting_smali)

        if os.path.exists(adapter_g_src):
            with open(
                os.path.join(dir_with_dark, "smali_classes7/com/transsion/usercenter/setting/adapter/g.smali"),
                "r",
                encoding="utf-8",
            ) as f:
                self.assertIn("setTextWithString(Ljava/lang/CharSequence;)V", f.read())

        # Case 2: oled_mode enabled independently WITHOUT netflix_dark_theme
        dir_standalone = os.path.join(self.temp_dir, "oled_standalone")
        os.makedirs(os.path.join(dir_standalone, "res/values"), exist_ok=True)
        os.makedirs(os.path.join(dir_standalone, "res/values-night"), exist_ok=True)
        with open(os.path.join(dir_standalone, "res/values/colors.xml"), "w", encoding="utf-8") as f:
            f.write('<resources><color name="bg_01">@color/white</color></resources>\n')
        with open(os.path.join(dir_standalone, "res/values-night/colors.xml"), "w", encoding="utf-8") as f:
            f.write('<resources><color name="bg_01">@color/gray_0</color><color name="gray_dark_00">#ff1c1e21</color></resources>\n')

        PatchEngine.apply_patches(
            decompiled_dir=dir_standalone,
            app_profile=profile,
            active_status={"oled_mode": True},
        )
        with open(os.path.join(dir_standalone, "res/values/colors.xml"), "r", encoding="utf-8") as f:
            self.assertIn('<color name="bg_01">#ff0b0b0f</color>', f.read())
        with open(os.path.join(dir_standalone, "res/values-night/colors.xml"), "r", encoding="utf-8") as f:
            c_night = f.read()
            self.assertIn('<color name="bg_01">#ff0b0b0f</color>', c_night)
            self.assertIn('<color name="gray_dark_00">#ff0b0b0f</color>', c_night)
        self.assertTrue(
            os.path.exists(os.path.join(dir_standalone, "smali_classes2/app/patches/ui/OledModeHelper.smali"))
        )

    def test_downloaded_skip_seekbar_next_ep_and_action_bar(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        active = {g.id: g.default for g in profile.patch_groups}

        dir_player = os.path.join(self.temp_dir, "player_v2_fixes")
        mock_smali = {
            "smali_classes7/com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali": (
                ".class public Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;\n"
                ".super Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;\n"
                ".method public initViewData()V\n"
                "    .locals 7\n"
                "    sget v6, Lcom/tn/lib/widget/R$color;->gray_dark_00:I\n"
                "    :cond_3\n"
                "    iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali": (
                ".class public Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;\n"
                ".super Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;\n"
                ".method public initViewData()V\n"
                "    .locals 6\n"
                "    sget v4, Lcom/tn/lib/widget/R$color;->gray_dark_00:I\n"
                "    :cond_0\n"
                "    iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes6/com/transsion/play/detail/fragment/BaseBottomDialogFragment.smali": (
                ".class public abstract Lcom/transsion/play/detail/fragment/BaseBottomDialogFragment;\n"
                ".super Lcom/transsion/baseui/fragment/PageStatusFragment;\n"
                ".method public onCreateAnimation(IZI)Landroid/view/animation/Animation;\n"
                "    .locals 0\n"
                "    const/4 p1, 0x0\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali": (
                ".class public Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;\n"
                ".super Lcom/transsion/baseui/dialog/BaseDialog;\n"
                ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;\n"
                "    .locals 3\n"
                "    iget-boolean v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->p:Z\n\n"
                "    if-eqz v1, :cond_0\n\n"
                "    const/high16 v1, 0x3f000000    # 0.5f\n\n"
                "    goto :goto_0\n\n"
                "    :cond_0\n"
                "    const/4 v1, 0x0\n\n"
                "    :goto_0\n"
                "    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V\n"
                "    const/4 v2, 0x0\n\n"
                "    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
                "    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V\n\n"
                "    :cond_2\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali": (
                ".class public Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n"
                ".method public constructor <init>()V\n"
                "    .locals 2\n"
                "    const/16 v0, 0x14\n\n"
                "    iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->J:I\n"
                "    return-void\n"
                ".end method\n"
                ".method private final Y0()I\n"
                "    .locals 2\n"
                "    add-int/lit8 v1, v1, 0x13\n"
                "    return v1\n"
                ".end method\n"
                ".method private final startLoading()V\n"
                "    .locals 2\n"
                "    return-void\n"
                ".end method\n"
                ".method private final hideLoading()V\n"
                "    .locals 2\n"
                "    return-void\n"
                ".end method\n"
                ".method private static final i1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Lcom/transsnet/downloader/bean/DownloadListBean;)Lkotlin/Unit;\n"
                "    .locals 17\n"
                "    invoke-static/range {v6 .. v16}, Lcom/transsnet/downloader/util/DownloadUtil;->y(Lcom/transsnet/downloader/util/DownloadUtil;Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Ljava/util/List;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-direct {v0, v1, v2}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->y1(Ljava/util/List;Z)V\n\n"
                "    return-object v0\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1.smali": (
                ".class final Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;\n"
                ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 20\n"
                "    check-cast v11, Lkotlinx/coroutines/flow/c;\n\n"
                "    iget-object v0, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->this$0:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
                "    :goto_1\n"
                "    check-cast v0, Lcom/tn/lib/net/bean/BaseDto;\n\n"
                "    return-object v0\n"
                ".end method\n"
            ),
            "res/layout/long_vod_view_player.xml": (
                '<androidx.constraintlayout.widget.ConstraintLayout android:id="@id/clPlayer" '
                'xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">'
                '<androidx.appcompat.widget.AppCompatTextView android:id="@id/tv_center_progress" android:visibility="gone" />'
                '<androidx.appcompat.widget.AppCompatTextView android:textColor="@color/white" android:id="@id/tvPressSpeed" android:background="@drawable/bg_radius4_black60" android:text="2x" />'
                '</androidx.constraintlayout.widget.ConstraintLayout>'
            ),
        }
        for rel, body in mock_smali.items():
            full = os.path.join(dir_player, rel)
            os.makedirs(os.path.dirname(full), exist_ok=True)
            with open(full, "w", encoding="utf-8") as f:
                f.write(body)

        PatchEngine.apply_patches(
            decompiled_dir=dir_player,
            app_profile=profile,
            active_status=active,
        )

        # 1. Downloaded badge vector drawable copied
        icon_path = os.path.join(dir_player, "res/drawable/ic_downloaded_completed.xml")
        self.assertTrue(os.path.exists(icon_path))
        with open(icon_path, "r", encoding="utf-8") as f:
            self.assertIn('strokeColor="#F2FFFFFF"', f.read())

        # 2. PlayerV2FixesHelper has normalized seekbar sync, Downloaded badge, and Always-Disabled Next Ep / All
        with open(os.path.join(dir_player, "smali_classes2/app/patches/ui/PlayerV2FixesHelper.smali"), "r", encoding="utf-8") as f:
            helper_smali = f.read()
        self.assertIn("getMaxProgress", helper_smali)
        self.assertIn('"q2"', helper_smali)
        self.assertIn("Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V", helper_smali)
        self.assertIn("applyDownloadedBadge", helper_smali)
        self.assertIn('"Downloaded"', helper_smali)
        self.assertIn('"ic_downloaded_completed"', helper_smali)
        self.assertIn("syncOnlineNextEpisodeState", helper_smali)
        self.assertNotIn('"recycler_view_ep"', helper_smali)

        # 3. DoubleTapHelper offline skip falls back when position <= 0
        with open(os.path.join(dir_player, "smali_classes6/com/transsion/player/longvideo/ui/DoubleTapHelper.smali"), "r", encoding="utf-8") as f:
            dt_smali = f.read()
        self.assertIn("if-gtz v0, :cond_a", dt_smali)

        # 4. Local layer J0() keeps tvPlayNext visible & syncs disabled look
        with open(os.path.join(dir_player, "smali_classes6/com/transsion/postdetail/layer/local/a0.smali"), "r", encoding="utf-8") as f:
            a0_smali = f.read()
        j0_start = a0_smali.index(".method private final J0()V")
        j0_end = a0_smali.index(".end method", j0_start)
        j0_body = a0_smali[j0_start:j0_end]
        self.assertIn("syncLocalEpisodeNav", j0_body)
        self.assertNotIn("0x8", j0_body)

        # 5. Online LongVodPlayerView keeps tvPlayNext visible in hasNextEpisode and f2()
        with open(os.path.join(dir_player, "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali"), "r", encoding="utf-8") as f:
            lvp_smali = f.read()
        hne_start = lvp_smali.index(".method public hasNextEpisode(Z)V")
        hne_end = lvp_smali.index(".end method", hne_start)
        self.assertIn("syncOnlineNextEpisodeState", lvp_smali[hne_start:hne_end])
        f2_start = lvp_smali.index(".method private final f2(Z)V")
        f2_end = lvp_smali.index(".end method", f2_start)
        self.assertIn("syncOnlineNextEpisodeState", lvp_smali[f2_start:f2_end])

        # 6. Episode fast loading cache, 50-per-page, parallel fetch & rock-solid fl_loading
        with open(os.path.join(dir_player, "smali_classes2/app/patches/downloader/DownloadSpeedHelper.smali"), "r", encoding="utf-8") as f:
            speed_smali = f.read()
        self.assertIn("tryGetCachedOrJoinBlocking", speed_smali)
        self.assertIn("prefetchResolutions", speed_smali)
        self.assertIn("syncLoadingView", speed_smali)
        self.assertIn("filterByTabResolution", speed_smali)
        store_start = speed_smali.index(".method private static storeBean(")
        store_end = speed_smali.index(".end method", store_start)
        self.assertNotIn("DownloadListBean;->getResolution", speed_smali[store_start:store_end])

        with open(os.path.join(dir_player, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment.smali"), "r", encoding="utf-8") as f:
            main_dl_smali = f.read()
        self.assertIn("DownloadSpeedHelper;->syncLoadingView", main_dl_smali)
        self.assertIn("DownloadResourcesDetectorViewModel;->j(", main_dl_smali)

        with open(os.path.join(dir_player, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali"), "r", encoding="utf-8") as f:
            grp_dl_smali = f.read()
        self.assertIn("const/16 v0, 0x32", grp_dl_smali)
        self.assertIn("add-int/lit8 v1, v1, 0x31", grp_dl_smali)
        self.assertIn("DownloadSpeedHelper;->markGroupLoading", grp_dl_smali)
        self.assertIn("DownloadSpeedHelper;->filterByTabResolution", grp_dl_smali)

        with open(os.path.join(dir_player, "smali_classes7/com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1.smali"), "r", encoding="utf-8") as f:
            dl_vm_smali = f.read()
        self.assertIn("DownloadSpeedHelper;->tryGetCachedOrJoinBlocking", dl_vm_smali)
        self.assertIn("DownloadSpeedHelper;->onDtoReceived", dl_vm_smali)

        # 7. Download dialog stays open on player tap & passes outside touches through
        with open(os.path.join(dir_player, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali"), "r", encoding="utf-8") as f:
            dl_dlg_smali = f.read()
        self.assertIn("setCanceledOnTouchOutside(Z)V", dl_dlg_smali)
        self.assertIn("or-int/lit8 v2, v2, 0x20", dl_dlg_smali)

        # 8. 2x badge bordered pill & app text color across vertical & horizontal online/local players
        for layout_rel in (
            "res/layout/long_vod_view_player.xml",
            "res/layout/layout_local_video_portrait.xml",
            "res/layout/layout_local_video_land.xml",
            "res/layout/layout_local_video_middle.xml",
        ):
            with open(os.path.join(dir_player, layout_rel), "r", encoding="utf-8") as f:
                txt = f.read()
            self.assertIn("@drawable/bg_timeline_preview_pill", txt)
            self.assertIn("@color/text_01", txt)

        # 9. Unified sheet close cross & top/bottom borders + Description homepage-style cards
        for sheet_xml in (
            "res/layout/fragment_download_res_group_main.xml",
            "res/layout/fragment_all_episodes.xml",
            "res/layout/fragment_seasons.xml",
            "res/layout/fragment_download_audio_track.xml",
            "res/layout/fragment_video_detail_seasons.xml",
            "res/layout/fragment_subject_detail_info_dialog.xml",
        ):
            with open(os.path.join(dir_player, sheet_xml), "r", encoding="utf-8") as f:
                sxml = f.read()
            self.assertIn("#18FFFFFF", sxml)
            self.assertIn("#1AFFFFFF", sxml)
            self.assertIn("@mipmap/video_detail_ic_dialog_close", sxml)
            self.assertIn("@drawable/bg_sheet_row_ripple", sxml)
            self.assertIn('android:padding="12.0dp"', sxml)

        with open(os.path.join(dir_player, "res/layout/fragment_subject_detail_info_dialog.xml"), "r", encoding="utf-8") as f:
            info_xml = f.read()
        self.assertIn("com.transsion.baseui.widget.RoundedConstraintLayout", info_xml)
        self.assertIn("@drawable/bg_filter_poster_card_border", info_xml)
        with open(os.path.join(dir_player, "res/layout/view_info_extend_layout.xml"), "r", encoding="utf-8") as f:
            self.assertIn("@drawable/bg_detail_surface_card", f.read())
        with open(os.path.join(dir_player, "res/layout/adapter_crew.xml"), "r", encoding="utf-8") as f:
            crew_xml = f.read()
            self.assertIn("com.transsion.baseui.widget.RoundedConstraintLayout", crew_xml)
            self.assertIn("@drawable/bg_filter_poster_card_border", crew_xml)

    def test_independent_player_feed_filter_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        feed_group = next((g for g in profile.patch_groups if g.id == "filter_player_feed"), None)
        nsfw_group = next((g for g in profile.patch_groups if g.id == "block_nsfw_suggestions"), None)
        redesign_group = next((g for g in profile.patch_groups if g.id == "modern_video_player_redesign"), None)
        self.assertIsNotNone(feed_group)
        self.assertIsNotNone(nsfw_group)
        self.assertIsNotNone(redesign_group)
        self.assertTrue(feed_group.default)

        fy_src = os.path.join(
            os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
            "patches/com.community.newroom/base/smali_classes6/com/transsion/moviedetail/fragment/ForYouFragment.smali",
        )

        # Case 1: Standalone filter_player_feed=True with block_nsfw_suggestions=False & modern_video_player_redesign=False
        dir_standalone = os.path.join(self.temp_dir, "feed_filter_standalone")
        fy_dst = os.path.join(dir_standalone, "smali_classes6/com/transsion/moviedetail/fragment/ForYouFragment.smali")
        os.makedirs(os.path.dirname(fy_dst), exist_ok=True)
        shutil.copy2(fy_src, fy_dst)

        PatchEngine.apply_patches(
            decompiled_dir=dir_standalone,
            app_profile=profile,
            active_status={"filter_player_feed": True},
        )
        self.assertTrue(os.path.exists(os.path.join(dir_standalone, "smali_classes2/app/patches/ui/PlayerFeedFilterHelper.smali")))
        self.assertTrue(os.path.exists(os.path.join(dir_standalone, "assets/filter_data.b64.txt")))
        self.assertFalse(os.path.exists(os.path.join(dir_standalone, "smali/com/miku/filter/NsfwFilter.smali")))
        with open(fy_dst, "r", encoding="utf-8") as f:
            standalone_fy = f.read()
        self.assertEqual(standalone_fy.count("PlayerFeedFilterHelper;->filterFeedItems("), 1)
        self.assertEqual(standalone_fy.count("PlayerFeedFilterHelper;->shouldAutoLoadMoreOnEmpty("), 1)
        self.assertEqual(standalone_fy.count("PlayerFeedFilterHelper;->isAdultSubject("), 1)
        self.assertEqual(standalone_fy.count("PlayerFeedFilterHelper;->resetAutoLoadMoreState("), 1)

        # Re-applying with filter_player_feed=True must stay idempotent
        PatchEngine.apply_patches(
            decompiled_dir=dir_standalone,
            app_profile=profile,
            active_status={"filter_player_feed": True},
        )
        with open(fy_dst, "r", encoding="utf-8") as f:
            reapplied_fy = f.read()
        self.assertEqual(reapplied_fy.count("PlayerFeedFilterHelper;->filterFeedItems("), 1)
        self.assertEqual(reapplied_fy.count("PlayerFeedFilterHelper;->shouldAutoLoadMoreOnEmpty("), 1)

        # Case 2: Toggling filter_player_feed=False while block_nsfw_suggestions=True & modern_video_player_redesign=True
        # leaves ForYouFragment unfiltered by PlayerFeedFilterHelper AND updates NsfwFilter for comma genres/tags/fields
        dir_toggled_off = os.path.join(self.temp_dir, "feed_filter_off")
        PatchEngine.apply_patches(
            decompiled_dir=dir_toggled_off,
            app_profile=profile,
            active_status={
                "clean_video_details": True,
                "block_nsfw_suggestions": True,
                "modern_video_player_redesign": True,
                "filter_player_feed": False,
            },
        )
        with open(os.path.join(dir_toggled_off, "smali_classes6/com/transsion/moviedetail/fragment/ForYouFragment.smali"), "r", encoding="utf-8") as f:
            off_fy = f.read()
        self.assertNotIn("PlayerFeedFilterHelper", off_fy)
        with open(os.path.join(dir_toggled_off, "smali/com/miku/filter/NsfwFilter.smali"), "r", encoding="utf-8") as f:
            nsfw_smali = f.read()
        self.assertIn("matchesDelimitedSet(Ljava/lang/String;Ljava/util/Set;)Z", nsfw_smali)
        self.assertIn("checkExtraSubjectFields(Ljava/lang/Object;Ljava/lang/Class;)Z", nsfw_smali)

        # Case 3: Both enabled together (default config) keeps redesign + feed filter working cleanly together
        dir_combined = os.path.join(self.temp_dir, "feed_filter_combined")
        PatchEngine.apply_patches(
            decompiled_dir=dir_combined,
            app_profile=profile,
            active_status={g.id: g.default for g in profile.patch_groups},
        )
        with open(os.path.join(dir_combined, "smali_classes6/com/transsion/moviedetail/fragment/ForYouFragment.smali"), "r", encoding="utf-8") as f:
            combined_fy = f.read()
        self.assertIn("PlayerFeedFilterHelper;->filterFeedItems(", combined_fy)
        self.assertIn("PlayerFeedFilterHelper;->shouldAutoLoadMoreOnEmpty(", combined_fy)
        self.assertIn("invoke-direct {p0}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->I0()V", combined_fy)

    def test_loading_seek_buttons_and_auto_hide_sync_all_modes(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches/com.community.newroom/base")

        redesign_group = next((g for g in profile.patch_groups if g.id == "modern_video_player_redesign"), None)
        self.assertIsNotNone(redesign_group)
        self.assertIn("smali_classes2/app/patches/ui/PlayerControlsSyncHelper.smali", redesign_group.files)
        self.assertIn("smali_classes2/app/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable.smali", redesign_group.files)

        dir_sync = os.path.join(self.temp_dir, "player_controls_sync")
        target_files = [
            "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali",
            "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali",
            "smali_classes6/com/transsion/player/longvideo/ui/DoubleTapHelper.smali",
            "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali",
            "smali_classes6/com/transsion/postdetail/layer/local/a0.smali",
        ]
        for rel in target_files:
            src = os.path.join(base_dir, rel)
            dst = os.path.join(dir_sync, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)

        PatchEngine.apply_patches(
            decompiled_dir=dir_sync,
            app_profile=profile,
            active_status={"modern_video_player_redesign": True},
        )

        # Sync helper artifacts copied
        self.assertTrue(os.path.exists(os.path.join(dir_sync, "smali_classes2/app/patches/ui/PlayerControlsSyncHelper.smali")))
        self.assertTrue(os.path.exists(os.path.join(dir_sync, "smali_classes2/app/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable.smali")))

        # Online loading end preserves auto-hide runnable & syncs loading buttons
        with open(os.path.join(dir_sync, "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali"), "r", encoding="utf-8") as f:
            k_smali = f.read()
        on_loading_end = k_smali.split(".method public onLoadingEnd(Lao/e;)V")[1].split(".end method")[0]
        self.assertIn("PlayerControlsSyncHelper;->onOnlineLoadingEnded(Ljava/lang/Object;)V", on_loading_end)
        self.assertNotIn("removeCallbacksAndMessages", on_loading_end)

        # Online show/lock/hide wiring in LongVodPlayerView & mobile data warning removal
        with open(os.path.join(dir_sync, "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali"), "r", encoding="utf-8") as f:
            lp_smali = f.read()
        self.assertGreaterEqual(lp_smali.count("PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V"), 2)
        self.assertIn("PlayerControlsSyncHelper;->cancelAutoHide(Ljava/lang/Object;)V", lp_smali)
        self.assertIn("miku_disable_mobile_data_warning", lp_smali)
        self.assertNotIn("onPrepare2PlayVideo, is mobile , pause video", lp_smali)

        # Local player (Portrait/Middle & Landscape) loading end, resume, show/lock, hide wiring in a0
        with open(os.path.join(dir_sync, "smali_classes6/com/transsion/postdetail/layer/local/a0.smali"), "r", encoding="utf-8") as f:
            a0_smali = f.read()
        self.assertIn("PlayerControlsSyncHelper;->onLocalLoadingEnded(Ljava/lang/Object;)V", a0_smali)
        self.assertIn("PlayerControlsSyncHelper;->cancelAutoHide(Ljava/lang/Object;)V", a0_smali)
        self.assertGreaterEqual(a0_smali.count("PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V"), 3)

        # JioPlayerUiV2Helper: end action keeps seek/pause INVISIBLE (0x4), Portrait skip hides opposite seek, show restores & kicks
        with open(os.path.join(dir_sync, "smali_classes2/app/patches/ui/JioPlayerUiV2Helper$4.smali"), "r", encoding="utf-8") as f:
            jio4 = f.read()
        self.assertIn("const/4 v3, 0x4", jio4)
        self.assertNotIn("const/4 v3, 0x0", jio4)
        with open(os.path.join(dir_sync, "smali_classes2/app/patches/ui/JioPlayerUiV2Helper.smali"), "r", encoding="utf-8") as f:
            jio = f.read()
        self.assertIn("PlayerControlsSyncHelper;->restoreCenterButtonsOnShow(Landroid/view/View;)V", jio)
        self.assertIn("PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V", jio)
        self.assertIn(':cond_opp_port_fwd', jio)

        # PlayerV2FixesHelper + DoubleTapHelper: loading wrapper, native resume kick, local portrait/land skip isolation, safe reflection
        with open(os.path.join(dir_sync, "smali_classes2/app/patches/ui/PlayerV2FixesHelper.smali"), "r", encoding="utf-8") as f:
            fixes = f.read()
        self.assertIn("applyLoadingUiCore(Landroid/view/View;Z)V", fixes)
        self.assertIn("PlayerControlsSyncHelper;->syncLoadingButtons(Landroid/view/View;Z)V", fixes)
        self.assertIn(':cond_local_port_hide', fixes)
        with open(os.path.join(dir_sync, "smali_classes2/app/patches/ui/PlayerV2FixesHelper$15.smali"), "r", encoding="utf-8") as f:
            self.assertIn("PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V", f.read())
        with open(os.path.join(dir_sync, "smali_classes6/com/transsion/player/longvideo/ui/DoubleTapHelper.smali"), "r", encoding="utf-8") as f:
            dt = f.read()
        self.assertIn("DoubleTapHelper;->kickAutoHideSafe(Ljava/lang/Object;)V", dt)
        self.assertIn("app.patches.ui.PlayerControlsSyncHelper", dt)

        # Toggle safety: smooth_player_animations enabled alone without modern_video_player_redesign does not ship redesign helper
        dir_smooth_only = os.path.join(self.temp_dir, "smooth_only_toggle")
        os.makedirs(os.path.dirname(os.path.join(dir_smooth_only, "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali")), exist_ok=True)
        shutil.copy2(
            os.path.join(base_dir, "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali"),
            os.path.join(dir_smooth_only, "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali"),
        )
        PatchEngine.apply_patches(
            decompiled_dir=dir_smooth_only,
            app_profile=profile,
            active_status={"smooth_player_animations": True, "modern_video_player_redesign": False},
        )
        self.assertFalse(os.path.exists(os.path.join(dir_smooth_only, "smali_classes2/app/patches/ui/PlayerControlsSyncHelper.smali")))
        with open(os.path.join(dir_smooth_only, "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali"), "r", encoding="utf-8") as f:
            pa = f.read()
        self.assertIn("onLoadingChanged(Landroid/view/View;Landroid/view/View;Landroid/view/View;ZZ)V", pa)
        self.assertNotIn("PlayerControlsSyncHelper", pa)

    def test_modern_dialogs_redesign(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches/com.community.newroom/base")
        decompiled_src = os.path.join(repo_root, "scratch/apk_full")

        group = next((g for g in profile.patch_groups if g.id == "modern_dialogs_redesign"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_dialogs_redesign.py"])

        # Ensure every mapped overlay exists and does not collide with rounded_corners_ui
        rounded_group = next((g for g in profile.patch_groups if g.id == "rounded_corners_ui"), None)
        self.assertIsNotNone(rounded_group)
        self.assertEqual(set(group.files.keys()) & set(rounded_group.files.keys()), set())
        for rel in group.files:
            self.assertTrue(os.path.isfile(os.path.join(base_dir, rel)), f"Missing overlay file: {rel}")

        dir_dialogs = os.path.join(self.temp_dir, "modern_dialogs_test")
        smali_targets = [
            "smali_classes7/vw/a.smali",
            "smali_classes7/com/transsion/usercenter/setting/adapter/a.smali",
            "smali_classes7/com/transsion/usercenter/setting/adapter/c.smali",
            "smali_classes7/com/transsion/usercenter/setting/dialog/LocaleLanguageListDialog.smali",
            "smali_classes7/com/transsnet/downloader/dialog/DownloadConfirmDialog.smali",
            "smali_classes7/com/transsnet/downloader/dialog/DownloadMoreDialog.smali",
            "smali_classes7/com/transsnet/downloader/dialog/l.smali",
            "smali_classes7/com/transsnet/downloader/dialog/ClearHistoryDialog.smali",
            "smali_classes7/com/transsnet/downloader/view/DownloadingTipsDialogFragment.smali",
            "smali_classes7/com/transsnet/downloader/dialog/RequestAuthorizationDialog.smali",
            "smali_classes7/com/transsnet/downloader/dialog/DownloadTaskControlManagerDialog.smali",
            "smali_classes7/com/transsnet/downloader/fragment/DownloadBottomAnalyzeFragment.smali",
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorAnalysingFragment.smali",
            "smali_classes7/com/transsnet/downloader/dialog/DownloadReDetectorSaveDialog.smali",
            "smali_classes7/com/transsnet/downloader/adapter/o.smali",
            "smali_classes7/com/transsnet/downloader/adapter/q.smali",
            "smali_classes4/com/tn/lib/view/StateView.smali",
            "smali_classes7/ly/g.smali",
        ]
        for rel in smali_targets:
            src = os.path.join(decompiled_src, rel)
            dst = os.path.join(dir_dialogs, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)

        PatchEngine.apply_patches(
            decompiled_dir=dir_dialogs,
            app_profile=profile,
            active_status={"rounded_corners_ui": True, "modern_dialogs_redesign": True},
        )

        # Shared hook-written layouts & drawables take modern dark glass + capsule pills
        with open(os.path.join(dir_dialogs, "res/layout/dialog_download_more.xml"), "r", encoding="utf-8") as f:
            more_xml = f.read()
        self.assertIn("@drawable/bg_modern_bottom_sheet", more_xml)
        self.assertIn("@drawable/bg_modern_pill_secondary", more_xml)
        self.assertIn("@id/recycler_view", more_xml)
        self.assertIn("@id/tv_cancel", more_xml)

        with open(os.path.join(dir_dialogs, "res/drawable/libui_common_dialog_bg.xml"), "r", encoding="utf-8") as f:
            dlg_bg = f.read()
        self.assertIn("@color/bg_01", dlg_bg)
        self.assertIn("#1affffff", dlg_bg)

        with open(os.path.join(dir_dialogs, "res/drawable/bg_shape_confirm_dialog_btn.xml"), "r", encoding="utf-8") as f:
            confirm_btn_bg = f.read()
        self.assertIn("#22ffffff", confirm_btn_bg)
        self.assertIn("999.0dp", confirm_btn_bg)

        with open(os.path.join(dir_dialogs, "res/layout/dialog_request_authorization.xml"), "r", encoding="utf-8") as f:
            auth_xml = f.read()
        self.assertIn("@drawable/bg_modern_bottom_sheet", auth_xml)
        self.assertIn("@drawable/ic_modern_bg_download", auth_xml)
        self.assertIn("@drawable/bg_modern_pill_crimson", auth_xml)
        self.assertNotIn("MovieBox", auth_xml)

        with open(os.path.join(dir_dialogs, "res/layout/dialog_download_task_control_manager_layout.xml"), "r", encoding="utf-8") as f:
            ctrl_xml = f.read()
        self.assertIn("@drawable/bg_modern_bottom_sheet", ctrl_xml)
        self.assertIn("@drawable/bg_modern_sheet_option_card", ctrl_xml)
        self.assertIn("@drawable/bg_modern_pill_secondary", ctrl_xml)

        # Static layout overlays copied and preserve ViewBinding IDs
        with open(os.path.join(dir_dialogs, "res/layout/dialog_locale_language.xml"), "r", encoding="utf-8") as f:
            lang_xml = f.read()
        self.assertIn("@drawable/bg_modern_bottom_sheet", lang_xml)
        self.assertIn("@drawable/bg_modern_pill_secondary", lang_xml)

        with open(os.path.join(dir_dialogs, "res/layout/dialog_download_confirm.xml"), "r", encoding="utf-8") as f:
            cfm_xml = f.read()
        self.assertIn("@drawable/bg_modern_bottom_sheet", cfm_xml)
        self.assertIn("@drawable/bg_modern_pill_secondary", cfm_xml)
        self.assertIn("@drawable/bg_modern_pill_crimson", cfm_xml)

        # Smali hooks wired cleanly and vw/a.c exposed
        with open(os.path.join(dir_dialogs, "smali_classes7/vw/a.smali"), "r", encoding="utf-8") as f:
            self.assertIn(".field public c:Z", f.read())
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsion/usercenter/setting/adapter/a.smali"), "r", encoding="utf-8") as f:
            self.assertIn("DialogRedesignHelper;->bindLanguageOption(", f.read())
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsion/usercenter/setting/adapter/c.smali"), "r", encoding="utf-8") as f:
            self.assertIn("DialogRedesignHelper;->bindLanguageOption(", f.read())
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsion/usercenter/setting/dialog/LocaleLanguageListDialog.smali"), "r", encoding="utf-8") as f:
            ld_smali = f.read()
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", ld_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", ld_smali)
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", ld_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/DownloadConfirmDialog.smali"), "r", encoding="utf-8") as f:
            dc_smali = f.read()
            self.assertIn("DialogRedesignHelper;->styleConfirmButtons(", dc_smali)
            self.assertIn("BottomDialogTheme", dc_smali)
            self.assertIn("onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;", dc_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", dc_smali)
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", dc_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/DownloadMoreDialog.smali"), "r", encoding="utf-8") as f:
            dm_smali = f.read()
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", dm_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", dm_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/l.smali"), "r", encoding="utf-8") as f:
            self.assertIn("DialogRedesignHelper;->bindMoreActionItem(", f.read())
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/ClearHistoryDialog.smali"), "r", encoding="utf-8") as f:
            self.assertIn("DialogRedesignHelper;->styleClearHistoryViews(", f.read())
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/RequestAuthorizationDialog.smali"), "r", encoding="utf-8") as f:
            ra_smali = f.read()
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", ra_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", ra_smali)
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", ra_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/DownloadTaskControlManagerDialog.smali"), "r", encoding="utf-8") as f:
            ctrl_smali = f.read()
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", ctrl_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", ctrl_smali)
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", ctrl_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/view/DownloadingTipsDialogFragment.smali"), "r", encoding="utf-8") as f:
            tips_smali = f.read()
            self.assertIn("const/4 p1, -0x2", tips_smali)
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", tips_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/fragment/DownloadBottomAnalyzeFragment.smali"), "r", encoding="utf-8") as f:
            ana_smali = f.read()
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", ana_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", ana_smali)
        with open(os.path.join(dir_dialogs, "smali_classes4/com/tn/lib/view/StateView.smali"), "r", encoding="utf-8") as f:
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", f.read())
        with open(os.path.join(dir_dialogs, "smali_classes7/ly/g.smali"), "r", encoding="utf-8") as f:
            g_smali = f.read()
            self.assertIn("miku_single_real_speed", g_smali)
            self.assertNotIn('const-string v0, "+"', g_smali)
        with open(os.path.join(dir_dialogs, "res/layout/layout_download_res_path_setting_content.xml"), "r", encoding="utf-8") as f:
            save_sheet_xml = f.read()
            self.assertIn("@drawable/bg_modern_bottom_sheet", save_sheet_xml)
            self.assertIn("@drawable/bg_modern_sheet_handle", save_sheet_xml)
            self.assertIn("@drawable/bg_modern_pill_crimson", save_sheet_xml)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/dialog/DownloadReDetectorSaveDialog.smali"), "r", encoding="utf-8") as f:
            save_smali = f.read()
            self.assertIn("const/4 v2, -0x2", save_smali)
            self.assertNotIn("DownloadReDetectorSaveDialog;->x0()I", save_smali)
            self.assertIn("DialogRedesignHelper;->applySheetWindowChrome(", save_smali)
            self.assertIn("DialogRedesignHelper;->applySheetSurface(", save_smali)
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", save_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/adapter/o.smali"), "r", encoding="utf-8") as f:
            album_adapter_smali = f.read()
            self.assertIn("miku_save_album_option_style", album_adapter_smali)
            self.assertIn("v_phone_storage_album_bg", album_adapter_smali)
            self.assertIn("DialogRedesignHelper;->attachPressBounce(", album_adapter_smali)
        with open(os.path.join(dir_dialogs, "smali_classes7/com/transsnet/downloader/adapter/q.smali"), "r", encoding="utf-8") as f:
            sd_adapter_smali = f.read()
            self.assertIn("miku_save_sdcard_option_style", sd_adapter_smali)
            self.assertIn("v_sd_bg", sd_adapter_smali)

        # Toggle safety: rounded_corners_ui without modern_dialogs_redesign leaves DialogRedesignHelper unapplied
        dir_off = os.path.join(self.temp_dir, "modern_dialogs_off_test")
        for rel in smali_targets:
            dst = os.path.join(dir_off, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(os.path.join(decompiled_src, rel), dst)
        PatchEngine.apply_patches(
            decompiled_dir=dir_off,
            app_profile=profile,
            active_status={"rounded_corners_ui": True, "modern_dialogs_redesign": False},
        )
        self.assertFalse(os.path.exists(os.path.join(dir_off, "smali_classes8/app/patches/ui/DialogRedesignHelper.smali")))
        with open(os.path.join(dir_off, "smali_classes7/com/transsnet/downloader/dialog/DownloadConfirmDialog.smali"), "r", encoding="utf-8") as f:
            self.assertNotIn("DialogRedesignHelper", f.read())

    def test_set_local_app_version_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)

        group = next((g for g in profile.patch_groups if g.id == "set_local_app_version"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_local_app_version.py"])
        self.assertEqual(group.files, {})

        # Case 1: Standalone enabled updates apktool.yml & plain XML attributes without altering server classes
        dir_on = os.path.join(self.temp_dir, "local_version_on")
        os.makedirs(dir_on, exist_ok=True)
        with open(os.path.join(dir_on, "apktool.yml"), "w", encoding="utf-8") as f:
            f.write(
                "version: 3.0.3\n"
                "apkFileName: MovieBox_4.0.apk\n"
                "versionInfo:\n"
                "  versionCode: 90020128\n"
                "  versionName: 4.0.02.0903.02\n"
            )
        with open(os.path.join(dir_on, "AndroidManifest.xml"), "w", encoding="utf-8") as f:
            f.write(
                '<?xml version="1.0" encoding="utf-8"?>\n'
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android" '
                'package="com.community.newroom" android:versionCode="90020128" android:versionName="4.0.02.0903.02">\n'
                "    <application/>\n"
                "</manifest>\n"
            )

        prev_offline = os.environ.get("MIKU_OFFLINE")
        prev_code = os.environ.get("MIKU_VERSION_CODE")
        prev_name = os.environ.get("MIKU_VERSION_NAME")
        prev_build = os.environ.get("MIKU_BUILD_NUMBER")
        try:
            os.environ["MIKU_OFFLINE"] = "1"
            os.environ["MIKU_VERSION_CODE"] = "90020130"
            os.environ.pop("MIKU_VERSION_NAME", None)
            os.environ.pop("MIKU_BUILD_NUMBER", None)

            PatchEngine.apply_patches(
                decompiled_dir=dir_on,
                app_profile=profile,
                active_status={"set_local_app_version": True},
            )
            pkg, ver_name, ver_code = ApktoolRunner.parse_package_and_version(dir_on)
            self.assertEqual((pkg, ver_name, ver_code), ("com.community.newroom", "2.3.0", "90020130"))
            with open(os.path.join(dir_on, "apktool.yml"), "r", encoding="utf-8") as f:
                yml = f.read()
            self.assertEqual(yml.count("versionInfo:"), 1)
            self.assertIn("  versionCode: 90020130\n", yml)
            self.assertIn("  versionName: 2.3.0\n", yml)
            with open(os.path.join(dir_on, "AndroidManifest.xml"), "r", encoding="utf-8") as f:
                xml = f.read()
            self.assertIn('android:versionCode="90020130"', xml)
            self.assertIn('android:versionName="2.3.0"', xml)
            self.assertFalse(os.path.exists(os.path.join(dir_on, "smali_classes5/com/transsion/core/utils/a.smali")))

            # Idempotent re-apply keeps single versionInfo block
            PatchEngine.apply_patches(
                decompiled_dir=dir_on,
                app_profile=profile,
                active_status={"set_local_app_version": True},
            )
            with open(os.path.join(dir_on, "apktool.yml"), "r", encoding="utf-8") as f:
                self.assertEqual(f.read().count("versionInfo:"), 1)

            # Case 2: Toggling OFF leaves apktool.yml untouched even while server spoofing is active
            dir_off = os.path.join(self.temp_dir, "local_version_off")
            os.makedirs(dir_off, exist_ok=True)
            with open(os.path.join(dir_off, "apktool.yml"), "w", encoding="utf-8") as f:
                f.write("version: 3.0.3\nversionInfo:\n  versionCode: 90020128\n  versionName: 4.0.02.0903.02\n")
            with open(os.path.join(dir_off, "AndroidManifest.xml"), "w", encoding="utf-8") as f:
                f.write('<manifest package="com.community.newroom"/>\n')
            PatchEngine.apply_patches(
                decompiled_dir=dir_off,
                app_profile=profile,
                active_status={"set_local_app_version": False, "spoof_app_version": True},
            )
            _, off_name, off_code = ApktoolRunner.parse_package_and_version(dir_off)
            self.assertEqual((off_name, off_code), ("4.0.02.0903.02", "90020128"))

            # Case 3: Combined with spoof_app_version & bypass_download_stream_ads keeps server versions intact
            dir_comb = os.path.join(self.temp_dir, "local_version_combined")
            os.makedirs(dir_comb, exist_ok=True)
            with open(os.path.join(dir_comb, "apktool.yml"), "w", encoding="utf-8") as f:
                f.write("version: 3.0.3\napkFileName: MovieBox_4.0.apk\n")
            with open(os.path.join(dir_comb, "AndroidManifest.xml"), "wb") as f:
                f.write(b"\x03\x00\x08\x00binary")
            PatchEngine.apply_patches(
                decompiled_dir=dir_comb,
                app_profile=profile,
                active_status={
                    "set_local_app_version": True,
                    "spoof_app_version": True,
                    "bypass_download_stream_ads": True,
                },
            )
            _, comb_name, comb_code = ApktoolRunner.parse_package_and_version(dir_comb)
            self.assertEqual((comb_name, comb_code), ("2.3.0", "90020130"))
            with open(os.path.join(dir_comb, "AndroidManifest.xml"), "rb") as f:
                self.assertEqual(f.read(), b"\x03\x00\x08\x00binary")
            with open(os.path.join(dir_comb, "smali_classes2/com/blankj/utilcode/util/c.smali"), "r", encoding="utf-8") as f:
                self.assertIn('"99.9.99"', f.read())
            with open(os.path.join(dir_comb, "smali_classes5/com/transsion/core/utils/a.smali"), "r", encoding="utf-8") as f:
                self.assertIn('"4.0.04.1127.03"', f.read())
            with open(os.path.join(dir_comb, "smali_classes4/pg/b.smali"), "r", encoding="utf-8") as f:
                self.assertIn('"4.0.04.1127.03"', f.read())

            # Case 4: Universal monotonic time-based versionCode (no explicit MIKU_VERSION_CODE) & online sync
            dir_ci = os.path.join(self.temp_dir, "local_version_ci")
            os.makedirs(dir_ci, exist_ok=True)
            with open(os.path.join(dir_ci, "apktool.yml"), "w", encoding="utf-8") as f:
                f.write("version: 3.0.3\nversionInfo:\n  versionCode: 90020128\n  versionName: 4.0.02.0903.02\n")
            os.environ.pop("MIKU_VERSION_CODE", None)
            os.environ["MIKU_BUILD_NUMBER"] = "24"
            PatchEngine.apply_patches(
                decompiled_dir=dir_ci,
                app_profile=profile,
                active_status={"set_local_app_version": True},
            )
            _, ci_name, ci_code = ApktoolRunner.parse_package_and_version(dir_ci)
            self.assertEqual(ci_name, "2.3.0")
            self.assertGreaterEqual(int(ci_code), 900_000_000)
            self.assertLessEqual(int(ci_code), 2_147_483_647)

            # Mock online release sync ensuring local build >= remote versionCode and synced versionName
            import email.message, importlib.util, io, json, unittest.mock, urllib.error
            hook_spec = importlib.util.spec_from_file_location(
                "patch_local_app_version_mod",
                os.path.join(
                    os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                    "patches/com.community.newroom/hooks/patch_local_app_version.py",
                ),
            )
            hook_mod = importlib.util.module_from_spec(hook_spec)
            hook_spec.loader.exec_module(hook_mod)
            os.environ.pop("MIKU_OFFLINE", None)
            os.environ.pop("MIKU_BUILD_NUMBER", None)
            with unittest.mock.patch.object(
                hook_mod, "_fetch_latest_release_info", return_value=("2.2.0", 950_000_000)
            ):
                resolved_code, resolved_name = hook_mod.resolve_target_version()
            self.assertEqual(resolved_name, "2.2.0")
            self.assertGreaterEqual(int(resolved_code), 950_000_000)

            # Verify HEAD redirect tag extraction and preference over stale metadata JSON
            hdrs = email.message.Message()
            hdrs["Location"] = "https://github.com/naitiktuxx/miku-release/releases/tag/v2.3.2"
            redirect_err = urllib.error.HTTPError(
                hook_mod.LATEST_RELEASE_URL, 302, "Found", hdrs, None
            )
            fake_opener = unittest.mock.MagicMock()
            fake_opener.open.side_effect = redirect_err
            with unittest.mock.patch.object(hook_mod.urllib.request, "build_opener", return_value=fake_opener):
                self.assertEqual(hook_mod._fetch_redirect_version_name(), "2.3.2")

            class _FakeResp(io.BytesIO):
                def __enter__(self):
                    return self
                def __exit__(self, *args):
                    return False

            def _fake_urlopen(req, timeout=2.5):
                url = getattr(req, "full_url", str(req))
                if "raw.githubusercontent.com" in url:
                    return _FakeResp(json.dumps({"version": "2.3.0", "version_code": 903020076}).encode("utf-8"))
                raise urllib.error.HTTPError(url, 403, "rate limit", email.message.Message(), None)

            with unittest.mock.patch.object(hook_mod, "_fetch_redirect_version_name", return_value="2.3.1"):
                with unittest.mock.patch.object(hook_mod.urllib.request, "urlopen", side_effect=_fake_urlopen):
                    synced_name, synced_code = hook_mod._fetch_latest_release_info()
            self.assertEqual(synced_name, "2.3.1")
            self.assertEqual(synced_code, 903020076)
        finally:
            for k, v in (
                ("MIKU_OFFLINE", prev_offline),
                ("MIKU_VERSION_CODE", prev_code),
                ("MIKU_VERSION_NAME", prev_name),
                ("MIKU_BUILD_NUMBER", prev_build),
            ):
                if v is None:
                    os.environ.pop(k, None)
                else:
                    os.environ[k] = v

        ui_dir = os.path.join(
            os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
            "patches/com.community.newroom/base/smali_classes8/app/patches/ui",
        )
        with open(os.path.join(ui_dir, "MikuUpdateHelper.smali"), "r", encoding="utf-8") as f:
            update_smali = f.read()
        self.assertIn("compareDottedVersions(Ljava/lang/String;Ljava/lang/String;)I", update_smali)
        self.assertIn("parseVersionSegment(Ljava/lang/String;)J", update_smali)
        self.assertIn("if-lez p0, :cond_2", update_smali)
        self.assertIn('"cached_local_ver"', update_smali)
        self.assertIn('"cached_local_code"', update_smali)
        with open(os.path.join(ui_dir, "MikuUpdateHelper$1.smali"), "r", encoding="utf-8") as f:
            worker_smali = f.read()
        self.assertIn("tryFetchRedirectTag(Ljava/lang/String;)I", worker_smali)
        self.assertIn("https://github.com/naitiktuxx/miku-release/releases/latest", worker_smali)
        self.assertIn('"HEAD"', worker_smali)

    def test_modern_ranking_blur_header(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches/com.community.newroom/base")
        decompiled_src = os.path.join(repo_root, "scratch/apk_full")

        group = next((g for g in profile.patch_groups if g.id == "modern_ranking_blur_header"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_ranking_blur_header.py"])
        for rel in group.files:
            self.assertTrue(os.path.isfile(os.path.join(base_dir, rel)), f"Missing overlay file: {rel}")

        dir_rank = os.path.join(self.temp_dir, "modern_ranking_test")
        for rel in (
            "smali_classes5/com/transsion/home/fragment/rank/RankAllFragment.smali",
            "smali_classes5/com/transsion/home/fragment/rank/RankListFragment.smali",
        ):
            src = os.path.join(decompiled_src, rel)
            dst = os.path.join(dir_rank, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)

        PatchEngine.apply_patches(
            decompiled_dir=dir_rank,
            app_profile=profile,
            active_status={"modern_home_top_header": True, "modern_ranking_blur_header": True},
        )

        # Layout places blur target behind ProgressiveBlurHeaderView behind rank_all_title
        with open(os.path.join(dir_rank, "res/layout/fragment_rank_all.xml"), "r", encoding="utf-8") as f:
            rank_all_xml = f.read()
        self.assertLess(rank_all_xml.index('android:tag="miku_blur_target"'), rank_all_xml.index("ProgressiveBlurHeaderView"))
        self.assertLess(rank_all_xml.index("ProgressiveBlurHeaderView"), rank_all_xml.index("@id/rank_all_title"))

        with open(os.path.join(dir_rank, "res/layout/fragment_rank_list.xml"), "r", encoding="utf-8") as f:
            self.assertIn('android:clipToPadding="false"', f.read())

        # ProgressiveBlurHeaderView recognizes miku_blur_target
        with open(os.path.join(dir_rank, "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali"), "r", encoding="utf-8") as f:
            self.assertIn('"miku_blur_target"', f.read())

        # RankAllFragment wired transparent TitleLayout, bounce, header sizing, and Compose contentPadding (0xfa)
        with open(os.path.join(dir_rank, "smali_classes5/com/transsion/home/fragment/rank/RankAllFragment.smali"), "r", encoding="utf-8") as f:
            raf = f.read()
        self.assertIn("setTitleBackgroundColor(I)Lcom/tn/lib/view/TitleLayout;", raf)
        self.assertIn("setViewLineVisible(Z)Lcom/tn/lib/view/TitleLayout;", raf)
        self.assertIn("RankingBlurHelper;->setupHeaderAndBounce(", raf)
        self.assertIn("RankingBlurHelper;->getSidebarTopPaddingDp(", raf)
        self.assertIn("const/16 v16, 0xfa", raf)

        # RankListFragment applies full-bleed top clearance
        with open(os.path.join(dir_rank, "smali_classes5/com/transsion/home/fragment/rank/RankListFragment.smali"), "r", encoding="utf-8") as f:
            self.assertIn("RankingBlurHelper;->applyListTopPadding(", f.read())

        # Toggle off leaves Ranking untouched
        dir_off = os.path.join(self.temp_dir, "modern_ranking_off_test")
        src = os.path.join(decompiled_src, "smali_classes5/com/transsion/home/fragment/rank/RankAllFragment.smali")
        dst = os.path.join(dir_off, "smali_classes5/com/transsion/home/fragment/rank/RankAllFragment.smali")
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(src, dst)
        PatchEngine.apply_patches(
            decompiled_dir=dir_off,
            app_profile=profile,
            active_status={"modern_home_top_header": True, "modern_ranking_blur_header": False},
        )
        self.assertFalse(os.path.exists(os.path.join(dir_off, "smali_classes8/app/patches/ui/RankingBlurHelper.smali")))
        with open(dst, "r", encoding="utf-8") as f:
            self.assertNotIn("RankingBlurHelper", f.read())

    def test_local_download_player_play_pause_sync(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches/com.community.newroom/base")
        dir_local = os.path.join(self.temp_dir, "local_play_pause_sync")
        target_files = [
            "smali_classes2/app/patches/ui/JioPlayerSettingsHelper.smali",
            "smali_classes2/app/patches/ui/PlayerV2FixesHelper.smali",
            "smali_classes6/com/transsion/postdetail/layer/local/a0.smali",
            "smali_classes6/com/transsion/postdetail/layer/local/u0.smali",
            "smali_classes6/com/transsion/postdetail/layer/local/LocalVideoMiddleLayer.smali",
        ]
        for rel in target_files:
            src = os.path.join(base_dir, rel)
            dst = os.path.join(dir_local, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)

        PatchEngine.apply_patches(
            decompiled_dir=dir_local,
            app_profile=profile,
            active_status={"modern_video_player_redesign": True},
        )

        # Offline ConstraintLayout$b brightness/volume slider positioning (no ConstraintLayout$LayoutParams crash)
        with open(os.path.join(dir_local, "smali_classes2/app/patches/ui/JioPlayerSettingsHelper.smali"), "r", encoding="utf-8") as f:
            jio_settings = f.read()
        self.assertIn("Landroidx/constraintlayout/widget/ConstraintLayout$b;->i:I", jio_settings)
        self.assertIn("Landroidx/constraintlayout/widget/ConstraintLayout$b;->t:I", jio_settings)
        self.assertNotIn("Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;", jio_settings)

        # Landscape u0.u2(Z) restores classic button sync via onLocalLandPlayPauseChanged
        with open(os.path.join(dir_local, "smali_classes6/com/transsion/postdetail/layer/local/u0.smali"), "r", encoding="utf-8") as f:
            u0_smali = f.read()
        u0_u2 = u0_smali.split(".method public u2(Z)V")[1].split(".end method")[0]
        self.assertIn("PlayerV2FixesHelper;->onLocalLandPlayPauseChanged(Ljava/lang/Object;Landroid/view/View;Z)V", u0_u2)
        self.assertNotIn("onLocalLoadingChanged", u0_u2)

        # Base a0.onIsPlayingChanged(Z) remains clean (no buffering flicker) and a0.u2 delegates updateLocalPlayPauseMorph
        with open(os.path.join(dir_local, "smali_classes6/com/transsion/postdetail/layer/local/a0.smali"), "r", encoding="utf-8") as f:
            a0_smali = f.read()
        a0_u2 = a0_smali.split(".method public u2(Z)V")[1].split(".end method")[0]
        self.assertIn("PlayerV2FixesHelper;->updateLocalPlayPauseMorph(Landroid/view/View;Z)V", a0_u2)
        a0_ipc = a0_smali.split(".method public onIsPlayingChanged(Z)V")[1].split(".end method")[0]
        self.assertNotIn("onLocalIsPlayingChanged", a0_ipc)

        # PlayerV2FixesHelper restores classic ic_player_pause/play and clean progress sync
        with open(os.path.join(dir_local, "smali_classes2/app/patches/ui/PlayerV2FixesHelper.smali"), "r", encoding="utf-8") as f:
            fixes = f.read()
        for sym in (
            "applyLocalLandPauseIcon(Landroid/view/View;ZZ)V",
            "syncLocalLandPauseFromPlayer(Ljava/lang/Object;Landroid/view/View;)V",
            "onLocalLandPlayPauseChanged(Ljava/lang/Object;Landroid/view/View;Z)V",
            "resolveLocalLoadingEndPlaying(Ljava/lang/Object;Landroid/view/View;)Z",
            "hasRecentMorphTransition(Landroid/view/View;)Z",
        ):
            self.assertIn(sym, fixes)

    def test_download_dub_season_grid_borders_and_overlay_selectors(self):
        """Verify dub/season multi-episode fixes, horizontal range pills, OLED-safe borders, and overlay selectors."""
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches/com.community.newroom/base")

        dir_dl = os.path.join(self.temp_dir, "dl_six_fixes_test")
        # Seed static files that our hooks expect or that we assert directly
        for rel in (
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment.smali",
            "smali_classes2/app/patches/downloader/DownloadSpeedHelper.smali",
            "smali_classes2/app/patches/ui/PortraitSettingsSheetHelper.smali",
        ):
            src = os.path.join(base_dir, rel)
            dst = os.path.join(dir_dl, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)

        mock_smali = {
            "smali/com/transsnet/downloader/util/DownloadUtil.smali": (
                ".class public final Lcom/transsnet/downloader/util/DownloadUtil;\n"
                ".method public final A(Ljava/util/List;II)Lkotlin/Pair;\n"
                "    .locals 1\n"
                "    const/4 v0, 0x0\n"
                "    return-object v0\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali": (
                ".class public Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n"
                ".method public constructor <init>()V\n"
                "    .locals 2\n"
                "    const/16 v0, 0x14\n\n"
                "    iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->J:I\n"
                "    return-void\n"
                ".end method\n"
                ".method private final Y0()I\n"
                "    .locals 2\n"
                "    add-int/lit8 v1, v1, 0x13\n"
                "    return v1\n"
                ".end method\n"
                ".method private final Z0()I\n"
                "    .locals 2\n"
                "    iget v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->E:I\n"
                "    return v0\n"
                ".end method\n"
                ".method public final loadData()V\n"
                "    .locals 18\n"
                "    const/16 v16, 0x78\n\n"
                "    const/16 v17, 0x0\n\n"
                "    const/4 v7, 0x2\n\n"
                "    const/4 v8, 0x0\n\n"
                "    const/4 v9, 0x0\n\n"
                "    const/16 v14, 0x398\n\n"
                "    const/4 v15, 0x0\n\n"
                "    const/4 v5, 0x1\n\n"
                "    const/4 v6, 0x0\n\n"
                "    const/4 v7, 0x0\n\n"
                "    return-void\n"
                ".end method\n"
                ".method private final startLoading()V\n"
                "    .locals 2\n"
                "    return-void\n"
                ".end method\n"
                ".method private final hideLoading()V\n"
                "    .locals 2\n"
                "    return-void\n"
                ".end method\n"
                ".method private static final i1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Lcom/transsnet/downloader/bean/DownloadListBean;)Lkotlin/Unit;\n"
                "    .locals 17\n"
                "    invoke-static/range {v6 .. v16}, Lcom/transsnet/downloader/util/DownloadUtil;->y(Lcom/transsnet/downloader/util/DownloadUtil;Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Ljava/util/List;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-direct {v0, v1, v2}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->y1(Ljava/util/List;Z)V\n\n"
                "    return-object v0\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/widget/DownloadGridTabView.smali": (
                ".class public final Lcom/transsnet/downloader/widget/DownloadGridTabView;\n"
                ".method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V\n"
                "    .locals 2\n"
                "    new-instance p2, Lcom/tn/lib/view/layoutmanager/NpaGridLayoutManager;\n\n"
                "    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
                "    move-result-object p3\n\n"
                "    const/4 v0, 0x4\n\n"
                "    invoke-direct {p2, p3, v0}, Lcom/tn/lib/view/layoutmanager/NpaGridLayoutManager;-><init>(Landroid/content/Context;I)V\n"
                "    const/16 p3, 0x8\n\n"
                "    invoke-static {p3}, Ldk/a;->b(I)I\n"
                "    return-void\n"
                ".end method\n"
                ".method private final b(ILcom/transsnet/downloader/widget/e;)V\n"
                "    .locals 3\n"
                "    :cond_1\n"
                "    iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadGridTabView;->d:Lkotlin/jvm/functions/Function2;\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/widget/d.smali": (
                ".class public final Lcom/transsnet/downloader/widget/d;\n"
                ".method private final D1(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V\n"
                "    .locals 4\n"
                "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    invoke-virtual {v0, p2}, Landroid/view/View;->setSelected(Z)V\n\n"
                "    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V\n\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali": (
                ".class public Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;\n"
                ".method public initViewData()V\n"
                "    .locals 6\n"
                "    # Lcom/transsnet/downloader/dialog/c;\n"
                "    iget-boolean v1, p0, Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;->p:Z\n"
                "    :cond_0\n"
                "    iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n"
                "    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0()I\n\n"
                "    move-result v2\n\n"
                "    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I\n"
                "    return-void\n"
                ".end method\n"
                ".method public retryLoadData()V\n"
                "    .locals 0\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali": (
                ".class public Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;\n"
                ".method public initViewData()V\n"
                "    .locals 8\n"
                "    # Lcom/transsnet/downloader/dialog/x;\n"
                "    iget-boolean v3, p0, Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;->n:Z\n"
                "    :cond_3\n"
                "    iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n"
                "    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n"
                "    move-result-object v3\n\n"
                "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0()I\n\n"
                "    move-result v4\n\n"
                "    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali": (
                ".class public Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;\n"
                ".method private final B0(I)V\n"
                "    .locals 7\n"
                '    const-string v0, "download_ana_series"\n'
                "    invoke-virtual {p0, v2}, Landroidx/fragment/app/DialogFragment;->setCancelable(Z)V\n\n"
                "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->t0()V\n"
                "    return-void\n"
                ".end method\n"
                ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;\n"
                "    .locals 3\n"
                "    iget-boolean v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->p:Z\n\n"
                "    if-eqz v1, :cond_0\n\n"
                "    const/high16 v1, 0x3f000000    # 0.5f\n\n"
                "    :cond_0\n"
                "    const/4 v2, 0x0\n\n"
                "    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
                "    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V\n\n"
                "    :cond_2\n"
                "    return-object p1\n"
                ".end method\n"
            ),
        }
        for rel, body in mock_smali.items():
            full = os.path.join(dir_dl, rel)
            os.makedirs(os.path.dirname(full), exist_ok=True)
            with open(full, "w", encoding="utf-8") as f:
                f.write(body)

        PatchEngine.apply_patches(
            decompiled_dir=dir_dl,
            app_profile=profile,
            active_status={
                "rounded_corners_ui": True,
                "modern_dialogs_redesign": True,
                "modern_video_player_redesign": True,
            },
        )

        # 1. DownloadUtil.A falls back when saved resolution missing & takes max(epNum, maxEp)
        with open(os.path.join(dir_dl, "smali/com/transsnet/downloader/util/DownloadUtil.smali"), "r", encoding="utf-8") as f:
            du = f.read()
        self.assertIn(":cond_fallback_max", du)
        self.assertIn("ResourcesSeason;->getMaxEp()I", du)

        # 2. GroupMainFragment R1 uses z->A, per-season epFrom=1..min(50), resets F/B/G/C/D on dub change
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment.smali"), "r", encoding="utf-8") as f:
            gm = f.read()
        self.assertIn(":cond_r1_ep_cap", gm)
        self.assertIn("sub-int v2, v19, v18", gm)
        self.assertIn("iput-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->B:Lcom/transsion/baseui/widget/magicindicator/ORCommonNavigator;", gm)
        self.assertIn(":cond_b2_maxep_ok", gm)

        # 3. GroupFragment Z0 & loadData perPage=50
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali"), "r", encoding="utf-8") as f:
            gf = f.read()
        self.assertNotIn("DownloadReDetectorGroupFragment;->E:I", gf.split(".method private final Z0()I")[1].split(".end method")[0])
        self.assertIn("const/16 v16, 0x68", gf)
        self.assertIn("const/16 v9, 0x32", gf)
        self.assertIn("const/16 v14, 0x388", gf)
        self.assertIn("const/16 v7, 0x32", gf)

        # 4. Horizontal single-row range tabs & bordered pills
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/widget/DownloadGridTabView.smali"), "r", encoding="utf-8") as f:
            gt = f.read()
        self.assertIn("NpaLinearLayoutManager;-><init>(Landroid/content/Context;IZ)V", gt)
        self.assertIn("smoothScrollToPosition(I)V", gt)
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/widget/d.smali"), "r", encoding="utf-8") as f:
            da = f.read()
        self.assertIn("selector_download_resolution_bg:I", da)
        self.assertIn("const/4 v2, -0x2", da)

        # 5. OLED-safe borders on pills, dropdowns, episode rows, and selector rows
        for res_rel, token in (
            ("res/drawable/p_v2_resolution_ratio_1_bg.xml", "<stroke"),
            ("res/drawable/p_v2_resolution_ratio_2_bg.xml", "#80FFDFB0"),
            ("res/drawable/p_v2_resolution_ratio_3_bg.xml", "#30FFFFFF"),
            ("res/drawable/selector_download_resolution_bg.xml", "#30FFFFFF"),
            ("res/drawable/selector_download_episode_card_bg.xml", "#26FFFFFF"),
            ("res/drawable/selector_download_sel_option_bg.xml", "#2BFFFFFF"),
            ("res/drawable/bg_modern_bottom_sheet.xml", "#14141C"),
            ("res/layout/item_bottom_dialog_download_ana_group.xml", "@drawable/selector_download_episode_card_bg"),
            ("res/layout/item_download_sel_dialog.xml", "@drawable/selector_download_sel_option_bg"),
            ("res/layout/layout_download_re_resolution_tab.xml", 'app:bl_stroke_width="1.0dp"'),
        ):
            with open(os.path.join(dir_dl, res_rel), "r", encoding="utf-8") as f:
                self.assertIn(token, f.read())

        # 6. Overlay selectors + unified slide animation
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali"), "r", encoding="utf-8") as f:
            aud = f.read()
        self.assertIn("onCreateAnimation(IZI)Landroid/view/animation/Animation;", aud)
        self.assertIn("R$anim;->enter_bottom_menu:I", aud)
        self.assertIn("mul-int/lit8 v2, v2, 0x3e", aud)
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali"), "r", encoding="utf-8") as f:
            sea = f.read()
        self.assertIn("mul-int/lit8 v4, v4, 0x3e", sea)
        self.assertIn("const/high16 v4, -0x80000000", sea)
        with open(os.path.join(dir_dl, "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali"), "r", encoding="utf-8") as f:
            md = f.read()
        self.assertIn(":cond_overlay_open", md)
        self.assertIn(":cond_close_overlay", md)
        self.assertIn("invoke-virtual {v4, v2}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;", md)
        self.assertIn(":cond_overlay_tag_ready", md)
        self.assertIn("applyBorderedSheetSurface", aud)
        self.assertIn("applyBorderedSheetSurface", sea)

    def test_unified_loading_blocks_play_pause_and_oled_sheet_matching(self):
        import importlib.util

        with open(
            os.path.join(WORKSPACE, "patches", "com.community.newroom", "base", "smali_classes2", "app", "patches", "ui", "PlayerV2FixesHelper.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            p2 = f.read()
        self.assertIn("sFetchLoadingActive:Z", p2)
        self.assertIn(".method public static isPlayPauseBlockedByLoading(Landroid/view/View;)Z", p2)
        self.assertIn(".method public static setStreamFetchLoading(Ljava/lang/Object;Landroid/view/ViewGroup;Z)Z", p2)
        self.assertIn("miku_fetch_loading", p2)

        with open(
            os.path.join(WORKSPACE, "patches", "com.community.newroom", "base", "smali_classes6", "com", "transsion", "player", "longvideo", "ui", "PlayerAnimationHelper.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            pah = f.read()
        self.assertIn("PlayerV2FixesHelper;->isPlayPauseBlockedByLoading(Landroid/view/View;)Z", pah)

        with open(
            os.path.join(WORKSPACE, "patches", "com.community.newroom", "base", "smali_classes2", "app", "patches", "ui", "OledModeHelper.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            oled = f.read()
        self.assertIn("0x14141c", oled)
        self.assertIn("0xa0a0c", oled)

        with open(
            os.path.join(WORKSPACE, "patches", "com.community.newroom", "base", "smali_classes2", "app", "patches", "ui", "PortraitSettingsSheetHelper.smali"),
            "r",
            encoding="utf-8",
        ) as f:
            ps = f.read()
        self.assertIn(".method public static applyBorderedSheetSurface(Landroid/view/View;)V", ps)
        self.assertIn("applyOledIfEnabled", ps)

        dir_stream = tempfile.mkdtemp(prefix="test_stream_load_")
        self.addCleanup(shutil.rmtree, dir_stream, True)
        for rel in (
            "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
            "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali",
        ):
            src = os.path.join(WORKSPACE, "patches", "com.community.newroom", "base", rel)
            dst = os.path.join(dir_stream, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)
        hook_path = os.path.join(WORKSPACE, "patches", "com.community.newroom", "hooks", "patch_video_player_redesign.py")
        spec = importlib.util.spec_from_file_location("patch_video_player_redesign_test", hook_path)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        mod.apply_hook(dir_stream, None, verbose=False)
        with open(os.path.join(dir_stream, "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali"), "r", encoding="utf-8") as f:
            sd = f.read()
        self.assertIn("PlayerV2FixesHelper;->setStreamFetchLoading", sd)
        self.assertIn('"miku_fetch_loading"', sd)
        with open(os.path.join(dir_stream, "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali"), "r", encoding="utf-8") as f:
            lv = f.read()
        self.assertIn("PlayerV2FixesHelper;->isPlayPauseBlockedByLoading", lv)

    def test_enhanced_filter_and_home_guard_patch(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches/com.community.newroom/base")
        decompiled_src = os.path.join(repo_root, "scratch/apk_full")

        # 1. Verify filter_home_and_filter_content group registration and overlay files
        group = next((g for g in profile.patch_groups if g.id == "filter_home_and_filter_content"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertEqual(group.hooks, ["patch_home_and_filter_guard.py"])
        for rel in group.files:
            self.assertTrue(os.path.isfile(os.path.join(base_dir, rel)), f"Missing overlay file: {rel}")

        # 2. Verify toggle isolation across filter helpers
        with open(os.path.join(base_dir, "smali/com/miku/filter/HomeAndFilterGuard.smali"), "r", encoding="utf-8") as f:
            guard_smali = f.read()
        self.assertNotIn("Lcom/miku/filter/NsfwFilter;", guard_smali)
        self.assertNotIn("Lapp/patches/ui/PlayerFeedFilterHelper;", guard_smali)

        with open(os.path.join(base_dir, "smali/com/miku/filter/NsfwFilter.smali"), "r", encoding="utf-8") as f:
            nsfw_smali = f.read()
        self.assertNotIn("HomeAndFilterGuard", nsfw_smali)
        self.assertNotIn("PlayerFeedFilterHelper", nsfw_smali)
        self.assertIn("checkExtraSubjectFields", nsfw_smali)

        # 3. Verify Search bar suggest, Search results, and Home SubTab/Trending wiring in base Smali
        with open(os.path.join(base_dir, "smali_classes6/com/transsion/search/fragment/suggest/SearchSuggestFragment.smali"), "r", encoding="utf-8") as f:
            suggest_smali = f.read()
        self.assertIn("SearchMovieFilter;->filterSuggestEntities(Ljava/util/List;)Ljava/util/List;", suggest_smali)
        self.assertIn("NsfwFilter;->filterSuggestEntities(Ljava/util/List;)Ljava/util/List;", suggest_smali)
        self.assertIn("NsfwFilter;->isNsfwText(Ljava/lang/String;)Z", suggest_smali)

        with open(os.path.join(base_dir, "smali_classes6/com/transsion/search/fragment/result/SearchResultViewModel.smali"), "r", encoding="utf-8") as f:
            result_vm_smali = f.read()
        self.assertIn("SearchMovieFilter;->shouldKeepSearchSubject(Lcom/transsion/search/bean/SearchList;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;)Z", result_vm_smali)
        self.assertIn(".field public g:Ljava/lang/String;", result_vm_smali)

        with open(os.path.join(base_dir, "smali_classes5/com/transsion/home/fragment/tab/SubTabFragment.smali"), "r", encoding="utf-8") as f:
            subtab_smali = f.read()
        self.assertEqual(subtab_smali.count("HomeAndFilterGuard;->filterOperateItems(Ljava/util/List;)Ljava/util/List;"), 2)

        with open(os.path.join(base_dir, "smali/com/transsion/home/fragment/tab/TrendingFragment.smali"), "r", encoding="utf-8") as f:
            trending_smali = f.read()
        self.assertIn("HomeAndFilterGuard;->filterOperateItem(Ljava/lang/Object;)Ljava/lang/Object;", trending_smali)
        self.assertEqual(trending_smali.count("HomeAndFilterGuard;->filterOperateItems(Ljava/util/List;)Ljava/util/List;"), 2)

        # 4. Standalone apply test for filter_home_and_filter_content hook + idempotency
        dir_hf = os.path.join(self.temp_dir, "home_filter_guard_test")
        hook_targets = (
            "smali_classes5/com/transsion/home/fragment/filter/FilterFragment.smali",
            "smali_classes5/com/transsion/home/fragment/tab/MovieFragment.smali",
            "smali_classes5/com/transsion/home/fragment/filter/UGCFilterFragment.smali",
            "smali_classes5/com/transsion/home/fragment/rank/RankAllFragment.smali",
            "smali_classes5/com/transsion/home/fragment/rank/RankListFragment.smali",
        )
        for rel in hook_targets:
            src = os.path.join(base_dir, rel) if os.path.isfile(os.path.join(base_dir, rel)) else os.path.join(decompiled_src, rel)
            dst = os.path.join(dir_hf, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(src, dst)

        PatchEngine.apply_patches(
            decompiled_dir=dir_hf,
            app_profile=profile,
            active_status={"filter_home_and_filter_content": True},
        )
        # Re-applying must remain idempotent
        PatchEngine.apply_patches(
            decompiled_dir=dir_hf,
            app_profile=profile,
            active_status={"filter_home_and_filter_content": True},
        )

        self.assertTrue(os.path.isfile(os.path.join(dir_hf, "smali/com/miku/filter/HomeAndFilterGuard.smali")))
        self.assertFalse(os.path.exists(os.path.join(dir_hf, "smali/com/miku/filter/NsfwFilter.smali")))

        for rel in (
            "smali_classes5/com/transsion/home/fragment/filter/FilterFragment.smali",
            "smali_classes5/com/transsion/home/fragment/tab/MovieFragment.smali",
        ):
            with open(os.path.join(dir_hf, rel), "r", encoding="utf-8") as f:
                txt = f.read()
            self.assertEqual(txt.count("HomeAndFilterGuard;->sanitizeFilterItems(Ljava/lang/Object;)V"), 1)
            self.assertEqual(txt.count("HomeAndFilterGuard;->filterMovieBean(Ljava/lang/Object;)V"), 1)
            self.assertEqual(txt.count("HomeAndFilterGuard;->shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/lang/Object;)Z"), 2)
            self.assertEqual(txt.count("HomeAndFilterGuard;->resetAutoLoadStreak(Ljava/lang/Object;)V"), 1)

        with open(os.path.join(dir_hf, "smali_classes5/com/transsion/home/fragment/filter/UGCFilterFragment.smali"), "r", encoding="utf-8") as f:
            ugc = f.read()
        self.assertEqual(ugc.count("HomeAndFilterGuard;->sanitizeFilterItems(Ljava/lang/Object;)V"), 1)
        self.assertEqual(ugc.count("HomeAndFilterGuard;->filterUGCContentList(Ljava/lang/Object;)V"), 1)

        with open(os.path.join(dir_hf, "smali_classes5/com/transsion/home/fragment/rank/RankAllFragment.smali"), "r", encoding="utf-8") as f:
            self.assertEqual(f.read().count("HomeAndFilterGuard;->filterRankAllData(Ljava/lang/Object;)V"), 1)

        with open(os.path.join(dir_hf, "smali_classes5/com/transsion/home/fragment/rank/RankListFragment.smali"), "r", encoding="utf-8") as f:
            self.assertEqual(f.read().count("HomeAndFilterGuard;->filterRankAllData(Ljava/lang/Object;)V"), 3)

    def test_nsfw_content_toggle_and_oled_subtitle_hidden(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = next((g for g in profile.patch_groups if g.id == "nsfw_content_toggle"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertIn("smali/com/miku/filter/NsfwFilterToggleHelper.smali", group.files)
        self.assertIn("patch_nsfw_toggle.py", group.hooks)

        base_dir = os.path.join(WORKSPACE, "patches", "com.community.newroom", "base")
        decompiled_src = os.path.join(WORKSPACE, "scratch", "apk_full")

        # 1. Verify NSFW helper and filter smali files gate NSFW on NsfwFilterToggleHelper while preserving regional checks
        toggle_helper = os.path.join(base_dir, "smali", "com", "miku", "filter", "NsfwFilterToggleHelper.smali")
        self.assertTrue(os.path.isfile(toggle_helper))
        with open(toggle_helper, "r", encoding="utf-8") as f:
            helper_txt = f.read()
        self.assertIn('"miku_nsfw_prefs"', helper_txt)
        self.assertIn('"nsfw_filter_enabled"', helper_txt)
        self.assertIn("sCachedEnabled:Ljava/lang/Boolean;", helper_txt)

        for rel in (
            "smali/com/miku/filter/NsfwFilter.smali",
            "smali/com/miku/filter/HomeAndFilterGuard.smali",
            "smali_classes2/app/patches/ui/PlayerFeedFilterHelper.smali",
        ):
            with open(os.path.join(base_dir, rel), "r", encoding="utf-8") as f:
                txt = f.read()
            self.assertIn("Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled()Z", txt)
            self.assertIn("Ljava/lang/Throwable;", txt)

        # Ensure HomeAndFilterGuard still checks regional items before gating NSFW
        with open(os.path.join(base_dir, "smali/com/miku/filter/HomeAndFilterGuard.smali"), "r", encoding="utf-8") as f:
            hf_txt = f.read()
        region_idx = hf_txt.index("HomeAndFilterGuard;->isBlockedRegionItem(Ljava/lang/Object;)Z")
        nsfw_gate_idx = hf_txt.index("HomeAndFilterGuard;->isNsfwFilterEnabled()Z", region_idx)
        self.assertLess(region_idx, nsfw_gate_idx)

        # 2. Full-chain apply (OLED subtitle hidden + NSFW toggle with SettingActivity, Subject, UGCVideo)
        setting_rel = "smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali"
        adapter_rel = "smali_classes7/com/transsion/usercenter/setting/adapter/g.smali"
        subject_rel = "smali/com/transsion/moviedetailapi/bean/Subject.smali"
        ugc_rel = "smali_classes6/com/transsion/ugcvideodetail/api/bean/UGCVideo.smali"

        # Prefer scratch/apk_full for decompiled sources not stored in base/ if needed, normalizing prior edits cleanly
        dir_full = os.path.join(self.temp_dir, "nsfw_toggle_full")
        for rel in (setting_rel, adapter_rel, subject_rel, ugc_rel):
            src = os.path.join(decompiled_src, rel)
            if not os.path.isfile(src):
                self.skipTest(f"Missing fixture {rel}")
            dst = os.path.join(dir_full, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            with open(src, "r", encoding="utf-8") as f:
                raw = f.read()
            if rel == setting_rel:
                # Use base/ SettingActivity when present (or strip prior oled/cache/nsfw markers cleanly)
                base_setting = os.path.join(base_dir, setting_rel)
                if os.path.isfile(base_setting):
                    with open(base_setting, "r", encoding="utf-8") as bf:
                        raw = bf.read()
            elif rel == adapter_rel:
                raw = raw.replace("cond_miku_oled_title", "cond_orig_title")
            with open(dst, "w", encoding="utf-8") as f:
                f.write(raw)

        # Normalize g.smali in dir_full back to unpatched invoke so both oled_mode and nsfw_content_toggle are exercised
        with open(os.path.join(dir_full, adapter_rel), "w", encoding="utf-8") as f:
            f.write(
                ".class public final Lcom/transsion/usercenter/setting/adapter/g;\n"
                ".method public e(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;)V\n"
                "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n"
                ".end method\n"
            )

        PatchEngine.apply_patches(
            decompiled_dir=dir_full,
            app_profile=profile,
            active_status={
                "permanent_family_mode": True,
                "manage_cache": True,
                "oled_mode": True,
                "nsfw_content_toggle": True,
            },
        )
        # Re-apply to assert idempotency
        PatchEngine.apply_patches(
            decompiled_dir=dir_full,
            app_profile=profile,
            active_status={
                "permanent_family_mode": True,
                "manage_cache": True,
                "oled_mode": True,
                "nsfw_content_toggle": True,
            },
        )

        with open(os.path.join(dir_full, setting_rel), "r", encoding="utf-8") as f:
            s_txt = f.read()
        self.assertNotIn("Pure black background", s_txt)
        self.assertNotIn("\\u0936\\u0941\\u0926\\u094d\\u0927", s_txt)
        self.assertEqual(s_txt.count("oledModeItem:Lvw/b;"), 4)
        self.assertEqual(s_txt.count("nsfwContentItem:Lvw/b;"), 4)
        self.assertIn('"NSFW Filter"', s_txt)
        self.assertIn("NsfwFilterToggleHelper;->toggle(Landroid/content/Context;)Z", s_txt)
        # Ensure NSFW toggle click guard sits cleanly before OLED click guard
        nsfw_click = s_txt.index("SettingActivity;->nsfwContentItem:Lvw/b;")
        oled_click = s_txt.index("SettingActivity;->oledModeItem:Lvw/b;")
        self.assertLess(nsfw_click, oled_click)

        with open(os.path.join(dir_full, subject_rel), "r", encoding="utf-8") as f:
            subj_txt = f.read()
        self.assertIn("NsfwFilterToggleHelper;->isEnabled()Z", subj_txt)
        self.assertNotIn("const/4 v0, 0x1\n\n    if-eqz v0, :cond_0", subj_txt)

        with open(os.path.join(dir_full, ugc_rel), "r", encoding="utf-8") as f:
            ugc_txt = f.read()
        self.assertEqual(ugc_txt.count("NsfwFilterToggleHelper;->isEnabled()Z"), 1)
        self.assertIn("Lak/l;->a()Z", ugc_txt)

        # 3. Standalone apply without oled_mode / manage_cache / permanent_family_mode
        dir_solo = os.path.join(self.temp_dir, "nsfw_toggle_solo")
        shutil.copytree(os.path.join(dir_full, "smali_classes7"), os.path.join(dir_solo, "smali_classes7"))
        os.makedirs(os.path.join(dir_solo, "smali/com/transsion/moviedetailapi/bean"), exist_ok=True)
        with open(os.path.join(decompiled_src, subject_rel), "r", encoding="utf-8") as f:
            stock_subject = f.read().replace(
                "const/4 v0, 0x1\n\n    if-eqz v0, :cond_0",
                "invoke-static {}, Lak/l;->a()Z\n\n    move-result v0\n\n    if-eqz v0, :cond_0",
                1,
            )
        with open(os.path.join(dir_solo, subject_rel), "w", encoding="utf-8") as f:
            f.write(stock_subject)
        os.makedirs(os.path.join(dir_solo, "smali_classes6/com/transsion/ugcvideodetail/api/bean"), exist_ok=True)
        shutil.copy2(os.path.join(decompiled_src, ugc_rel), os.path.join(dir_solo, ugc_rel))
        # Reset dir_solo SettingActivity & g.smali to clean pre-oled state
        base_setting = os.path.join(base_dir, setting_rel)
        if os.path.isfile(base_setting):
            shutil.copy2(base_setting, os.path.join(dir_solo, setting_rel))
        with open(os.path.join(dir_solo, adapter_rel), "w", encoding="utf-8") as f:
            f.write(
                ".class public final Lcom/transsion/usercenter/setting/adapter/g;\n"
                ".method public e(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;)V\n"
                "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n"
                ".end method\n"
            )

        PatchEngine.apply_patches(
            decompiled_dir=dir_solo,
            app_profile=profile,
            active_status={"nsfw_content_toggle": True},
        )
        with open(os.path.join(dir_solo, adapter_rel), "r", encoding="utf-8") as f:
            self.assertIn("cond_miku_custom_title", f.read())
        with open(os.path.join(dir_solo, setting_rel), "r", encoding="utf-8") as f:
            solo_setting = f.read()
        self.assertIn("nsfwContentItem:Lvw/b;", solo_setting)
        self.assertNotIn("oledModeItem:Lvw/b;", solo_setting)

    def test_clear_cache_last_in_settings_list(self):
        import importlib.util
        from pathlib import Path

        repo_root = Path(WORKSPACE)
        hooks_dir = repo_root / "patches" / "com.community.newroom" / "hooks"

        def load_hook(name):
            spec = importlib.util.spec_from_file_location(name, hooks_dir / f"{name}.py")
            mod = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(mod)
            return mod

        cache_mod = load_hook("patch_cache_management")
        oled_mod = load_hook("patch_oled_mode")
        nsfw_mod = load_hook("patch_nsfw_toggle")

        base_setting = repo_root / "patches" / "com.community.newroom" / "base" / "smali_classes7" / "com" / "transsion" / "usercenter" / "setting" / "SettingActivity.smali"

        # Case A: patch_groups.json execution order (manage_cache -> oled_mode -> nsfw_content_toggle)
        dir_order_a = Path(self.temp_dir) / "settings_order_a"
        setting_a = dir_order_a / "smali_classes7" / "com" / "transsion" / "usercenter" / "setting" / "SettingActivity.smali"
        setting_a.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(base_setting, setting_a)

        cache_mod._patch_setting_activity(dir_order_a, verbose=False)
        oled_mod._patch_setting_activity(dir_order_a, verbose=False)
        nsfw_mod._patch_setting_activity(dir_order_a, verbose=False)

        txt_a = setting_a.read_text(encoding="utf-8")
        init_a = txt_a.split(".method private final initData()V")[1].split(".end method")[0]
        idx_down = init_a.index("SettingActivity;->p:Lvw/b;")
        idx_oled = init_a.index("SettingActivity;->oledModeItem:Lvw/b;")
        idx_nsfw = init_a.index("SettingActivity;->nsfwContentItem:Lvw/b;")
        idx_cache = init_a.index("SettingActivity;->clearCacheItem:Lvw/b;")
        self.assertLess(idx_down, idx_oled)
        self.assertLess(idx_oled, idx_nsfw)
        self.assertLess(idx_nsfw, idx_cache)
        self.assertIn("# Miku Clear cache block", init_a)
        self.assertIn("bg_radius_bottom_6_color_white_6p", init_a[idx_nsfw:])

        # Case B: reverse order (oled_mode -> nsfw_content_toggle -> manage_cache)
        dir_order_b = Path(self.temp_dir) / "settings_order_b"
        setting_b = dir_order_b / "smali_classes7" / "com" / "transsion" / "usercenter" / "setting" / "SettingActivity.smali"
        setting_b.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(base_setting, setting_b)

        oled_mod._patch_setting_activity(dir_order_b, verbose=False)
        nsfw_mod._patch_setting_activity(dir_order_b, verbose=False)
        cache_mod._patch_setting_activity(dir_order_b, verbose=False)

        txt_b = setting_b.read_text(encoding="utf-8")
        init_b = txt_b.split(".method private final initData()V")[1].split(".end method")[0]
        self.assertLess(init_b.index("SettingActivity;->p:Lvw/b;"), init_b.index("SettingActivity;->oledModeItem:Lvw/b;"))
        self.assertLess(init_b.index("SettingActivity;->oledModeItem:Lvw/b;"), init_b.index("SettingActivity;->nsfwContentItem:Lvw/b;"))
        self.assertLess(init_b.index("SettingActivity;->nsfwContentItem:Lvw/b;"), init_b.index("SettingActivity;->clearCacheItem:Lvw/b;"))

    def test_permissions_manager_patch_group_and_hook_idempotent(self):
        import importlib.util
        from pathlib import Path

        repo_root = Path(WORKSPACE)
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        perm_group = next((g for g in profile.patch_groups if g.id == "permissions_manager"), None)
        self.assertIsNotNone(perm_group)
        self.assertTrue(perm_group.default)

        base_dir = repo_root / "patches" / "com.community.newroom" / "base"
        for rel_file in perm_group.files:
            self.assertTrue((base_dir / rel_file).is_file(), f"Missing {rel_file}")

        hooks_dir = repo_root / "patches" / "com.community.newroom" / "hooks"

        def load_hook(name):
            spec = importlib.util.spec_from_file_location(name, hooks_dir / f"{name}.py")
            mod = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(mod)
            return mod

        cache_mod = load_hook("patch_cache_management")
        oled_mod = load_hook("patch_oled_mode")
        nsfw_mod = load_hook("patch_nsfw_toggle")
        pip_mod = load_hook("patch_pip_and_media_controls")
        perm_mod = load_hook("patch_permissions_manager")

        work = Path(self.temp_dir) / "perm_work"
        work.mkdir(parents=True, exist_ok=True)

        # Copy SettingActivity.smali, AndroidManifest.xml, and mediasession/h.smali from base
        for rel in (
            "AndroidManifest.xml",
            "smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali",
            "smali_classes6/com/transsion/player/mediasession/h.smali",
        ):
            dst = work / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(base_dir / rel, dst)

        # Minimal fixtures for adapter & downloader/push files not copied in base/
        fixtures = {
            "smali_classes7/com/transsion/usercenter/setting/adapter/e.smali": (
                ".class public final Lcom/transsion/usercenter/setting/adapter/e;\n"
                ".method public y(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;)V\n"
                "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
                "    sget v0, Lcom/transsion/usercenter/R$id;->tv_tips:I\n\n"
                "    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
                "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
                "    :cond_5\n"
                "    const/16 v1, 0x8\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsion/usercenter/setting/adapter/g.smali": (
                ".class public final Lcom/transsion/usercenter/setting/adapter/g;\n"
                ".method public A(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;Ljava/util/List;)V\n"
                "    check-cast p1, Lcom/tn/lib/view/SwitchButton;\n\n"
                "    if-eqz p1, :cond_0\n\n"
                "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
                "    move-result p2\n\n"
                "    invoke-virtual {p1, p2}, Lcom/tn/lib/view/SwitchButton;->setChecked(Z)V\n"
                "    :cond_0\n"
                "    return-void\n"
                ".end method\n"
                ".method public z(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;)V\n"
                "    .locals 4\n\n"
                "    check-cast v0, Lcom/tn/lib/view/SwitchButton;\n\n"
                "    new-instance v1, Lcom/transsion/usercenter/setting/adapter/f;\n\n"
                "    invoke-direct {v1, p1}, Lcom/transsion/usercenter/setting/adapter/f;-><init>(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V\n\n"
                "    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n"
                "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lcom/tn/lib/view/SwitchButton;->setChecked(Z)V\n\n"
                "    sget v0, Lcom/transsion/usercenter/R$id;->bgView:I\n\n"
                "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;\n\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali/com/transsnet/downloader/notification/DownloadNotificationUtils.smali": (
                ".class public final Lcom/transsnet/downloader/notification/DownloadNotificationUtils;\n"
                ".method public final G()V\n"
                "    .locals 2\n\n"
                "    invoke-direct {p0}, Lcom/transsnet/downloader/notification/DownloadNotificationUtils;->m()Z\n\n"
                "    return-void\n"
                ".end method\n"
                ".method public final I(Lcom/transsion/baselib/db/download/DownloadBean;)V\n"
                "    .locals 12\n\n"
                "    invoke-virtual {v4, v0}, Landroidx/core/app/NotificationCompat$m;->r(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$m;\n\n"
                '    const-string v0, "download_notify"\n\n'
                "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                "    move-result-object p1\n\n"
                "    invoke-static {p1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
                "    move-result-object p1\n\n"
                "    invoke-virtual {v8}, Landroidx/core/app/NotificationCompat$m;->c()Landroid/app/Notification;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-virtual {p1, v1, v0}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
                "    :goto_0\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/notification/DownloadNotificationUtils$a.smali": (
                ".class public final Lcom/transsnet/downloader/notification/DownloadNotificationUtils$a;\n"
                ".method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V\n"
                "    .locals 21\n\n"
                "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$m;->c()Landroid/app/Notification;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-virtual {v1, v14, v0}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/guard/DownloadGuard$progress$1.smali": (
                ".class final Lcom/transsnet/downloader/guard/DownloadGuard$progress$1;\n"
                ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 6\n\n"
                "    iget v0, p0, Lcom/transsnet/downloader/guard/DownloadGuard$progress$1;->$nofId:I\n\n"
                "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-virtual {v1, v0, p1}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/guard/DownloadGuard$otherStatus$1.smali": (
                ".class final Lcom/transsnet/downloader/guard/DownloadGuard$otherStatus$1;\n"
                ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 6\n\n"
                "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-static {v0}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
                "    move-result-object v0\n\n"
                "    const/16 v1, 0x2766\n\n"
                "    invoke-virtual {v0, v1, p1}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/guard/DownloadGuardService.smali": (
                ".class public final Lcom/transsnet/downloader/guard/DownloadGuardService;\n"
                ".method public onStartCommand(Landroid/content/Intent;II)I\n"
                "    .locals 0\n\n"
                "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                "    move-result-object p1\n\n"
                "    invoke-static {p1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
                "    move-result-object p1\n\n"
                "    invoke-direct {p0}, Lcom/transsnet/downloader/guard/DownloadGuardService;->a()Landroid/app/Notification;\n\n"
                "    move-result-object p3\n\n"
                "    invoke-virtual {p1, p2, p3}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
                "    return p2\n"
                ".end method\n"
            ),
            "smali_classes6/com/transsion/push/feature/toolbar/ToolbarNotificationUtils$checkNotice$1$1$1.smali": (
                ".class final Lcom/transsion/push/feature/toolbar/ToolbarNotificationUtils$checkNotice$1$1$1;\n"
                ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 1\n\n"
                "    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V\n\n"
                "    const/4 p1, 0x1\n\n"
                "    return-object p1\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/viewmodel/a0.smali": (
                ".class public final Lcom/transsnet/downloader/viewmodel/a0;\n"
                ".method public final x()V\n"
                "    .locals 4\n\n"
                "    return-void\n"
                ".end method\n"
            ),
            "smali_classes7/com/transsnet/downloader/util/d.smali": (
                ".class public final Lcom/transsnet/downloader/util/d;\n"
                ".method public final k(Landroid/content/Context;)V\n"
                "    .locals 2\n\n"
                "    :catchall_0\n"
                "    move-exception p1\n\n"
                "    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V\n\n"
                "    return-void\n"
                ".end method\n"
            ),
        }
        for rel, content in fixtures.items():
            p = work / rel
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(content, encoding="utf-8")

        # Run earlier SettingActivity hooks then permissions_manager
        cache_mod._patch_setting_activity(work, verbose=False)
        oled_mod._patch_setting_activity(work, verbose=False)
        nsfw_mod._patch_setting_activity(work, verbose=False)
        pip_mod._patch_setting_activity(work, verbose=False)

        self.assertTrue(perm_mod.apply_hook(str(work), profile, verbose=False))
        # Second pass must be idempotent
        self.assertFalse(perm_mod.apply_hook(str(work), profile, verbose=False))

        manifest_txt = (work / "AndroidManifest.xml").read_text(encoding="utf-8")
        self.assertIn('android:name="app.patches.ui.PermissionsActivity"', manifest_txt)

        setting_txt = (work / "smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali").read_text(encoding="utf-8")
        self.assertIn(".field private permissionsItem:Lvw/b;", setting_txt)
        init_body = setting_txt.split(".method private final initData()V")[1].split(".end method")[0]
        self.assertIn("PermissionsHelper;->getSummaryLabel", init_body)
        self.assertNotIn("UserSettingType;->NOTIFICATION", init_body)
        self.assertNotIn("invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->p:Lvw/b;", init_body)
        self.assertLess(init_body.index("SettingActivity;->permissionsItem:Lvw/b;"), init_body.index("SettingActivity;->oledModeItem:Lvw/b;"))
        self.assertLess(init_body.index("SettingActivity;->oledModeItem:Lvw/b;"), init_body.index("SettingActivity;->pipModeItem:Lvw/b;"))
        self.assertLess(init_body.index("SettingActivity;->pipModeItem:Lvw/b;"), init_body.index("SettingActivity;->mediaControlsItem:Lvw/b;"))
        self.assertLess(init_body.index("SettingActivity;->mediaControlsItem:Lvw/b;"), init_body.index("SettingActivity;->clearCacheItem:Lvw/b;"))
        self.assertIn(".field private mediaControlsItem:Lvw/b;", setting_txt)
        self.assertIn("PermissionsHelper;->toggleMediaControlsEnabled", setting_txt)
        self.assertIn("PermissionsHelper;->allowMediaControls", setting_txt)

        e_txt = (work / "smali_classes7/com/transsion/usercenter/setting/adapter/e.smali").read_text(encoding="utf-8")
        self.assertIn("cond_miku_arrow_title", e_txt)
        self.assertIn("RecyclerView$b0;->itemView", e_txt)
        self.assertIn("styleSettingsArrowRow", e_txt)
        self.assertIn("if-eqz v0, :cond_5", e_txt)

        g_txt = (work / "smali_classes7/com/transsion/usercenter/setting/adapter/g.smali").read_text(encoding="utf-8")
        self.assertIn("RecyclerView$b0;->itemView", g_txt)
        self.assertIn("MikuSwitchView;->setCheckedAnimated", g_txt)
        self.assertIn("MikuSwitchView;->setCheckedInstant", g_txt)
        self.assertIn("styleSettingsSwitchRow", g_txt)
        self.assertIn("applySettingsChrome", setting_txt)

        perm_act_txt = (base_dir / "smali_classes8/app/patches/ui/PermissionsActivity.smali").read_text(encoding="utf-8")
        self.assertNotIn("DialogRedesignHelper", perm_act_txt)
        self.assertIn("attachBackPressEffect", perm_act_txt)
        self.assertNotIn("Auto Picture-in-Picture", perm_act_txt)
        self.assertNotIn("Media player controls", perm_act_txt)
        self.assertIn("ProgressiveBlurHeaderView", perm_act_txt)
        self.assertIn("miku_blur_target", perm_act_txt)
        self.assertIn("OledModeHelper", perm_act_txt)
        self.assertIn("applySurface", perm_act_txt)
        self.assertIn("miku_oled_prefs", perm_act_txt)

        perm_helper_txt = (base_dir / "smali_classes8/app/patches/ui/PermissionsHelper.smali").read_text(encoding="utf-8")
        self.assertNotIn("#000000", perm_helper_txt)
        self.assertIn("ProgressiveBlurHeaderView", perm_helper_txt)
        self.assertIn("miku_settings_overlay_host", perm_helper_txt)
        self.assertIn("miku_blur_target", perm_helper_txt)
        self.assertIn("OledModeHelper", perm_helper_txt)
        self.assertIn("applySurface", perm_helper_txt)

        self.assertIn("allowDownloadCustomViewStatus", (work / "smali/com/transsnet/downloader/notification/DownloadNotificationUtils.smali").read_text(encoding="utf-8"))
        self.assertIn("allowSuggestions", (work / "smali/com/transsnet/downloader/notification/DownloadNotificationUtils.smali").read_text(encoding="utf-8"))
        self.assertIn("allowDownloadStatusPost", (work / "smali_classes7/com/transsnet/downloader/notification/DownloadNotificationUtils$a.smali").read_text(encoding="utf-8"))
        self.assertIn("allowDownloadProgress", (work / "smali_classes7/com/transsnet/downloader/guard/DownloadGuard$progress$1.smali").read_text(encoding="utf-8"))
        self.assertIn("allowDownloadProgress", (work / "smali_classes7/com/transsnet/downloader/guard/DownloadGuard$otherStatus$1.smali").read_text(encoding="utf-8"))
        self.assertIn("allowDownloadProgress", (work / "smali_classes7/com/transsnet/downloader/guard/DownloadGuardService.smali").read_text(encoding="utf-8"))
        self.assertIn("allowNotificationWidget", (work / "smali_classes6/com/transsion/push/feature/toolbar/ToolbarNotificationUtils$checkNotice$1$1$1.smali").read_text(encoding="utf-8"))
        self.assertIn("allowMediaControls", (work / "smali_classes6/com/transsion/player/mediasession/h.smali").read_text(encoding="utf-8"))
        self.assertIn("openStorageRecoverySettings", (work / "smali_classes7/com/transsnet/downloader/viewmodel/a0.smali").read_text(encoding="utf-8"))
        self.assertIn("openBatteryOptimizationSettings", (work / "smali_classes7/com/transsnet/downloader/util/d.smali").read_text(encoding="utf-8"))

    def test_modern_mylist_history_redesign_patch(self):
        import importlib.util
        import tempfile
        from pathlib import Path

        repo_root = Path(WORKSPACE)
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = next((g for g in profile.patch_groups if g.id == "modern_mylist_history_redesign"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertIn("patch_mylist_history_redesign.py", group.hooks)

        base_dir = repo_root / "patches" / "com.community.newroom" / "base"
        for rel_file in group.files:
            self.assertTrue((base_dir / rel_file).is_file(), f"Missing {rel_file}")

        helper_smali = (base_dir / "smali_classes8/app/patches/ui/MyListHistoryUiHelper.smali").read_text(encoding="utf-8")
        self.assertNotIn("#000000", helper_smali)
        self.assertIn('"app.patches.ui.OledModeHelper"', helper_smali)
        self.assertIn('"resolveBgColor"', helper_smali)
        self.assertIn('"applySurface"', helper_smali)
        self.assertIn("syncOledState", helper_smali)
        self.assertIn('"Watchlist"', helper_smali)
        self.assertNotIn('"Your list is empty"', helper_smali)
        for card_method in ("styleMyListSubjectCard", "styleMyListStaffCard", "styleWatchHistoryItem"):
            body = helper_smali.split(f".method public static {card_method}(")[1].split(".end method")[0]
            self.assertNotIn("invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->attachPressBounce(", body)
            self.assertIn("forwardClickToParentAndBounce(", body)
        hist_item_body = helper_smali.split(".method public static styleWatchHistoryItem(")[1].split(".end method")[0]
        self.assertIn("invoke-static {v2}, Lapp/patches/ui/MyListHistoryUiHelper;->attachPressBounce(Landroid/view/View;)V", hist_item_body)

        media_card_bg = (base_dir / "res/drawable/bg_miku_media_card.xml").read_text(encoding="utf-8")
        self.assertIn("#12ffffff", media_card_bg)
        self.assertIn("#26ffffff", media_card_bg)
        watchlist_layout = (base_dir / "res/layout/profile_item_see_content.xml").read_text(encoding="utf-8")
        self.assertIn("miku_watchlist_play_pill", watchlist_layout)
        self.assertIn("bg_miku_play_pill", watchlist_layout)

        blur_api31 = (base_dir / "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView$Api31Helper.smali").read_text(encoding="utf-8")
        self.assertIn("getScrollX()I", blur_api31)
        self.assertIn("getScrollY()I", blur_api31)
        blur_base = (base_dir / "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali").read_text(encoding="utf-8")
        self.assertIn("getScrollX()I", blur_base)
        self.assertIn("getScrollY()I", blur_base)

        body_layout = (base_dir / "res/layout/item_historical_section_body_layout.xml").read_text(encoding="utf-8")
        self.assertIn('android:tag="miku_history_play_btn"', body_layout)
        hist_frag_layout = (base_dir / "res/layout/fragment_all_historical_play_record.xml").read_text(encoding="utf-8")
        self.assertIn('android:tag="52"', hist_frag_layout)
        self.assertIn('android:layout_height="134.0dp"', hist_frag_layout)

        hooks_dir = repo_root / "patches" / "com.community.newroom" / "hooks"
        spec = importlib.util.spec_from_file_location("patch_mylist_history_redesign", hooks_dir / "patch_mylist_history_redesign.py")
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        with tempfile.TemporaryDirectory(prefix="mylist_history_test_") as tmp_dir:
            work = Path(tmp_dir)
            smali7 = work / "smali_classes7"
            (smali7 / "com/transsion/usercenter/profile/see/adapter").mkdir(parents=True)
            (smali7 / "com/transsion/usercenter/me").mkdir(parents=True)
            (smali7 / "com/transsnet/downloader/activity").mkdir(parents=True)
            (smali7 / "com/transsnet/downloader/fragment").mkdir(parents=True)
            (smali7 / "com/transsnet/downloader/adapter").mkdir(parents=True)
            (work / "res/values").mkdir(parents=True)
            (work / "res/values-hi").mkdir(parents=True)

            (work / "res/values/strings.xml").write_text(
                '<resources><string name="profile_your_list">My List</string>'
                '<string name="profile_list">List</string></resources>',
                encoding="utf-8",
            )
            (work / "res/values-hi/strings.xml").write_text(
                '<resources><string name="profile_your_list">मेरी सूची</string>'
                '<string name="profile_list">सूची</string></resources>',
                encoding="utf-8",
            )

            see_act = smali7 / "com/transsion/usercenter/profile/see/ProfileSeeActivity.smali"
            see_act.write_text(
                ".class public final Lcom/transsion/usercenter/profile/see/ProfileSeeActivity;\n"
                ".super Lcom/transsion/baseui/activity/BaseNewActivity;\n\n"
                ".method private final H0()Ljava/lang/String;\n"
                "    .locals 1\n\n"
                "    const-string v0, \"My List\"\n\n"
                "    :goto_2\n"
                "    return-object v0\n"
                ".end method\n\n"
                ".method public isChangeStatusBar()Z\n"
                "    .locals 1\n\n"
                "    const/4 v0, 0x1\n\n"
                "    return v0\n"
                ".end method\n",
                encoding="utf-8",
            )

            me_vm = smali7 / "com/transsion/usercenter/me/MeViewmodel.smali"
            me_vm.write_text(
                ".class public final Lcom/transsion/usercenter/me/MeViewmodel;\n"
                ".super Ljava/lang/Object;\n\n"
                ".method public f()V\n"
                "    .locals 25\n\n"
                "    sget v7, Lcom/transsion/usercenter/R$string;->profile_your_list:I\n\n"
                "    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;\n\n"
                "    move-result-object v21\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            see_frag = smali7 / "com/transsion/usercenter/profile/see/ProfileSeeListFragment.smali"
            see_frag.write_text(
                ".class public final Lcom/transsion/usercenter/profile/see/ProfileSeeListFragment;\n"
                ".super Lcom/transsion/baseui/fragment/BaseListFragment;\n\n"
                ".method public initViewData()V\n"
                "    .locals 1\n\n"
                "    invoke-super {p0}, Lcom/transsion/baseui/fragment/BaseListFragment;->initViewData()V\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            card_stub = (
                ".class public final Lcom/transsion/usercenter/profile/see/adapter/a$b;\n"
                ".super Ljava/lang/Object;\n\n"
                ".method public z(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ln6/a;)V\n"
                "    .locals 0\n\n"
                "    return-void\n"
                ".end method\n"
            )
            see_subject = smali7 / "com/transsion/usercenter/profile/see/adapter/a$b.smali"
            see_subject.write_text(card_stub, encoding="utf-8")
            see_staff = smali7 / "com/transsion/usercenter/profile/see/adapter/a$c.smali"
            see_staff.write_text(card_stub.replace("a$b", "a$c"), encoding="utf-8")

            hist_act = smali7 / "com/transsnet/downloader/activity/AllHistoricalPlayRecordActivity.smali"
            hist_act.write_text(
                ".class public final Lcom/transsnet/downloader/activity/AllHistoricalPlayRecordActivity;\n"
                ".super Lcom/transsion/baseui/activity/BaseNewActivity;\n\n"
                ".method public q0()Z\n"
                "    .locals 1\n\n"
                "    const/4 v0, 0x0\n\n"
                "    return v0\n"
                ".end method\n",
                encoding="utf-8",
            )

            hist_frag = smali7 / "com/transsnet/downloader/fragment/AllHistoricalPlayRecordFragment.smali"
            hist_frag.write_text(
                ".class public Lcom/transsnet/downloader/fragment/AllHistoricalPlayRecordFragment;\n"
                ".super Lcom/transsion/baseui/fragment/PageStatusFragment;\n\n"
                ".method public initListener()V\n"
                "    .locals 2\n\n"
                "    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n"
                "    :cond_0\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public final e1(Z)V\n"
                "    .locals 1\n\n"
                "    iget-object v0, v0, Lpy/s;->d:Lcom/tn/lib/view/TitleLayout;\n\n"
                "    if-eqz v0, :cond_1\n\n"
                "    invoke-virtual {v0}, Lcom/tn/lib/view/TitleLayout;->getRightImageView()Landroid/widget/ImageView;\n\n"
                "    :cond_1\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            hist_adapter = smali7 / "com/transsnet/downloader/adapter/a.smali"
            hist_adapter.write_text(
                ".class public final Lcom/transsnet/downloader/adapter/a;\n"
                ".super Lcom/chad/library/adapter/base/BaseQuickAdapter;\n\n"
                ".method public F1(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsnet/downloader/bean/HistoricalPlayRecordMultipleEntity;)V\n"
                "    .locals 3\n\n"
                "    :cond_2\n"
                "    invoke-direct {p0, p1, p2}, Lcom/transsnet/downloader/adapter/a;->G1(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsnet/downloader/bean/HistoricalPlayRecordMultipleEntity;)V\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            self.assertTrue(hook_mod.apply_hook(work, app_profile=profile, verbose=False))
            self.assertFalse(hook_mod.apply_hook(work, app_profile=profile, verbose=False))

            see_act_out = see_act.read_text(encoding="utf-8")
            self.assertIn(".method public r0()Z", see_act_out)
            self.assertNotIn("const/4 v0, 0x1", see_act_out)
            self.assertIn("MyListHistoryUiHelper;->getWatchlistTitle()", see_act_out)

            self.assertIn("MyListHistoryUiHelper;->getWatchlistTitle()", me_vm.read_text(encoding="utf-8"))
            self.assertIn(">Watchlist<", (work / "res/values/strings.xml").read_text(encoding="utf-8"))
            self.assertIn(">वॉचलिस्ट<", (work / "res/values-hi/strings.xml").read_text(encoding="utf-8"))

            see_frag_out = see_frag.read_text(encoding="utf-8")
            self.assertIn("MyListHistoryUiHelper;->setupMyListFragment(", see_frag_out)
            self.assertIn("MyListHistoryUiHelper;->syncOledState(", see_frag_out)
            self.assertIn(".method public q0()Landroid/view/View;", see_frag_out)
            self.assertIn(".method public r0()Landroid/view/View;", see_frag_out)

            self.assertIn("MyListHistoryUiHelper;->styleMyListSubjectCard(", see_subject.read_text(encoding="utf-8"))
            self.assertIn("MyListHistoryUiHelper;->styleMyListStaffCard(", see_staff.read_text(encoding="utf-8"))

            hist_act_out = hist_act.read_text(encoding="utf-8")
            self.assertIn(".method public r0()Z", hist_act_out)

            hist_frag_out = hist_frag.read_text(encoding="utf-8")
            self.assertIn("MyListHistoryUiHelper;->setupWatchHistoryFragment(", hist_frag_out)
            self.assertIn("MyListHistoryUiHelper;->syncOledState(", hist_frag_out)
            self.assertIn("MyListHistoryUiHelper;->setClearButtonVisible(", hist_frag_out)
            self.assertIn("TitleLayout;->goneRightViewLayout()V", hist_frag_out)
            self.assertIn(".method public getEmptyView(Z)Landroid/view/View;", hist_frag_out)
            self.assertIn("instance-of v0, p0, Lcom/transsnet/downloader/fragment/LocalFileBaseFragment;", hist_frag_out)

            self.assertIn("MyListHistoryUiHelper;->styleWatchHistoryItem(", hist_adapter.read_text(encoding="utf-8"))

    def test_remove_libfuck_and_npmod_cleanup(self):
        """Verify remove_libfuck.py removes libfuck.so and SignSpoof while preserving Dex2C libdexloader.so."""
        import importlib.util
        import tempfile
        from pathlib import Path

        hook_path = Path(WORKSPACE) / "patches" / "com.community.newroom" / "hooks" / "remove_libfuck.py"
        spec = importlib.util.spec_from_file_location("remove_libfuck", str(hook_path))
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        with tempfile.TemporaryDirectory() as tmpdir:
            work = Path(tmpdir)
            for arch in ("arm64-v8a", "armeabi-v7a"):
                arch_dir = work / "lib" / arch
                arch_dir.mkdir(parents=True, exist_ok=True)
                (arch_dir / "libfuck.so").write_bytes(b"fake_apk")
                (arch_dir / "libdexloader.so").write_bytes(b"dex2c_runtime")
                (arch_dir / "libsaasCorePlayer.so").write_bytes(b"keep_player")

            myapp = work / "smali_classes7/com/mymovie/MyApp.smali"
            myapp.parent.mkdir(parents=True, exist_ok=True)
            myapp.write_text(
                ".class public Lcom/mymovie/MyApp;\n"
                ".method public constructor <init>(Landroid/app/Application;)V\n"
                "    invoke-static {}, Lcom/mymovie/SignSpoof;->install()V\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )
            signspoof = work / "smali_classes7/com/mymovie/SignSpoof.smali"
            signspoof.write_text(".class public Lcom/mymovie/SignSpoof;\n", encoding="utf-8")

            subroom_app = work / "smali/com/transsion/subroom/app/SubRoomApp.smali"
            subroom_app.parent.mkdir(parents=True, exist_ok=True)
            subroom_app.write_text(
                ".class public Lcom/transsion/subroom/app/SubRoomApp;\n"
                ".method static final constructor <clinit>()V\n"
                "    .locals 1\n\n"
                "    new-instance v0, LAbdullah/loader;\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )
            abdullah_loader = work / "smali/Abdullah/loader.smali"
            abdullah_loader.parent.mkdir(parents=True, exist_ok=True)
            abdullah_loader.write_text(".class public LAbdullah/loader;\n", encoding="utf-8")

            hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            # Second run should remain idempotent
            hook_mod.apply_hook(str(work), app_profile=None, verbose=False)

            for arch in ("arm64-v8a", "armeabi-v7a"):
                self.assertFalse((work / "lib" / arch / "libfuck.so").exists())
                self.assertTrue((work / "lib" / arch / "libdexloader.so").exists())
                self.assertTrue((work / "lib" / arch / "libsaasCorePlayer.so").exists())
            self.assertFalse(signspoof.exists())
            self.assertTrue(abdullah_loader.exists())
            self.assertNotIn("SignSpoof;->install", myapp.read_text(encoding="utf-8"))
            self.assertIn("Abdullah/loader", subroom_app.read_text(encoding="utf-8"))

    def test_security_hygiene_hook_and_idempotency(self):
        """Verify patch_security_hygiene.py cleans manifest stubs, Tinker, Paynicorn, Telephony, and Baidu."""
        import importlib.util
        import tempfile
        from pathlib import Path

        hook_path = Path(WORKSPACE) / "patches" / "com.community.newroom" / "hooks" / "patch_security_hygiene.py"
        spec = importlib.util.spec_from_file_location("patch_security_hygiene", str(hook_path))
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        with tempfile.TemporaryDirectory() as tmpdir:
            work = Path(tmpdir)
            manifest = work / "AndroidManifest.xml"
            manifest.write_text(
                '<manifest>\n'
                '    <application android:name="com.transsion.subroom.app.SubRoomApp">\n'
                '        <activity android:name="com.transsion.subroom.activity.MainActivity" />\n'
                '        <service android:exported="false" android:name="com.tencent.tinker.lib.service.TinkerPatchService$InnerService" android:process=":patch" />\n'
                '        <activity android:launchMode="singleTop" android:name="com.tencent.tinker.loader.hotplug.ActivityStubs$SGTStub_00_T" android:theme="@android:style/Theme.Translucent" />\n'
                '        <activity android:exported="false" android:name="com.tn.tranpay.activity.PayActivity" />\n'
                '        <activity android:name="com.mbridge.msdk.newreward.player.MBRewardVideoActivity" android:theme="@android:style/Theme.Translucent.NoTitleBar" />\n'
                '        <activity android:name="com.journeyapps.barcodescanner.CaptureActivity" />\n'
                '    </application>\n'
                '</manifest>\n',
                encoding="utf-8",
            )

            app_like = work / "smali_classes6/com/transsion/subroom/app/SubRoomAppLike.smali"
            app_like.parent.mkdir(parents=True, exist_ok=True)
            app_like.write_text(
                ".method private final applyHotfixConfig()V\n"
                "    .locals 2\n"
                "    invoke-direct {p0}, Lcom/transsion/subroom/app/SubRoomAppLike;->applyHotfixConfigInternal()V\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            hotfix_helper = work / "smali_classes7/nu/h.smali"
            hotfix_helper.parent.mkdir(parents=True, exist_ok=True)
            hotfix_helper.write_text(
                ".method public static k(Landroid/content/Context;J)V\n"
                "    .locals 1\n"
                "    invoke-static {}, Lnu/h;->o()V\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public static t(Landroid/content/Context;Lou/c;)V\n"
                "    .locals 1\n"
                "    invoke-static {}, Lnu/h;->o()V\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public static u(Lcom/tencent/tinker/entry/ApplicationLike;)V\n"
                "    .locals 1\n"
                "    invoke-static {}, Lnu/h;->o()V\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            pay_mgr = work / "smali_classes6/com/transsion/payment/lib/f.smali"
            pay_mgr.parent.mkdir(parents=True, exist_ok=True)
            pay_mgr.write_text(
                ".method public final g()V\n"
                "    .locals 2\n"
                "    invoke-interface {v1, v0}, Lcom/transsion/payment/lib/strategy/g;->init(Landroid/app/Application;)V\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            dev_utils = work / "smali/com/transsion/api/gateway/utils/DeviceUtils.smali"
            dev_utils.parent.mkdir(parents=True, exist_ok=True)
            dev_utils.write_text(
                ".method public static getIMEI(I)Ljava/lang/String;\n"
                "    .locals 2\n"
                '    const-string v4, "getImei"\n'
                "    return-object v3\n"
                ".end method\n\n"
                ".method public static getIMSI()Ljava/lang/String;\n"
                "    .locals 2\n"
                "    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;\n"
                "    return-object v0\n"
                ".end method\n\n"
                ".method public static getIMSI(I)Ljava/lang/String;\n"
                "    .locals 2\n"
                '    const-string v4, "getSubscriberId"\n'
                "    return-object p0\n"
                ".end method\n",
                encoding="utf-8",
            )

            i7a = work / "smali/i7/a.smali"
            i7a.parent.mkdir(parents=True, exist_ok=True)
            i7a.write_text(
                "    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;\n\n"
                "    move-result-object v0\n",
                encoding="utf-8",
            )

            dev_util = work / "smali/com/cloud/sdk/commonutil/util/DeviceUtil.smali"
            dev_util.parent.mkdir(parents=True, exist_ok=True)
            dev_util.write_text(
                "    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;\n\n"
                "    move-result-object v2\n",
                encoding="utf-8",
            )

            net_utils = work / "smali_classes2/com/blankj/utilcode/util/NetworkUtils.smali"
            net_utils.parent.mkdir(parents=True, exist_ok=True)
            net_utils.write_text('    const-string p0, "www.baidu.com"\n', encoding="utf-8")

            # Mock libdexloader.so + Abdullah/loader + SubRoomApp
            arm64_dir = work / "lib/arm64-v8a"
            arm64_dir.mkdir(parents=True, exist_ok=True)
            fake_so = bytearray(b"\x00" * 0x50000)
            fake_so[0x46078:0x46080] = bytes.fromhex("fd7bbaa9fc6f01a9")
            fake_so[0x4a904:0x4a90c] = bytes.fromhex("ff0302d1fd7b04a9")
            fake_so[0x4ab14:0x4ab1c] = bytes.fromhex("ffc304d1fd7b0da9")
            fake_so[0x4b828:0x4b830] = bytes.fromhex("ffc302d1fd7b06a9")
            fake_so[0x1000:0x1000 + 15] = b"libdexloader.so"
            bad_url = b"https://raw.githubusercontent.net/abpremiumapps/MovieBox-v2/refs/heads/main/MovieBox"
            fake_so[0x2000:0x2000 + len(bad_url)] = bad_url
            (arm64_dir / "libdexloader.so").write_bytes(bytes(fake_so))

            abd_loader = work / "smali/Abdullah/loader.smali"
            abd_loader.parent.mkdir(parents=True, exist_ok=True)
            abd_loader.write_text(
                ".class public LAbdullah/loader;\n"
                ".super Landroid/app/Application;\n"
                '    const-string v0, "dexloader"\n'
                "    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V\n",
                encoding="utf-8",
            )
            sub_app = work / "smali/com/transsion/subroom/app/SubRoomApp.smali"
            sub_app.parent.mkdir(parents=True, exist_ok=True)
            sub_app.write_text("    new-instance v0, LAbdullah/loader;\n", encoding="utf-8")

            hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            hook_mod.apply_hook(str(work), app_profile=None, verbose=False)

            manifest_out = manifest.read_text(encoding="utf-8")
            self.assertIn("MainActivity", manifest_out)
            self.assertNotIn("TinkerPatchService", manifest_out)
            self.assertNotIn("ActivityStubs", manifest_out)
            self.assertNotIn("tranpay", manifest_out)
            self.assertNotIn("MBRewardVideoActivity", manifest_out)
            self.assertNotIn("CaptureActivity", manifest_out)

            self.assertNotIn("applyHotfixConfigInternal", app_like.read_text(encoding="utf-8"))
            self.assertNotIn("Lnu/h;->o", hotfix_helper.read_text(encoding="utf-8"))
            self.assertNotIn("strategy/g;->init", pay_mgr.read_text(encoding="utf-8"))
            self.assertNotIn("getSubscriberId", dev_utils.read_text(encoding="utf-8"))
            self.assertNotIn("getImei", dev_utils.read_text(encoding="utf-8"))
            self.assertNotIn("getSubscriberId", i7a.read_text(encoding="utf-8"))
            self.assertNotIn("getCellLocation", dev_util.read_text(encoding="utf-8"))
            self.assertEqual(net_utils.read_text(encoding="utf-8"), '    const-string p0, "dns.google"\n')

            self.assertFalse((arm64_dir / "libdexloader.so").exists())
            mikucore_bytes = (arm64_dir / "libmikucore.so").read_bytes()
            self.assertEqual(mikucore_bytes[0x4a904:0x4a908], bytes.fromhex("c0035fd6"))
            self.assertEqual(mikucore_bytes[0x4ab14:0x4ab1c], bytes.fromhex("e0031faac0035fd6"))
            self.assertNotIn(b"abpremiumapps", mikucore_bytes)
            self.assertNotIn(b"libdexloader.so", mikucore_bytes)
            self.assertIn(b"libmikucore.so\x00", mikucore_bytes)
            self.assertFalse(abd_loader.exists())
            new_loader = work / "smali/app/miku/mikucoreloader.smali"
            self.assertTrue(new_loader.exists())
            self.assertIn("Lapp/miku/mikucoreloader;", new_loader.read_text(encoding="utf-8"))
            self.assertIn('"mikucore"', new_loader.read_text(encoding="utf-8"))
            self.assertIn("Lapp/miku/mikucoreloader;", sub_app.read_text(encoding="utf-8"))

    def test_modern_home_hindi_tag_hook_and_group(self):
        import importlib.util
        import json
        import tempfile
        from pathlib import Path

        groups_path = Path("patches/com.community.newroom/patch_groups.json")
        groups = json.loads(groups_path.read_text(encoding="utf-8"))
        by_id = {g["id"]: g for g in groups}
        self.assertIn("modern_home_hindi_tag", by_id)
        group = by_id["modern_home_hindi_tag"]
        self.assertTrue(group["default"])
        self.assertEqual(group["hooks"], ["patch_home_hindi_tag.py"])

        base_dir = Path("patches/com.community.newroom/base")
        for rel in group["files"]:
            self.assertTrue((base_dir / rel).is_file(), f"Missing file in base/: {rel}")

        spec = importlib.util.spec_from_file_location(
            "patch_home_hindi_tag",
            Path("patches/com.community.newroom/hooks/patch_home_hindi_tag.py"),
        )
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        with tempfile.TemporaryDirectory() as td:
            work = Path(td)
            home_corner = work / "smali_classes4/com/tn/lib/view/CornerTextView.smali"
            short_corner = work / "smali_classes6/com/transsion/shorttv/base/widget/CornerTextView.smali"
            pugc_corner = work / "smali_classes6/com/transsion/shorttv_pugc/base/widget/CornerTextView.smali"
            for p in (home_corner, short_corner, pugc_corner):
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_text(
                    ".class public final Lcom/tn/lib/view/CornerTextView;\n"
                    ".method private final b(Landroid/util/AttributeSet;)V\n"
                    "    .locals 1\n"
                    "    return-void\n"
                    ".end method\n",
                    encoding="utf-8",
                )

            first = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertTrue(first)
            second = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertFalse(second)

            home_out = home_corner.read_text(encoding="utf-8")
            self.assertIn("bg_corner_tips_rectangle_2:I", home_out)
            self.assertIn("0x41900000    # 18.0f", home_out)
            self.assertIn("Ljg/a;->a(Landroid/content/Context;)", home_out)

            short_out = short_corner.read_text(encoding="utf-8")
            self.assertIn("short_tv_bg_corner_tips_rectangle_2:I", short_out)
            self.assertIn("Typeface;->DEFAULT_BOLD", short_out)

    def test_modern_me_redesign_hook_and_group(self):
        import importlib.util
        import json
        import tempfile
        from pathlib import Path

        groups_path = Path("patches/com.community.newroom/patch_groups.json")
        groups = json.loads(groups_path.read_text(encoding="utf-8"))
        by_id = {g["id"]: g for g in groups}
        self.assertIn("modern_me_redesign", by_id)
        group = by_id["modern_me_redesign"]
        self.assertTrue(group["default"])
        self.assertEqual(group["hooks"], ["patch_me_redesign.py"])

        base_dir = Path("patches/com.community.newroom/base")
        for rel in group["files"]:
            self.assertTrue((base_dir / rel).is_file(), f"Missing file in base/: {rel}")

        spec = importlib.util.spec_from_file_location(
            "patch_me_redesign",
            Path("patches/com.community.newroom/hooks/patch_me_redesign.py"),
        )
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        with tempfile.TemporaryDirectory() as td:
            work = Path(td)
            main_act = work / "smali/com/transsion/subroom/activity/MainActivity.smali"
            me_vm = work / "smali_classes7/com/transsion/usercenter/me/MeViewmodel.smali"
            me_frag = work / "smali_classes7/com/transsion/usercenter/me/MeFragment.smali"
            hist_prov = work / "smali_classes7/com/transsion/usercenter/me/adapter/HistoryMineItemProvider.smali"
            hist_card = work / "smali_classes7/com/transsion/usercenter/me/adapter/p.smali"
            icon_prov = work / "smali_classes7/com/transsion/usercenter/me/adapter/k.smali"
            for p in (main_act, me_vm, me_frag, hist_prov, hist_card, icon_prov):
                p.parent.mkdir(parents=True, exist_ok=True)

            main_act.write_text(
                "    :cond_1\n"
                "    sget v0, Lcom/transsion/home/R$id;->tv_tab:I\n\n"
                ".method public onResume()V\n"
                "    .locals 1\n\n"
                "    invoke-super {p0}, Lcom/transsion/baseui/activity/BaseActivity;->onResume()V\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            me_vm.write_text(
                '    const-string v15, "setting"\n\n'
                "    invoke-direct {v3, v6, v5}, Lcom/transsion/usercenter/profile/bean/MeItemInfo;-><init>(ILjava/lang/Object;)V\n\n"
                "    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
                '    const-string v15, "website_redirect"\n\n'
                "    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n",
                encoding="utf-8",
            )

            me_frag.write_text(
                ".method private final U0()V\n"
                "    .locals 15\n\n"
                "    iget-object v1, v0, Lfw/k0;->b:Landroidx/recyclerview/widget/RecyclerView;\n\n"
                "    iget-object v2, p0, Lcom/transsion/usercenter/me/MeFragment;->n:Lcom/transsion/usercenter/me/MeFragment$b;\n\n"
                "    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public onHiddenChanged(Z)V\n"
                "    .locals 7\n\n"
                "    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public onResume()V\n"
                "    .locals 3\n\n"
                "    invoke-super {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->onResume()V\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )
            hist_prov.write_text(
                ".method public B(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/usercenter/profile/bean/MeItemInfo;)V\n"
                "    .locals 9\n\n"
                "    :cond_1\n"
                "    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    invoke-virtual {v1, v3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V\n\n"
                "    :cond_6\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )
            hist_card.write_text(
                ".method protected F(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V\n"
                "    .locals 1\n\n"
                "    :cond_1\n"
                "    :goto_0\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )
            icon_prov.write_text(
                ".method public E(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/usercenter/profile/bean/MeItemInfo;)V\n"
                "    .locals 9\n\n"
                "    :cond_1\n"
                "    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    :goto_6\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )

            first = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertTrue(first)
            second = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertFalse(second)

            me_out = me_frag.read_text(encoding="utf-8")
            self.assertIn("Lapp/patches/ui/MeUiHelper;->setupMeFragment", me_out)
            self.assertEqual(me_out.count("Lapp/patches/ui/MeUiHelper;->syncOledState"), 2)

            prov_out = hist_prov.read_text(encoding="utf-8")
            self.assertIn(".locals 11", prov_out)
            self.assertIn("move-object v10, p1", prov_out)
            self.assertIn("move-object v9, v3", prov_out)
            self.assertIn("Lapp/patches/ui/MeUiHelper;->styleHistorySection", prov_out)

            card_out = hist_card.read_text(encoding="utf-8")
            self.assertIn(".locals 4", card_out)
            self.assertIn("Lapp/patches/ui/MeUiHelper;->bindContinueWatchingCard", card_out)

            icon_out = icon_prov.read_text(encoding="utf-8")
            self.assertIn(".locals 11", icon_out)
            self.assertIn("move-object v9, v0", icon_out)
            self.assertIn("move-object v10, p1", icon_out)
            self.assertIn("Lapp/patches/ui/MeUiHelper;->styleMeIconItem", icon_out)

            vm_out = me_vm.read_text(encoding="utf-8")
            self.assertIn("# Bottom Setting item moved to top-right Me header by modern_me_redesign", vm_out)
            self.assertEqual(vm_out.count("Ljava/util/List;->add(Ljava/lang/Object;)Z"), 1)

            main_out = main_act.read_text(encoding="utf-8")
            self.assertIn("Lapp/patches/ui/MeUiHelper;->tagAndSyncMeDockTab", main_out)
            self.assertIn("Lapp/patches/ui/MeUiHelper;->syncMainActivityDockDot", main_out)

    def test_modern_downloads_redesign_patch(self):
        import importlib.util
        import shutil
        import tempfile
        from pathlib import Path

        repo_root = Path(WORKSPACE)
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        group = next((g for g in profile.patch_groups if g.id == "modern_downloads_redesign"), None)
        self.assertIsNotNone(group)
        self.assertTrue(group.default)
        self.assertIn("patch_downloads_redesign.py", group.hooks)

        base_dir = repo_root / "patches" / "com.community.newroom" / "base"
        for rel_file in group.files:
            self.assertTrue((base_dir / rel_file).is_file(), f"Missing {rel_file}")

        helper_smali = (base_dir / "smali_classes8/app/patches/ui/DownloadsUiHelper.smali").read_text(encoding="utf-8")
        self.assertNotIn("#000000", helper_smali)
        self.assertIn('"app.patches.ui.OledModeHelper"', helper_smali)
        self.assertIn('"resolveBgColor"', helper_smali)
        self.assertIn('"applySurface"', helper_smali)
        self.assertIn('"miku_blur_target"', helper_smali)
        self.assertIn('"miku_dl_panel_back"', helper_smali)
        self.assertIn('"miku_dl_empty_view"', helper_smali)
        self.assertIn("computeEffectiveStatusBarPx", helper_smali)
        self.assertNotIn('"Saved Library"', helper_smali)
        self.assertNotIn('"miku_dl_storage_pill"', helper_smali)
        self.assertIn("bg_miku_dl_circle_glass", helper_smali)
        self.assertNotIn("bg_miku_clear_pill", helper_smali)
        self.assertNotIn("bg_miku_play_circle", helper_smali)
        self.assertNotIn("forwardClickToParentAndBounce", helper_smali)

        hooks_dir = repo_root / "patches" / "com.community.newroom" / "hooks"
        spec = importlib.util.spec_from_file_location(
            "patch_downloads_redesign", hooks_dir / "patch_downloads_redesign.py"
        )
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        # Verify every ViewBinding and BaseViewHolder ID contract across all 8 layouts.
        self.assertEqual(len(hook_mod.LAYOUT_FILES), 8)
        self.assertIn('android:id="@id/clRootView"', hook_mod.LAYOUT_FILES["fragment_download_main.xml"])
        self.assertIn('android:background="@color/bg_01"', hook_mod.LAYOUT_FILES["fragment_download_main.xml"])
        self.assertIn('android:id="@id/fl_container"', hook_mod.LAYOUT_FILES["fragment_download_main.xml"])
        self.assertIn('android:tag="miku_blur_target"', hook_mod.LAYOUT_FILES["fragment_download_main.xml"])
        for req_id in ("cl_root", "flDownloadingContainer", "tv_available_size", "magic_indicator", "view_pager"):
            self.assertIn(f'@id/{req_id}', hook_mod.LAYOUT_FILES["fragment_file_manager.xml"])
        self.assertNotIn('tv_available_size" style="@style/style_medium_small_text" android:layout_width="wrap_content" android:layout_height="wrap_content" android:includeFontPadding="false" android:textColor="#ff9898a2" android:visibility="gone"', hook_mod.LAYOUT_FILES["fragment_file_manager.xml"])
        for req_id in ("tv_title", "tv_transfer", "premiumProTip", "premiumProBg", "premiumProTitle", "premiumProUnlock"):
            self.assertIn(f'@id/{req_id}', hook_mod.LAYOUT_FILES["layout_downloading_title.xml"])
        for req_id in ("card_cover", "tv_name", "tv_ep", "pb_download", "tv_state_progress", "speedLimitContainer", "tvSpeedLimitSpeed", "tv_time_or_status", "iv_state_bg", "iv_more"):
            self.assertIn(f'@id/{req_id}', hook_mod.LAYOUT_FILES["adapter_downloading_item.xml"])
        for req_id in ("cl_item_root", "card_cover", "tv_name", "tv_ep", "tv_series_count", "tv_series_line", "tv_file_size", "tv_save_file_name", "tv_read_progress", "tv_save_to", "tv_btn", "iv_more"):
            self.assertIn(f'@id/{req_id}', hook_mod.LAYOUT_FILES["adapter_downloaded_item.xml"])
        for req_id in ("title_layout", "container"):
            self.assertIn(f'@id/{req_id}', hook_mod.LAYOUT_FILES["activity_download_series_list.xml"])

        apk_full = repo_root / "scratch" / "apk_full"
        with tempfile.TemporaryDirectory(prefix="downloads_redesign_test_") as tmp_dir:
            work = Path(tmp_dir)
            (work / "res/layout").mkdir(parents=True)
            targets = [
                ("smali_classes7/com/transsnet/downloader/fragment/DownloadMainFragment.smali", base_dir),
                ("smali/com/transsnet/downloader/fragment/FileManagerFragment.smali", base_dir),
                ("smali_classes7/com/transsnet/downloader/fragment/DownloadingListFragment.smali", base_dir),
                ("smali_classes7/com/transsnet/downloader/fragment/DownloadedBaseFragment.smali", base_dir),
                ("smali_classes7/com/transsnet/downloader/fragment/DownloadedListFragment.smali", apk_full),
                ("smali_classes7/ly/g.smali", apk_full),
                ("smali_classes7/ly/f.smali", base_dir),
                ("smali_classes7/ly/a.smali", apk_full),
                ("smali_classes7/com/transsnet/downloader/activity/DownloadSeriesListActivity.smali", apk_full),
            ]
            for rel, src_root in targets:
                src = src_root / rel
                self.assertTrue(src.is_file(), f"Missing fixture {src}")
                dst = work / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(src, dst)

            first = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertTrue(first)
            second = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertFalse(second)

            main_out = (work / "smali_classes7/com/transsnet/downloader/fragment/DownloadMainFragment.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->setupDownloadMain", main_out)
            self.assertEqual(main_out.count("DownloadsUiHelper;->syncMainOled"), 2)

            fm_out = (work / "smali/com/transsnet/downloader/fragment/FileManagerFragment.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->setupFileManager", fm_out)
            self.assertIn("DownloadsUiHelper;->updateStoragePill", fm_out)
            self.assertIn("DownloadsUiHelper;->showDownloadingContainerAnimated", fm_out)
            self.assertIn("DownloadsUiHelper;->hideDownloadingContainerAnimated", fm_out)

            dl_out = (work / "smali_classes7/com/transsnet/downloader/fragment/DownloadingListFragment.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->styleDownloadingHeader", dl_out)

            db_out = (work / "smali_classes7/com/transsnet/downloader/fragment/DownloadedBaseFragment.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->styleDownloadedRecycler", db_out)

            empty_out = (work / "smali_classes7/com/transsnet/downloader/fragment/DownloadedListFragment.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->createDownloadsEmptyView", empty_out)
            self.assertIn("DownloadsUiHelper;->onDownloadedListSubmit", empty_out)
            self.assertNotIn("Lcom/tn/lib/view/StateView;-><init>", empty_out)

            g_out = (work / "smali_classes7/ly/g.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->styleDownloadingItem", g_out)

            f_out = (work / "smali_classes7/ly/f.smali").read_text(encoding="utf-8")
            self.assertEqual(f_out.count("DownloadsUiHelper;->styleDownloadedItem"), 2)

            a_out = (work / "smali_classes7/ly/a.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->styleAllEpisodesItem", a_out)

            ser_out = (work / "smali_classes7/com/transsnet/downloader/activity/DownloadSeriesListActivity.smali").read_text(encoding="utf-8")
            self.assertIn("DownloadsUiHelper;->setupSeriesListActivity", ser_out)

    def test_battery_saver_and_haptics_hook_and_group(self):
        import importlib.util
        import json
        import shutil
        import tempfile
        from pathlib import Path

        repo_root = Path(WORKSPACE)
        groups_path = repo_root / "patches/com.community.newroom/patch_groups.json"
        groups = json.loads(groups_path.read_text(encoding="utf-8"))
        by_id = {g["id"]: g for g in groups}
        self.assertIn("battery_saver_and_haptics", by_id)
        group = by_id["battery_saver_and_haptics"]
        self.assertTrue(group["default"])
        self.assertEqual(group["hooks"], ["patch_battery_saver_and_haptics.py"])

        base_dir = repo_root / "patches/com.community.newroom/base"
        for rel in group["files"]:
            self.assertTrue((base_dir / rel).is_file(), f"Missing file in base/: {rel}")

        fx_smali = (base_dir / "smali_classes8/app/patches/ui/MikuFxHelper.smali").read_text(encoding="utf-8")
        for sym in (
            "isBatterySaverEnabled",
            "toggleBatterySaver",
            "isHapticsEffectiveEnabled",
            "toggleHaptics",
            "performTak",
            "drawBatterySaverFlatHeader",
            "drawBatterySaverFlatPill",
        ):
            self.assertIn(sym, fx_smali)

        me_smali = (base_dir / "smali_classes8/app/patches/ui/MeUiHelper.smali").read_text(encoding="utf-8")
        me_wl_smali = (base_dir / "smali_classes8/app/patches/ui/MeUiHelper$WatchlistAdapter.smali").read_text(encoding="utf-8")
        self.assertIn('"item_miku_wl_view_all_card"', me_wl_smali)
        self.assertIn("queryTopContinueWatchingSync", me_smali)
        self.assertIn("MikuFxHelper;->isBatterySaverEnabled", me_smali)

        # Ensure zero haptic integration inside video player helpers
        for player_helper in (
            "JioPlayerSettingsHelper.smali",
            "JioPlayerUiV2Helper.smali",
            "PlayerV2FixesHelper.smali",
            "PortraitSettingsSheetHelper.smali",
        ):
            txt = (base_dir / f"smali_classes2/app/patches/ui/{player_helper}").read_text(encoding="utf-8")
            self.assertNotIn("MikuFxHelper", txt)

        spec = importlib.util.spec_from_file_location(
            "patch_battery_saver_and_haptics",
            repo_root / "patches/com.community.newroom/hooks/patch_battery_saver_and_haptics.py",
        )
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        # Run full Settings chain + GPU/Blur + Bounce stubs to verify exact row ordering & idempotency
        with tempfile.TemporaryDirectory() as td:
            work = Path(td)
            apk_full = repo_root / "scratch/apk_full"
            # Seed key smali fixtures
            copy_pairs = [
                ("smali_classes7/com/mymovie/MyApp.smali", base_dir),
                ("smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali", base_dir),
                ("smali_classes2/app/patches/ui/GpuUiCompat$Api31DockDrawable.smali", base_dir),
                ("smali_classes2/app/patches/ui/GpuUiCompat$Api31RealtimeBlur.smali", base_dir),
                ("smali_classes2/app/patches/ui/DockStylePatch.smali", base_dir),
                ("smali_classes2/app/patches/ui/ComposeBounceIndication$Node.smali", base_dir),
                ("smali_classes6/com/miku/animation/BounceAnimationHelper.smali", base_dir),
                ("smali_classes6/com/miku/animation/BounceAnimationHelper$2.smali", base_dir),
                ("smali_classes6/com/miku/animation/BounceAnimationHelper$3.smali", base_dir),
                ("smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali", base_dir),
                ("smali_classes7/com/transsion/usercenter/setting/adapter/g.smali", apk_full),
                ("smali_classes5/com/transsion/home/adapter/trending/provider/i0.smali", apk_full),
            ]
            for rel, src_root in copy_pairs:
                src = src_root / rel
                self.assertTrue(src.is_file(), f"Missing fixture {src}")
                dst = work / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(src, dst)

            # Pre-seed full toggle chain before Battery Saver & Haptics to assert exact ordering
            sa_path = work / "smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali"
            for mod_name, fn_name in (
                ("patch_oled_mode", "_patch_setting_activity"),
                ("patch_nsfw_toggle", "_patch_setting_activity"),
                ("patch_pip_and_media_controls", "_patch_setting_activity"),
            ):
                sp_mod = importlib.util.spec_from_file_location(
                    mod_name, repo_root / f"patches/com.community.newroom/hooks/{mod_name}.py"
                )
                loaded_mod = importlib.util.module_from_spec(sp_mod)
                sp_mod.loader.exec_module(loaded_mod)
                getattr(loaded_mod, fn_name)(work, False)
            pm_spec = importlib.util.spec_from_file_location(
                "patch_permissions_manager",
                repo_root / "patches/com.community.newroom/hooks/patch_permissions_manager.py",
            )
            pm_mod = importlib.util.module_from_spec(pm_spec)
            pm_spec.loader.exec_module(pm_mod)
            pm_mod.apply_hook(str(work), app_profile=None, verbose=False)

            first = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertTrue(first)
            second = hook_mod.apply_hook(str(work), app_profile=None, verbose=False)
            self.assertFalse(second)

            sa_out = sa_path.read_text(encoding="utf-8")
            self.assertIn("batterySaverItem:Lvw/b;", sa_out)
            self.assertIn("hapticsItem:Lvw/b;", sa_out)
            self.assertIn("cond_miku_bs_no_prev", sa_out)
            self.assertIn("MikuFxHelper;->toggleBatterySaver", sa_out)
            self.assertIn("MikuFxHelper;->toggleHaptics", sa_out)
            self.assertIn("MikuFxHelper;->performTakGlobal", sa_out)
            # Independent toggles -> PiP/Media Controls -> Battery Saver/Haptics exact sequence
            self.assertLess(sa_out.index('"OLED Mode"'), sa_out.index('"NSFW Filter"'))
            self.assertLess(sa_out.index('"NSFW Filter"'), sa_out.index('"Picture-in-Picture"'))
            self.assertLess(sa_out.index('"Picture-in-Picture"'), sa_out.index('"Media Player Controls"'))
            self.assertLess(sa_out.index('"Media Player Controls"'), sa_out.index('"Battery Saver"'))
            self.assertLess(sa_out.index('"Battery Saver"'), sa_out.index('"Haptics"'))

            pb_out = (work / "smali_classes2/app/patches/ui/ProgressiveBlurHeaderView.smali").read_text(encoding="utf-8")
            self.assertIn("MikuFxHelper;->drawBatterySaverFlatHeader", pb_out)
            dock_out = (work / "smali_classes2/app/patches/ui/GpuUiCompat$Api31DockDrawable.smali").read_text(encoding="utf-8")
            self.assertIn("MikuFxHelper;->drawBatterySaverFlatPill", dock_out)
            bounce_out = (work / "smali_classes6/com/miku/animation/BounceAnimationHelper$2.smali").read_text(encoding="utf-8")
            self.assertIn("MikuFxHelper;->performTak", bounce_out)

    def test_me_website_redirect_and_watchlist_plain_mode(self):
        import importlib.util
        import shutil
        import tempfile
        from pathlib import Path

        repo_root = Path(WORKSPACE)
        base_dir = repo_root / "patches/com.community.newroom/base"
        apk_full = repo_root / "scratch/apk_full"

        me_frag_xml = (base_dir / "res/layout/fragment_me.xml").read_text(encoding="utf-8")
        self.assertIn("@+id/miku_me_website_btn", me_frag_xml)
        self.assertIn("@mipmap/ic_home_mb_logo", me_frag_xml)
        self.assertIn("@drawable/bg_miku_header_logo_btn", me_frag_xml)
        self.assertTrue((base_dir / "res/drawable/bg_miku_header_logo_btn.xml").is_file())

        me_helper_java = (repo_root / "scratch/MeUiHelper.java").read_text(encoding="utf-8")
        self.assertNotIn('desCount + " • " + allLabel', me_helper_java)
        self.assertNotIn("attachStartSnapCarousel(wlRv", me_helper_java)
        self.assertNotIn("applyCarouselVisuals(wlRv", me_helper_java)
        self.assertNotIn("attachInwardPress(holder.root", me_helper_java)
        self.assertIn("public static void openOfficialWebsite", me_helper_java)
        self.assertIn("clearWatchlistVisuals((RecyclerView) wlRv)", me_helper_java)
        cw_tail_xml = (base_dir / "res/layout/item_miku_cw_view_all_card.xml").read_text(encoding="utf-8")
        wl_tail_xml = (base_dir / "res/layout/item_miku_wl_view_all_card.xml").read_text(encoding="utf-8")
        self.assertIn("@+id/miku_cw_all_brand_logo", cw_tail_xml)
        self.assertIn("@+id/miku_wl_all_brand_logo", wl_tail_xml)
        perm_java = (repo_root / "scratch/PermissionsHelper.java").read_text(encoding="utf-8")
        self.assertIn("SettingsBottomBlurView", perm_java)
        upd_java = (repo_root / "scratch/MikuUpdateHelper.java").read_text(encoding="utf-8")
        self.assertIn("https://api.github.com/repos/naitiktuxx/miku-release/releases/latest", upd_java)
        self.assertIn("Update Available", upd_java)

        spec = importlib.util.spec_from_file_location(
            "patch_me_website_redirect",
            repo_root / "patches/com.community.newroom/hooks/patch_me_website_redirect.py",
        )
        hook_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(hook_mod)

        with tempfile.TemporaryDirectory() as td:
            work = Path(td)
            for rel, src_root in (
                ("smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali", base_dir),
                ("smali_classes7/com/transsion/usercenter/setting/adapter/h.smali", apk_full),
                ("smali_classes7/com/transsion/usercenter/setting/adapter/e.smali", apk_full),
                ("smali_classes7/com/transsion/usercenter/setting/adapter/g.smali", apk_full),
            ):
                src = src_root / rel
                self.assertTrue(src.is_file(), f"Missing fixture {src}")
                dst = work / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(src, dst)

            self.assertTrue(hook_mod.apply_hook(str(work), app_profile=None, verbose=False))
            self.assertFalse(hook_mod.apply_hook(str(work), app_profile=None, verbose=False))

            sa_out = (work / "smali_classes7/com/transsion/usercenter/setting/SettingActivity.smali").read_text(encoding="utf-8")
            self.assertIn("currentVersionItem:Lvw/b;", sa_out)
            self.assertIn("officialWebsiteItem:Lvw/b;", sa_out)
            self.assertIn('"App & Updates"', sa_out)
            self.assertIn('"Miku"', sa_out)
            self.assertIn("MikuUpdateHelper;->getInstalledVersionPillText", sa_out)
            self.assertIn("MikuUpdateHelper;->getSettingTitleText", sa_out)
            self.assertIn("MikuUpdateHelper;->getSettingRightText", sa_out)
            self.assertIn("MikuUpdateHelper;->openCurrentReleasePage", sa_out)
            self.assertIn("MikuUpdateHelper;->openLatestReleasePage", sa_out)
            self.assertIn("MikuUpdateHelper;->syncOnSettingResume", sa_out)
            self.assertIn(".method public final onMikuUpdateStateChanged()V", sa_out)
            self.assertIn("R$string;->user_setting:I", sa_out)
            self.assertNotIn("user_setting_title_app", sa_out)
            self.assertLess(sa_out.index('"App & Updates"'), sa_out.index('"Miku"'))
            self.assertLess(sa_out.index('"Miku"'), sa_out.index("MikuUpdateHelper;->getSettingTitleText"))
            self.assertLess(sa_out.index("MikuUpdateHelper;->getSettingTitleText"), sa_out.index("R$string;->user_setting:I"))

            h_out = (work / "smali_classes7/com/transsion/usercenter/setting/adapter/h.smali").read_text(encoding="utf-8")
            self.assertIn("cond_miku_title_str", h_out)
            e_out = (work / "smali_classes7/com/transsion/usercenter/setting/adapter/e.smali").read_text(encoding="utf-8")
            self.assertIn("cond_miku_arrow_title", e_out)

            perm_spec = importlib.util.spec_from_file_location(
                "patch_permissions_manager",
                repo_root / "patches/com.community.newroom/hooks/patch_permissions_manager.py",
            )
            perm_mod = importlib.util.module_from_spec(perm_spec)
            perm_spec.loader.exec_module(perm_mod)
            perm_mod.apply_hook(str(work), app_profile=None, verbose=False)
            g_out = (work / "smali_classes7/com/transsion/usercenter/setting/adapter/g.smali").read_text(encoding="utf-8")
            self.assertIn("MikuSwitchView", g_out)

    def test_episode_skeleton_loading_and_batch_loader(self):
        profile = AppManager.find_app_profile("com.community.newroom")
        self.assertIsNotNone(profile)
        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        base_dir = os.path.join(repo_root, "patches", "com.community.newroom", "base")

        redesign_group = profile.get_patch_group("modern_video_player_redesign")
        self.assertIsNotNone(redesign_group)
        self.assertIn("smali_classes2/app/patches/ui/PlayerV2FixesHelper$AllEpisodesObserver.smali", redesign_group.files)

        # Verify base skeleton layouts & helper symbols
        for rel in (
            "res/layout/default_movie_detail_skeleton_drawing_layout.xml",
            "res/layout/default_movie_detail_skeleton_drawing_layout_2.xml",
            "res/layout/fragment_episode.xml",
            "res/layout/fragment_resource_detector_layout.xml",
        ):
            with open(os.path.join(base_dir, rel), "r", encoding="utf-8") as f:
                txt = f.read()
            self.assertIn('android:tag="miku_episode_skeleton"', txt)
            self.assertIn("ShimmerLinearLayout", txt)

        with open(os.path.join(base_dir, "res/layout/fragment_all_episodes.xml"), "r", encoding="utf-8") as f:
            self.assertIn('android:tag="miku_all_ep_skeleton"', f.read())

        with open(os.path.join(base_dir, "smali_classes2/app/patches/ui/PlayerV2FixesHelper.smali"), "r", encoding="utf-8") as f:
            p2 = f.read()
        for sym in (
            ".method public static buildEpisodeMediaList(",
            ".method public static buildEpisodeTabMap(",
            ".method public static sizeEpisodeSkeletonPills(",
            ".method public static syncPendingEpisodeSkeleton(",
            ".method public static removePendingEpisodeSkeleton(",
            ".method public static syncEpisodeFragmentSkeleton(",
            ".method public static syncAllEpisodesLoading(",
            "PlayerV2FixesHelper$AllEpisodesObserver",
        ):
            self.assertIn(sym, p2)

        # Verify hook transforms on StreamDetailFragment, VideoEpisodeFragment, ResourceDetectorFragment, and VideoDetailViewModel
        dir_ep = os.path.join(self.temp_dir, "episode_skeleton_test")
        for rel in (
            "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
            "smali_classes7/com/transsion/videodetail/VideoEpisodeFragment.smali",
            "smali_classes6/com/transsion/moviedetail/fragment/ResourceDetectorFragment.smali",
            "res/layout/fragment_episode.xml",
            "res/layout/fragment_resource_detector_layout.xml",
        ):
            dst = os.path.join(dir_ep, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(os.path.join(base_dir, rel), dst)

        vm_rel = "smali_classes7/com/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1.smali"
        vm_dst = os.path.join(dir_ep, vm_rel)
        os.makedirs(os.path.dirname(vm_dst), exist_ok=True)
        with open(vm_dst, "w", encoding="utf-8") as f:
            f.write(
                ".class final Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;\n"
                ".super Lkotlin/coroutines/jvm/internal/SuspendLambda;\n\n"
                ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 2\n"
                "    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;\n"
                "    return-object p1\n"
                ".end method\n"
            )

        import importlib.util
        hook_path = os.path.join(repo_root, "patches", "com.community.newroom", "hooks", "patch_video_player_redesign.py")
        spec = importlib.util.spec_from_file_location("patch_video_player_redesign_ep_test", hook_path)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        mod.apply_hook(dir_ep, None, verbose=False)

        with open(os.path.join(dir_ep, "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali"), "r", encoding="utf-8") as f:
            sd = f.read()
        self.assertEqual(sd.count("PlayerV2FixesHelper;->syncPendingEpisodeSkeleton("), 2)
        self.assertEqual(sd.count("PlayerV2FixesHelper;->removePendingEpisodeSkeleton("), 1)

        with open(os.path.join(dir_ep, "smali_classes7/com/transsion/videodetail/VideoEpisodeFragment.smali"), "r", encoding="utf-8") as f:
            ve = f.read()
        self.assertEqual(ve.count("PlayerV2FixesHelper;->syncEpisodeFragmentSkeleton("), 3)

        with open(os.path.join(dir_ep, "smali_classes6/com/transsion/moviedetail/fragment/ResourceDetectorFragment.smali"), "r", encoding="utf-8") as f:
            rd = f.read()
        self.assertEqual(rd.count("PlayerV2FixesHelper;->sizeEpisodeSkeletonPills("), 1)

        with open(vm_dst, "r", encoding="utf-8") as f:
            vm = f.read()
        self.assertIn("Lcom/transsnet/downloader/manager/g;->f(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", vm)
        self.assertIn("PlayerV2FixesHelper;->buildEpisodeMediaList(", vm)
        self.assertIn("PlayerV2FixesHelper;->buildEpisodeTabMap(", vm)

        with open(os.path.join(dir_ep, "res/layout/fragment_episode.xml"), "r", encoding="utf-8") as f:
            fe = f.read()
        self.assertIn('android:tag="miku_episode_skeleton"', fe)
        self.assertIn("ShimmerLinearLayout", fe)


if __name__ == "__main__":
    unittest.main()
