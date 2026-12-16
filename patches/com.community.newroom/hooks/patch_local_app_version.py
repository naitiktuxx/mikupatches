import json
import os
import re
import time
import urllib.error
import urllib.request
from pathlib import Path
from typing import Optional

TARGET_VERSION_CODE = "90020130"
TARGET_VERSION_NAME = "2.3.0"

UNIVERSAL_VERSION_CODE_BASE = 900_000_000
UNIVERSAL_EPOCH_2026_SEC = 1_767_225_600  # 2026-01-01T00:00:00Z
MAX_ANDROID_VERSION_CODE = 2_147_483_647
LATEST_RELEASE_URL = "https://github.com/naitiktuxx/miku-release/releases/latest"
METADATA_URL = "https://raw.githubusercontent.com/naitiktuxx/miku-release/metadata/latest.json"
RELEASE_API_URL = "https://api.github.com/repos/naitiktuxx/miku-release/releases/latest"


class _NoRedirectHandler(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        return None


def _parse_ver_tuple(ver_str: Optional[str]) -> tuple[int, ...]:
    if not ver_str:
        return ()
    m = re.search(r"(\d+(?:\.\d+)+)", str(ver_str))
    if not m:
        return ()
    try:
        return tuple(int(part) for part in m.group(1).split("."))
    except ValueError:
        return ()


def _pick_newer_version(ver_a: Optional[str], ver_b: Optional[str]) -> Optional[str]:
    ta = _parse_ver_tuple(ver_a)
    tb = _parse_ver_tuple(ver_b)
    if ta and tb:
        return ver_a if ta >= tb else ver_b
    return ver_a if ta else (ver_b if tb else None)


def _compute_time_version_code(build_number_offset: int = 0) -> int:
    """Return a monotonic 10-second-resolution versionCode shared by CI and local builds."""
    elapsed_slices = max(0, (int(time.time()) - UNIVERSAL_EPOCH_2026_SEC) // 10)
    code = UNIVERSAL_VERSION_CODE_BASE + elapsed_slices + max(0, build_number_offset)
    return min(code, MAX_ANDROID_VERSION_CODE)


def _fetch_redirect_version_name(timeout: float = 2.5) -> Optional[str]:
    """Fetch the latest release tag via HEAD redirect (0-second CDN cache lag, no JSON API limit)."""
    opener = urllib.request.build_opener(_NoRedirectHandler())
    req = urllib.request.Request(
        LATEST_RELEASE_URL,
        method="HEAD",
        headers={"User-Agent": "MikuPatches-Local", "Cache-Control": "no-cache"},
    )
    location = ""
    try:
        with opener.open(req, timeout=timeout) as resp:
            if resp is not None:
                headers = getattr(resp, "headers", None)
                if headers is not None:
                    location = headers.get("Location") or ""
                if not location and hasattr(resp, "geturl"):
                    location = resp.geturl() or ""
    except urllib.error.HTTPError as err:
        if err.headers is not None:
            location = err.headers.get("Location") or ""
    except Exception:
        return None

    m = re.search(r"/tag/v?(\d+(?:\.\d+)+)", location)
    return m.group(1) if m else None


def _fetch_latest_release_info(timeout: float = 2.5) -> tuple[Optional[str], Optional[int]]:
    """Best-effort fetch of latest miku-release (versionName, versionCode) for local builds."""
    for flag in ("MIKU_OFFLINE", "MIKU_SKIP_VERSION_SYNC"):
        if os.environ.get(flag, "").strip().lower() in ("1", "true", "yes"):
            return None, None

    # 1. Zero-lag HEAD redirect on /releases/latest gives exact latest tag immediately
    redirect_ver = _fetch_redirect_version_name(timeout=timeout)
    meta_ver: Optional[str] = None
    remote_code: Optional[int] = None

    # 2. Fetch rate-limit-free metadata/latest.json for version_code (and fallback version)
    try:
        req = urllib.request.Request(
            f"{METADATA_URL}?t={int(time.time())}",
            headers={"User-Agent": "MikuPatches-Local", "Cache-Control": "no-cache"},
        )
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            data = json.loads(resp.read().decode("utf-8"))
        if isinstance(data, dict):
            for raw in (data.get("version") or "", data.get("tag_name") or "", data.get("name") or ""):
                m = re.search(r"(\d+(?:\.\d+)+)", str(raw))
                if m:
                    meta_ver = m.group(1)
                    break
            raw_code = str(data.get("version_code") or "").strip()
            if raw_code.isdigit() and 0 < int(raw_code) <= MAX_ANDROID_VERSION_CODE:
                remote_code = int(raw_code)
    except Exception:
        pass

    best_ver = _pick_newer_version(redirect_ver, meta_ver)

    # 3. Query GitHub Releases API only if we still lack version/code or metadata lagged behind redirect
    need_api = best_ver is None or remote_code is None or (
        redirect_ver is not None and meta_ver is not None and redirect_ver != meta_ver
    )
    if need_api:
        try:
            req = urllib.request.Request(
                RELEASE_API_URL,
                headers={
                    "Accept": "application/vnd.github+json",
                    "User-Agent": "MikuPatches-Local",
                },
            )
            with urllib.request.urlopen(req, timeout=timeout) as resp:
                data = json.loads(resp.read().decode("utf-8"))
            if isinstance(data, dict) and not data.get("draft"):
                api_ver = None
                for raw in (data.get("tag_name") or "", data.get("name") or ""):
                    m = re.search(r"(\d+(?:\.\d+)+)", str(raw))
                    if m:
                        api_ver = m.group(1)
                        break
                best_ver = _pick_newer_version(best_ver, api_ver)

                body = str(data.get("body") or "")
                mc = re.search(r"Version code:\s*`?(\d+)`?", body, re.IGNORECASE)
                if mc:
                    parsed = int(mc.group(1))
                    if 0 < parsed <= MAX_ANDROID_VERSION_CODE:
                        remote_code = max(remote_code or 0, parsed)
        except Exception:
            pass

    return best_ver, remote_code


def resolve_target_version() -> tuple[str, str]:
    """Resolve local APK (versionCode, versionName) preventing downgrades across CI and local builds."""
    explicit_name = os.environ.get("MIKU_VERSION_NAME", "").strip()
    explicit_code = os.environ.get("MIKU_VERSION_CODE", "").strip()
    build_number = os.environ.get("MIKU_BUILD_NUMBER", "").strip()
    build_offset = int(build_number) if (build_number.isdigit() and int(build_number) > 0) else 0

    if explicit_name:
        version_name = explicit_name
        remote_code = None
    else:
        synced_name, remote_code = _fetch_latest_release_info()
        version_name = synced_name or TARGET_VERSION_NAME

    if explicit_code.isdigit() and int(explicit_code) > 0:
        return explicit_code, version_name

    candidate = _compute_time_version_code(build_offset)
    if remote_code is not None and remote_code <= MAX_ANDROID_VERSION_CODE:
        candidate = max(candidate, remote_code)

    return str(min(candidate, MAX_ANDROID_VERSION_CODE)), version_name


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
