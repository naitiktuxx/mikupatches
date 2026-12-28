import json
import os
import re
import time
import urllib.error
import urllib.request
from pathlib import Path
from typing import Optional

UNIVERSAL_VERSION_CODE_BASE = 900_000_000
UNIVERSAL_EPOCH_2026_SEC = 1_767_225_600  # 2026-01-01T00:00:00Z
MAX_ANDROID_VERSION_CODE = 2_147_483_647
LATEST_RELEASE_URL = "https://github.com/naitiktuxx/miku-release/releases/latest"
METADATA_URL = "https://raw.githubusercontent.com/naitiktuxx/miku-release/metadata/latest.json"
RELEASE_API_URL = "https://api.github.com/repos/naitiktuxx/miku-release/releases/latest"

_REPO_ROOT = Path(__file__).resolve().parents[3]
CACHE_FILE = _REPO_ROOT / "framework" / ".miku_version_cache.json"

_PRERELEASE_RE = re.compile(r"(?:^|[-._])(alpha|beta|rc|dev|pre|preview|canary|nightly|snapshot)\b", re.IGNORECASE)
_VERSION_CLEAN_RE = re.compile(r"^[vV]?(\d+(?:\.\d+)*)$")


class _NoRedirectHandler(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        return None


def _strip_leading_v(ver_str: Optional[str]) -> str:
    if not ver_str:
        return ""
    s = str(ver_str).strip()
    if s.startswith(("v", "V")):
        s = s[1:].strip()
    return s


def _parse_ver_tuple(ver_str: Optional[str]) -> tuple[int, ...]:
    """Parse a strict numeric version (ignoring leading 'v'). Rejects pre-releases."""
    if not ver_str:
        return ()
    raw = str(ver_str).strip()
    if _PRERELEASE_RE.search(raw):
        return ()
    m = _VERSION_CLEAN_RE.match(raw)
    if not m:
        return ()
    try:
        return tuple(int(part) for part in m.group(1).split("."))
    except ValueError:
        return ()


def _compare_versions(ver_a: Optional[str], ver_b: Optional[str]) -> int:
    """Compare dotted versions numerically (2.10.0 > 2.9.0, 2.3 == 2.3.0)."""
    ta = _parse_ver_tuple(ver_a)
    tb = _parse_ver_tuple(ver_b)
    if not ta and not tb:
        return 0
    if ta and not tb:
        return 1
    if tb and not ta:
        return -1
    max_len = max(len(ta), len(tb))
    for i in range(max_len):
        a = ta[i] if i < len(ta) else 0
        b = tb[i] if i < len(tb) else 0
        if a > b:
            return 1
        if a < b:
            return -1
    return 0


def _compute_time_version_code(build_number_offset: int = 0) -> int:
    """Return a monotonic 10-second-resolution versionCode shared by CI and local builds."""
    elapsed_slices = max(0, (int(time.time()) - UNIVERSAL_EPOCH_2026_SEC) // 10)
    code = UNIVERSAL_VERSION_CODE_BASE + elapsed_slices + max(0, build_number_offset)
    return min(code, MAX_ANDROID_VERSION_CODE)


def _fetch_redirect_release(timeout: float = 4.0) -> tuple[Optional[str], Optional[str]]:
    """Fetch latest release tag via HEAD redirect on /releases/latest."""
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
        if not location:
            return None, f"HTTP {err.code}"
    except Exception as err:
        return None, f"{type(err).__name__}: {err}"

    m = re.search(r"/tag/([^/?#]+)", location)
    if not m:
        return None, f"no tag in Location ({location!r})"
    tag = m.group(1).strip()
    if not _parse_ver_tuple(tag):
        return None, f"invalid/prerelease tag {tag!r}"
    return _strip_leading_v(tag), None


def _fetch_metadata_release(timeout: float = 4.0) -> tuple[Optional[str], Optional[int], Optional[str]]:
    """Fetch metadata/latest.json for version and version_code, skipping drafts/prereleases."""
    try:
        req = urllib.request.Request(
            f"{METADATA_URL}?t={int(time.time())}",
            headers={"User-Agent": "MikuPatches-Local", "Cache-Control": "no-cache"},
        )
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            data = json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as err:
        return None, None, f"HTTP {err.code}"
    except Exception as err:
        return None, None, f"{type(err).__name__}: {err}"

    if not isinstance(data, dict):
        return None, None, "invalid JSON object"
    if data.get("draft") or data.get("prerelease"):
        return None, None, "skipped draft/prerelease"

    meta_ver: Optional[str] = None
    for raw in (data.get("version") or "", data.get("tag_name") or "", data.get("name") or ""):
        if _parse_ver_tuple(raw):
            meta_ver = _strip_leading_v(raw)
            break

    remote_code: Optional[int] = None
    raw_code = str(data.get("version_code") or "").strip()
    if raw_code.isdigit() and 0 < int(raw_code) <= MAX_ANDROID_VERSION_CODE:
        remote_code = int(raw_code)

    if meta_ver is None:
        return None, remote_code, "no valid published version in metadata"
    return meta_ver, remote_code, None


def _fetch_api_release(timeout: float = 4.0) -> tuple[Optional[str], Optional[int], Optional[str]]:
    """Fetch GitHub Releases API /releases/latest, skipping drafts and prereleases."""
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
    except urllib.error.HTTPError as err:
        rem = err.headers.get("X-RateLimit-Remaining") if err.headers else None
        extra = f" (ratelimit remaining={rem})" if rem is not None else ""
        return None, None, f"HTTP {err.code}{extra}"
    except Exception as err:
        return None, None, f"{type(err).__name__}: {err}"

    if not isinstance(data, dict):
        return None, None, "invalid JSON object"
    if data.get("draft") or data.get("prerelease"):
        return None, None, "skipped draft/prerelease"

    api_ver: Optional[str] = None
    for raw in (data.get("tag_name") or "", data.get("name") or ""):
        if _parse_ver_tuple(raw):
            api_ver = _strip_leading_v(raw)
            break

    remote_code: Optional[int] = None
    body = str(data.get("body") or "")
    mc = re.search(r"Version code:\s*`?(\d+)`?", body, re.IGNORECASE)
    if mc:
        parsed = int(mc.group(1))
        if 0 < parsed <= MAX_ANDROID_VERSION_CODE:
            remote_code = parsed

    if api_ver is None:
        return None, remote_code, "no valid published version in API response"
    return api_ver, remote_code, None


def _load_version_cache(cache_path: Path = CACHE_FILE) -> Optional[dict]:
    if not cache_path.is_file():
        return None
    try:
        data = json.loads(cache_path.read_text(encoding="utf-8"))
        if isinstance(data, dict) and _parse_ver_tuple(data.get("version_name")):
            return data
    except Exception:
        pass
    return None


def _save_version_cache(
    version_name: str,
    version_code: Optional[int],
    source: str,
    cache_path: Path = CACHE_FILE,
) -> None:
    try:
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        payload = {
            "version_name": version_name,
            "version_code": version_code,
            "source": source,
            "synced_at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        }
        cache_path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    except Exception as err:
        print(f"  [WARN] Failed to write version sync cache {cache_path}: {err}")


def _fetch_latest_release_info(
    timeout: float = 4.0,
    cache_path: Path = CACHE_FILE,
) -> tuple[str, Optional[int], str]:
    """
    Check ALL release sources, skip drafts/pre-releases, and pick the highest valid
    published version. Never falls back silently to a hardcoded version.
    Returns (version_name, remote_version_code, source_description).
    """
    offline_requested = any(
        os.environ.get(flag, "").strip().lower() in ("1", "true", "yes")
        for flag in ("MIKU_OFFLINE", "MIKU_SKIP_VERSION_SYNC")
    )

    errors: list[str] = []
    candidates: list[tuple[str, str]] = []
    remote_code: Optional[int] = None

    if offline_requested:
        errors.append("offline mode requested via MIKU_OFFLINE / MIKU_SKIP_VERSION_SYNC")
    else:
        # Always query ALL three sources so we pick the highest valid published version.
        redir_ver, redir_err = _fetch_redirect_release(timeout=timeout)
        if redir_ver:
            candidates.append((redir_ver, "GitHub releases/latest redirect"))
        elif redir_err:
            errors.append(f"redirect: {redir_err}")

        meta_ver, meta_code, meta_err = _fetch_metadata_release(timeout=timeout)
        if meta_ver:
            candidates.append((meta_ver, "metadata/latest.json"))
        elif meta_err:
            errors.append(f"metadata: {meta_err}")
        if meta_code is not None:
            remote_code = max(remote_code or 0, meta_code)

        api_ver, api_code, api_err = _fetch_api_release(timeout=timeout)
        if api_ver:
            candidates.append((api_ver, "GitHub Releases API"))
        elif api_err:
            errors.append(f"api: {api_err}")
        if api_code is not None:
            remote_code = max(remote_code or 0, api_code)

    if candidates:
        best_ver = candidates[0][0]
        for ver, _ in candidates[1:]:
            if _compare_versions(ver, best_ver) > 0:
                best_ver = ver
        winning_sources = [src for ver, src in candidates if _compare_versions(ver, best_ver) == 0]
        source_desc = " + ".join(winning_sources)
        if errors:
            print(f"  [WARN] Partial release sync failure ({'; '.join(errors)}); using {source_desc}")
        _save_version_cache(best_ver, remote_code, source_desc, cache_path=cache_path)
        return best_ver, remote_code, source_desc

    # All live sources failed — fall back ONLY to the last successfully synced cache with a clear warning.
    cached = _load_version_cache(cache_path=cache_path)
    reason = "; ".join(errors) if errors else "no valid published version found"
    if cached is not None:
        cached_ver = _strip_leading_v(cached.get("version_name"))
        raw_cached_code = cached.get("version_code")
        cached_code = int(raw_cached_code) if isinstance(raw_cached_code, int) and 0 < raw_cached_code <= MAX_ANDROID_VERSION_CODE else None
        synced_at = cached.get("synced_at") or "unknown time"
        print(
            f"  [WARN] Could not reach GitHub releases ({reason}). "
            f"Using last successfully synced version v{cached_ver} (synced at {synced_at})."
        )
        return cached_ver, cached_code, f"cache (synced {synced_at}; offline/error: {reason})"

    raise RuntimeError(
        f"Could not determine latest Miku release version ({reason}) and no cached "
        f"synced version exists at {cache_path}. Connect to the internet or set MIKU_VERSION_NAME."
    )


def resolve_target_version(cache_path: Path = CACHE_FILE) -> tuple[str, str, str]:
    """
    Resolve local APK (versionCode, versionName, source).
    Release builds pass MIKU_VERSION_NAME explicitly because the new tag is not published yet.
    """
    explicit_name = os.environ.get("MIKU_VERSION_NAME", "").strip()
    explicit_code = os.environ.get("MIKU_VERSION_CODE", "").strip()
    build_number = os.environ.get("MIKU_BUILD_NUMBER", "").strip()
    build_offset = int(build_number) if (build_number.isdigit() and int(build_number) > 0) else 0

    if explicit_name:
        cleaned = _strip_leading_v(explicit_name)
        if not _parse_ver_tuple(cleaned):
            raise RuntimeError(f"Invalid MIKU_VERSION_NAME: {explicit_name!r}")
        version_name = cleaned
        remote_code: Optional[int] = None
        source = "MIKU_VERSION_NAME env (release build override)"
    else:
        version_name, remote_code, source = _fetch_latest_release_info(cache_path=cache_path)

    if explicit_code.isdigit() and int(explicit_code) > 0:
        return explicit_code, version_name, f"{source}; code=MIKU_VERSION_CODE env"

    candidate = _compute_time_version_code(build_offset)
    if remote_code is not None and remote_code <= MAX_ANDROID_VERSION_CODE:
        candidate = max(candidate, remote_code)

    return str(min(candidate, MAX_ANDROID_VERSION_CODE)), version_name, source


def _update_apktool_yml(
    yml_path: Path,
    version_code: str,
    version_name: str,
    verbose: bool = False,
) -> bool:
    """Update versionCode and versionName under apktool.yml versionInfo without altering server logic."""
    content = yml_path.read_text(encoding="utf-8", errors="ignore")
    updated = content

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
    version_code: str,
    version_name: str,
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
    """Set only the local APK / Android PackageManager version."""
    root = Path(decompiled_dir)
    version_code, version_name, source = resolve_target_version()
    changed = False

    yml_path = root / "apktool.yml"
    if yml_path.is_file():
        changed |= _update_apktool_yml(yml_path, version_code=version_code, version_name=version_name, verbose=verbose)

    manifest_path = root / "AndroidManifest.xml"
    if manifest_path.is_file():
        changed |= _update_manifest_xml(manifest_path, version_code=version_code, version_name=version_name, verbose=verbose)

    print(f"  -> Local APK version: v{version_name} (versionCode {version_code}) [source: {source}]")
    return changed
