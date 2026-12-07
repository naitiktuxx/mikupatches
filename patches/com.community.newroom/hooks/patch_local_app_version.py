import os
import re
from pathlib import Path

TARGET_VERSION_CODE = "90020129"
TARGET_VERSION_NAME = "1.0"


def _update_apktool_yml(yml_path: Path, verbose: bool = False) -> bool:
    """Update versionCode and versionName under apktool.yml versionInfo without altering server logic."""
    content = yml_path.read_text(encoding="utf-8", errors="ignore")
    updated = content

    # Only touch versionCode / versionName inside an existing versionInfo section
    version_block_re = re.compile(
        r"(^versionInfo:[ \t]*\r?\n)([ \t]+[^\r\n]+(?:\r?\n[ \t]+[^\r\n]+)*)?",
        re.MULTILINE,
    )
    match = version_block_re.search(updated)
    if match:
        header = match.group(1)
        body = match.group(2) or ""
        new_body = body

        if re.search(r"^[ \t]+versionCode\s*:", new_body, re.MULTILINE):
            new_body = re.sub(
                r"^([ \t]+versionCode\s*:\s*)['\"]?[^'\"\r\n]+['\"]?",
                rf"\g<1>{TARGET_VERSION_CODE}",
                new_body,
                flags=re.MULTILINE,
            )
        else:
            indent_m = re.search(r"^([ \t]+)\S", new_body, re.MULTILINE)
            indent = indent_m.group(1) if indent_m else "  "
            prefix = "\n" if new_body and not new_body.endswith("\n") else ""
            new_body = f"{new_body}{prefix}{indent}versionCode: {TARGET_VERSION_CODE}"

        if re.search(r"^[ \t]+versionName\s*:", new_body, re.MULTILINE):
            new_body = re.sub(
                r"^([ \t]+versionName\s*:\s*)['\"]?[^'\"\r\n]+['\"]?",
                rf"\g<1>{TARGET_VERSION_NAME}",
                new_body,
                flags=re.MULTILINE,
            )
        else:
            indent_m = re.search(r"^([ \t]+)\S", new_body, re.MULTILINE)
            indent = indent_m.group(1) if indent_m else "  "
            prefix = "\n" if new_body and not new_body.endswith("\n") else ""
            new_body = f"{new_body}{prefix}{indent}versionName: {TARGET_VERSION_NAME}"

        updated = updated[: match.start()] + header + new_body + updated[match.end() :]
    else:
        suffix = "" if updated.endswith("\n") or not updated else "\n"
        updated = (
            f"{updated}{suffix}versionInfo:\n"
            f"  versionCode: {TARGET_VERSION_CODE}\n"
            f"  versionName: {TARGET_VERSION_NAME}\n"
        )

    if updated != content:
        yml_path.write_text(updated, encoding="utf-8")
        if verbose:
            print(f"    [OK] apktool.yml -> versionCode={TARGET_VERSION_CODE}, versionName={TARGET_VERSION_NAME}")
        return True
    return False


def _update_manifest_xml(manifest_path: Path, verbose: bool = False) -> bool:
    """Update explicit android:versionCode / android:versionName attributes if present in plain-text XML."""
    raw = manifest_path.read_bytes()
    if len(raw) >= 2 and raw[0:2] == b"\x03\x00":
        return False

    content = raw.decode("utf-8", errors="ignore")
    updated = re.sub(
        r"""(android:versionCode\s*=\s*)(["'])[^"']*\2""",
        rf"\g<1>\g<2>{TARGET_VERSION_CODE}\g<2>",
        content,
    )
    updated = re.sub(
        r"""(android:versionName\s*=\s*)(["'])[^"']*\2""",
        rf"\g<1>\g<2>{TARGET_VERSION_NAME}\g<2>",
        updated,
    )
    if updated != content:
        manifest_path.write_text(updated, encoding="utf-8")
        if verbose:
            print(f"    [OK] AndroidManifest.xml -> versionCode={TARGET_VERSION_CODE}, versionName={TARGET_VERSION_NAME}")
        return True
    return False


def apply_hook(decompiled_dir, app_profile=None, verbose: bool = False) -> bool:
    """Set only the local APK / Android PackageManager version to 1.0 (versionCode=90020129)."""
    root = Path(decompiled_dir)
    changed = False

    yml_path = root / "apktool.yml"
    if yml_path.is_file():
        changed |= _update_apktool_yml(yml_path, verbose=verbose)

    manifest_path = root / "AndroidManifest.xml"
    if manifest_path.is_file():
        changed |= _update_manifest_xml(manifest_path, verbose=verbose)

    if changed:
        print(f"  -> Set local APK version to v{TARGET_VERSION_NAME} (versionCode {TARGET_VERSION_CODE})")
    elif verbose:
        print(f"  -> Local APK version already set to v{TARGET_VERSION_NAME} (versionCode {TARGET_VERSION_CODE})")
    return changed
