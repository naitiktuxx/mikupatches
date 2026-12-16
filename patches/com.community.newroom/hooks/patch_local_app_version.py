import os
import re
from pathlib import Path

TARGET_VERSION_CODE = "90020130"
TARGET_VERSION_NAME = "2.0"


def resolve_target_version() -> tuple[str, str]:
    """Resolve local APK (versionCode, versionName) with optional CI build-number bumping."""
    version_name = os.environ.get("MIKU_VERSION_NAME", "").strip() or TARGET_VERSION_NAME

    explicit_code = os.environ.get("MIKU_VERSION_CODE", "").strip()
    if explicit_code.isdigit() and int(explicit_code) > 0:
        return explicit_code, version_name

    build_number = os.environ.get("MIKU_BUILD_NUMBER", "").strip()
    if build_number.isdigit() and int(build_number) > 0:
        return str(int(TARGET_VERSION_CODE) + int(build_number)), version_name

    return TARGET_VERSION_CODE, version_name


def _update_apktool_yml(
    yml_path: Path,
    version_code: str = TARGET_VERSION_CODE,
    version_name: str = TARGET_VERSION_NAME,
    verbose: bool = False,
) -> bool:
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
                rf"\g<1>{version_code}",
                new_body,
                flags=re.MULTILINE,
            )
        else:
            indent_m = re.search(r"^([ \t]+)\S", new_body, re.MULTILINE)
            indent = indent_m.group(1) if indent_m else "  "
            prefix = "\n" if new_body and not new_body.endswith("\n") else ""
            new_body = f"{new_body}{prefix}{indent}versionCode: {version_code}"

        if re.search(r"^[ \t]+versionName\s*:", new_body, re.MULTILINE):
            new_body = re.sub(
                r"^([ \t]+versionName\s*:\s*)['\"]?[^'\"\r\n]+['\"]?",
                rf"\g<1>{version_name}",
                new_body,
                flags=re.MULTILINE,
            )
        else:
            indent_m = re.search(r"^([ \t]+)\S", new_body, re.MULTILINE)
            indent = indent_m.group(1) if indent_m else "  "
            prefix = "\n" if new_body and not new_body.endswith("\n") else ""
            new_body = f"{new_body}{prefix}{indent}versionName: {version_name}"

        updated = updated[: match.start()] + header + new_body + updated[match.end() :]
    else:
        suffix = "" if updated.endswith("\n") or not updated else "\n"
        updated = (
            f"{updated}{suffix}versionInfo:\n"
            f"  versionCode: {version_code}\n"
            f"  versionName: {version_name}\n"
        )

    if updated != content:
        yml_path.write_text(updated, encoding="utf-8")
        if verbose:
            print(f"    [OK] apktool.yml -> versionCode={version_code}, versionName={version_name}")
        return True
    return False


def _update_manifest_xml(
    manifest_path: Path,
    version_code: str = TARGET_VERSION_CODE,
    version_name: str = TARGET_VERSION_NAME,
    verbose: bool = False,
) -> bool:
    """Update explicit android:versionCode / android:versionName attributes if present in plain-text XML."""
    raw = manifest_path.read_bytes()
    if len(raw) >= 2 and raw[0:2] == b"\x03\x00":
        return False

    content = raw.decode("utf-8", errors="ignore")
    updated = re.sub(
        r"""(android:versionCode\s*=\s*)(["'])[^"']*\2""",
        rf"\g<1>\g<2>{version_code}\g<2>",
        content,
    )
    updated = re.sub(
        r"""(android:versionName\s*=\s*)(["'])[^"']*\2""",
        rf"\g<1>\g<2>{version_name}\g<2>",
        updated,
    )
    if updated != content:
        manifest_path.write_text(updated, encoding="utf-8")
        if verbose:
            print(f"    [OK] AndroidManifest.xml -> versionCode={version_code}, versionName={version_name}")
        return True
    return False


def apply_hook(decompiled_dir, app_profile=None, verbose: bool = False) -> bool:
    """Set only the local APK / Android PackageManager version (auto-incrementing versionCode in CI)."""
    root = Path(decompiled_dir)
    version_code, version_name = resolve_target_version()
    changed = False

    yml_path = root / "apktool.yml"
    if yml_path.is_file():
        changed |= _update_apktool_yml(yml_path, version_code=version_code, version_name=version_name, verbose=verbose)

    manifest_path = root / "AndroidManifest.xml"
    if manifest_path.is_file():
        changed |= _update_manifest_xml(manifest_path, version_code=version_code, version_name=version_name, verbose=verbose)

    if changed:
        print(f"  -> Set local APK version to v{version_name} (versionCode {version_code})")
    elif verbose:
        print(f"  -> Local APK version already set to v{version_name} (versionCode {version_code})")
    return changed
