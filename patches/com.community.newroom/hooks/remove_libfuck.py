import os
import re


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Removes the bundled dummy official-cert APK (libfuck.so) across all ABIs
    and strips the SignSpoof.install() call from MyApp.smali.
    """
    lib_root = os.path.join(decompiled_dir, "lib")
    removed_files = 0
    removed_bytes = 0

    if os.path.isdir(lib_root):
        for arch in sorted(os.listdir(lib_root)):
            target = os.path.join(lib_root, arch, "libfuck.so")
            if os.path.isfile(target):
                removed_bytes += os.path.getsize(target)
                os.remove(target)
                removed_files += 1
                if verbose:
                    print(f"    Removed {os.path.join('lib', arch, 'libfuck.so')}")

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
            print(f"  -> Disabled SignSpoof.install() in MyApp.smali")
