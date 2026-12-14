import os
import re


def _remove_abi_library(decompiled_dir, lib_name, verbose=False):
    """Remove a native library across all ABI folders under lib/."""
    lib_root = os.path.join(decompiled_dir, "lib")
    removed_files = 0
    removed_bytes = 0

    if os.path.isdir(lib_root):
        for arch in sorted(os.listdir(lib_root)):
            target = os.path.join(lib_root, arch, lib_name)
            if os.path.isfile(target):
                removed_bytes += os.path.getsize(target)
                os.remove(target)
                removed_files += 1
                if verbose:
                    print(f"    Removed {os.path.join('lib', arch, lib_name)}")

    return removed_files, removed_bytes


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Removes the bundled dummy official-cert APK (libfuck.so) across all ABIs,
    strips the SignSpoof.install() call from MyApp.smali, and deletes unused SignSpoof.smali.
    Note: libdexloader.so and Abdullah/loader are preserved when present because the
    upstream MovieBox_4.0.apk input uses Dex2C native methods compiled into libdexloader.so.
    """
    removed_files, removed_bytes = _remove_abi_library(
        decompiled_dir, "libfuck.so", verbose=verbose
    )
    if removed_files > 0:
        mb = removed_bytes / (1024 * 1024)
        print(f"  -> Removed {removed_files} libfuck.so binary(ies) ({mb:.2f} MiB saved)")

    myapp_path = os.path.join(
        decompiled_dir, "smali_classes7", "com", "mymovie", "MyApp.smali"
    )
    if os.path.isfile(myapp_path):
        with open(myapp_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()

        new_content, count = re.subn(
            r"^[ \t]*invoke-static \{\}, Lcom/mymovie/SignSpoof;->install\(\)V\r?\n?",
            "",
            content,
            flags=re.MULTILINE,
        )
        if count > 0:
            with open(myapp_path, "w", encoding="utf-8") as f:
                f.write(new_content)
            print("  -> Disabled SignSpoof.install() in MyApp.smali")

    # Remove unused SignSpoof.smali once MyApp.smali no longer invokes it
    signspoof_path = os.path.join(
        decompiled_dir, "smali_classes7", "com", "mymovie", "SignSpoof.smali"
    )
    if os.path.isfile(signspoof_path):
        os.remove(signspoof_path)
        print("  -> Removed unused SignSpoof.smali")
