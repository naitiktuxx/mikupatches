#!/usr/bin/env python3
"""Predictive Back patch for Truecaller v26.31.5 (Android 13-17 / API 33-37).

1. Flips android:enableOnBackInvokedCallback from false -> true on <application>
   directly inside binary AXML AndroidManifest.xml (keeps no_res: true safe and
   resources.arsc untouched; leaves Freshchat SDK activities opted out as false).
2. Registers lifecycle-aware OnBackPressedCallback bridges via
   com.miku.tc.PredictiveBackHelper (guarded on SDK_INT >= 33 so Android 8-12
   retains stock behavior with zero recursion risk):
   - TruecallerInit: disabled on default Calls tab so Android runs the native
     predictive back-to-home animation; enabled on non-default tabs / Calls
     floating toolbar sub-tabs / active PREMIUM child back stack with a smooth
     GPU swipe-preview animation (edge-aware slide + scale + alpha fade + spring
     back on cancel).
   - ConversationActivity: native cross-activity predictive back when FAB menu
     is closed; collapses expanded FloatingActionButton menu when open.
   - GlobalSearchResultActivity: native cross-activity predictive back by
     default; collapses expanded filter sub-view (h0.X) when open.
   - AddFavouriteContactActivity: native cross-activity predictive back by
     default; exits search mode (w41/a.e(Z)) when open.
   - WizardActivity: native predictive back normally; preserves finishAffinity()
     lock during CHANGE_NUMBER onboarding until required steps complete.
   - EditProfileLegacyActivity: preserves unsaved-changes dialog & sub-fragment
     popping under enableOnBackInvokedCallback="true".
   - MiuiCopyOtpOverlayActivity: preserves intentional back block.
   - ConfirmProfileActivity, FullScreenConfirmActivity,
     BottomSheetConfirmProfileActivity, BottomSheetOAuthActivity: preserves SDK
     cancel result callbacks (with GPU swipe-down preview on bottom sheets).
"""

from __future__ import annotations

import os
import re
import struct
import sys
from typing import Optional

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import patch_file

ENABLE_ON_BACK_RES_ID = 0x0101066C
TYPE_INT_BOOLEAN = 0x12
TRUE_BOOL_DATA = 0xFFFFFFFF


def _read_axml_strings(data: bytes) -> tuple[list[str], list[int]]:
    idx = 8
    strings: list[str] = []
    res_ids: list[int] = []
    length = len(data)

    while idx + 8 <= length:
        chunk_type, header_size, chunk_size = struct.unpack_from("<HHI", data, idx)
        if chunk_size <= 0 or idx + chunk_size > length:
            break

        if chunk_type == 0x0001:  # RES_STRING_POOL_TYPE
            string_count, _style_count, flags, strings_start, _styles_start = struct.unpack_from(
                "<IIIII", data, idx + 8
            )
            is_utf8 = bool(flags & (1 << 8))
            offsets = struct.unpack_from(f"<{string_count}I", data, idx + 28)
            pool = data[idx + strings_start : idx + chunk_size]
            for off in offsets:
                if is_utf8:
                    u16len = pool[off]
                    off += 1
                    if u16len & 0x80:
                        off += 1
                    blen = pool[off]
                    off += 1
                    if blen & 0x80:
                        blen = ((blen & 0x7F) << 8) | pool[off]
                        off += 1
                    strings.append(pool[off : off + blen].decode("utf-8", errors="replace"))
                else:
                    u16len = struct.unpack_from("<H", pool, off)[0]
                    off += 2
                    if u16len & 0x8000:
                        u16len = ((u16len & 0x7FFF) << 16) | struct.unpack_from("<H", pool, off)[0]
                        off += 2
                    strings.append(pool[off : off + u16len * 2].decode("utf-16le", errors="replace"))
        elif chunk_type == 0x0180:  # RES_XML_RESOURCE_MAP_TYPE
            count = (chunk_size - header_size) // 4
            res_ids = list(struct.unpack_from(f"<{count}I", data, idx + header_size))

        idx += chunk_size

    return strings, res_ids


def _patch_binary_axml_manifest(decompiled_dir: str, verbose: bool) -> bool:
    manifest_path = os.path.join(decompiled_dir, "AndroidManifest.xml")
    if not os.path.isfile(manifest_path):
        return False

    with open(manifest_path, "rb") as f:
        raw = f.read()

    if len(raw) < 8 or raw[:2] != b"\x03\x00":
        # Fallback if a build runs without --no-res (plain XML manifest)
        text = raw.decode("utf-8", errors="ignore")
        updated = re.sub(
            r'(<application\b[^>]*?android:enableOnBackInvokedCallback=)"false"',
            r'\1"true"',
            text,
            count=1,
            flags=re.DOTALL,
        )
        if updated == text and "android:enableOnBackInvokedCallback=" not in text:
            updated = re.sub(
                r"(<application\b)([^>]*>)",
                r'\1 android:enableOnBackInvokedCallback="true"\2',
                text,
                count=1,
            )
        if updated != text:
            with open(manifest_path, "w", encoding="utf-8") as f:
                f.write(updated)
            if verbose:
                print("    [OK] Enabled enableOnBackInvokedCallback on <application> (XML)")
            return True
        return False

    buf = bytearray(raw)
    strings, res_ids = _read_axml_strings(raw)
    idx = 8
    length = len(buf)

    while idx + 8 <= length:
        chunk_type, _header_size, chunk_size = struct.unpack_from("<HHI", buf, idx)
        if chunk_size <= 0 or idx + chunk_size > length:
            break

        if chunk_type == 0x0102:  # RES_XML_START_ELEMENT_TYPE
            _ns, name_idx = struct.unpack_from("<II", buf, idx + 16)
            elem_name = strings[name_idx] if 0 <= name_idx < len(strings) else ""
            if elem_name == "application":
                attr_start, attr_size, attr_count = struct.unpack_from("<HHH", buf, idx + 24)
                attr_off = idx + 16 + attr_start
                for _ in range(attr_count):
                    _ans, aname_idx, _araw, _asize, _az, atype, adata = struct.unpack_from(
                        "<IIIHBBI", buf, attr_off
                    )
                    aname = strings[aname_idx] if 0 <= aname_idx < len(strings) else ""
                    rid = res_ids[aname_idx] if 0 <= aname_idx < len(res_ids) else 0
                    if aname == "enableOnBackInvokedCallback" or rid == ENABLE_ON_BACK_RES_ID:
                        if atype != TYPE_INT_BOOLEAN:
                            return False
                        if adata == TRUE_BOOL_DATA:
                            return False  # Already enabled
                        struct.pack_into("<I", buf, attr_off + 16, TRUE_BOOL_DATA)
                        with open(manifest_path, "wb") as f:
                            f.write(buf)
                        if verbose:
                            print("    [OK] Flipped <application> enableOnBackInvokedCallback=true (AXML)")
                        return True
                    attr_off += attr_size
                return False

        idx += chunk_size

    return False


def _bump_method_locals(content: str, sig_pattern: str, min_locals: int) -> str:
    pat = re.compile(rf"(\.method[^\n]*\s{sig_pattern}\s*\n\s*\.locals\s+)(\d+)")
    m = pat.search(content)
    if m and int(m.group(2)) < min_locals:
        return content[: m.start(2)] + str(min_locals) + content[m.end(2) :]
    return content


def _inject_after_super_on_create(
    content: str,
    marker: str,
    snippet: str,
    min_locals: int = 3,
    self_reg: str = "p0",
) -> Optional[str]:
    if marker in content:
        return None
    updated = _bump_method_locals(content, r"onCreate\(Landroid/os/Bundle;\)V", min_locals)
    pat = re.compile(
        rf"(invoke-super(?:/range)? \{{{re.escape(self_reg)}[^}}]*\}}, [^\n]+->onCreate\(Landroid/os/Bundle;\)V)"
    )
    updated, n = pat.subn(rf"\1\n\n{snippet}", updated, count=1)
    return updated if n > 0 else None


def _patch_truecaller_init(content: str) -> Optional[str]:
    if "Lcom/miku/tc/PredictiveBackHelper;->installMainBack(" in content:
        return None

    updated = content
    updated, n_create = re.subn(
        r"(invoke-virtual \{v0, v13\}, Landroidx/appcompat/app/AppCompatActivity;->setContentView\(Landroid/view/View;\)V)",
        r"\1\n\n    invoke-static {v0}, Lcom/miku/tc/PredictiveBackHelper;->installMainBack(Lcom/truecaller/ui/TruecallerInit;)V",
        updated,
        count=1,
    )
    if not n_create:
        return None

    updated, n_resume = re.subn(
        r"(invoke-super \{p0\}, Lcom/truecaller/ui/FragmentActivityBase;->onResume\(\)V)",
        r"\1\n\n    invoke-static {p0}, Lcom/miku/tc/PredictiveBackHelper;->syncMainBack(Lcom/truecaller/ui/TruecallerInit;)V",
        updated,
        count=1,
    )
    if not n_resume:
        return None

    # Sync after every tab change in Y0(...)
    y0_pat = re.compile(
        r"(\.method public final Y0\(Lcom/truecaller/bottombar/BottomBarButtonType;Lcom/truecaller/floatingtoolbar/api/CallHistoryTab\$Type;\)V.*?\.end method)",
        re.DOTALL,
    )
    m_y0 = y0_pat.search(updated)
    if not m_y0:
        return None
    y0_body = m_y0.group(1)
    y0_new, n_y0 = re.subn(
        r"([ \t]*return-void)",
        r"    invoke-static {v1}, Lcom/miku/tc/PredictiveBackHelper;->syncMainBack(Lcom/truecaller/ui/TruecallerInit;)V\n\n\1",
        y0_body,
    )
    if not n_y0:
        return None
    updated = updated[: m_y0.start(1)] + y0_new + updated[m_y0.end(1) :]
    return updated


def _patch_floating_toolbar(content: str) -> Optional[str]:
    if "Lcom/miku/tc/PredictiveBackHelper;->syncActiveMainBack()V" in content:
        return None
    pat = re.compile(
        r"(\.method public final o\(I\)V.*?invoke-virtual \{v0, v2, v1\}, Ljh3/b2;->p\(Ljava/lang/Object;Ljava/lang/Object;\)Z)",
        re.DOTALL,
    )
    updated, n = pat.subn(
        r"\1\n\n    invoke-static {}, Lcom/miku/tc/PredictiveBackHelper;->syncActiveMainBack()V",
        content,
        count=1,
    )
    return updated if n > 0 else None


def _patch_conversation_activity(content: str) -> Optional[str]:
    return _inject_after_super_on_create(
        content,
        "Lcom/miku/tc/PredictiveBackHelper;->installConversationFabBack(",
        "    invoke-static {p0}, Lcom/miku/tc/PredictiveBackHelper;->installConversationFabBack(Landroidx/activity/ComponentActivity;)V",
        min_locals=0,
    )


def _patch_fab(content: str) -> Optional[str]:
    if "Lcom/miku/tc/PredictiveBackHelper;->syncFabBack(" in content:
        return None
    updated = content
    total = 0
    for sig in ("c()V", "d()V"):
        m = re.search(rf"(\.method public final {re.escape(sig)}.*?\.end method)", updated, re.DOTALL)
        if not m:
            continue
        body = m.group(1)
        new_body, n = re.subn(
            r"(iput-boolean (v\d+), p0, Lcom/truecaller/common/ui/fab/FloatingActionButton;->j:Z)",
            r"\1\n\n    invoke-static {p0, \2}, Lcom/miku/tc/PredictiveBackHelper;->syncFabBack(Landroid/view/View;Z)V",
            body,
        )
        if n > 0:
            updated = updated[: m.start(1)] + new_body + updated[m.end(1) :]
            total += n
    return updated if total > 0 else None


def _patch_global_search_activity(content: str) -> Optional[str]:
    snippet = (
        "    const/4 v1, 0x0\n\n"
        "    const/4 v2, 0x0\n\n"
        "    const/4 v3, 0x0\n\n"
        "    invoke-static {v0, v1, v2, v3}, Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(Landroidx/activity/ComponentActivity;ZZI)V"
    )
    return _inject_after_super_on_create(
        content,
        "Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(",
        snippet,
        min_locals=4,
        self_reg="p0",
    )


def _patch_global_search_presenter(content: str) -> Optional[str]:
    if "Lcom/miku/tc/PredictiveBackHelper;->syncActivityBack(" in content:
        return None
    updated = content
    total = 0
    for sig in ("u2(I)V", "h2()V"):
        m = re.search(rf"(\.method public final {re.escape(sig)}.*?\.end method)", updated, re.DOTALL)
        if not m:
            continue
        body = m.group(1)
        new_body, n = re.subn(
            r"(iput-boolean (v\d+), p0, Lcom/truecaller/search/global/h0;->X:Z)",
            r"\1\n\n    iget-object v2, p0, Lcom/truecaller/search/global/h0;->V:Lcom/truecaller/search/global/GlobalSearchResultActivity;\n\n    invoke-static {v2, \2}, Lcom/miku/tc/PredictiveBackHelper;->syncActivityBack(Landroid/app/Activity;Z)V",
            body,
            count=1,
        )
        if n > 0:
            updated = updated[: m.start(1)] + new_body + updated[m.end(1) :]
            total += n
    return updated if total > 0 else None


def _patch_add_favourite_search(content: str) -> Optional[str]:
    if "Lcom/miku/tc/PredictiveBackHelper;->syncViewActivityBack(" in content:
        return None
    pat = re.compile(
        r"(const-string v1, \"searchContainer\"\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-static \{v0, v1\}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue\(Ljava/lang/Object;Ljava/lang/String;\)V)"
    )
    updated, n = pat.subn(
        r"\1\n\n    invoke-static {v0, p1}, Lcom/miku/tc/PredictiveBackHelper;->syncViewActivityBack(Landroid/view/View;Z)V",
        content,
        count=1,
    )
    return updated if n > 0 else None


def _make_activity_installer(always_enabled: bool, is_noop: bool, preview_style: int):
    ae = "0x1" if always_enabled else "0x0"
    noop = "0x1" if is_noop else "0x0"
    style = hex(preview_style)
    snippet = (
        f"    const/4 v0, {ae}\n\n"
        f"    const/4 v1, {noop}\n\n"
        f"    const/4 v2, {style}\n\n"
        "    invoke-static {p0, v0, v1, v2}, Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(Landroidx/activity/ComponentActivity;ZZI)V"
    )

    def _fn(content: str) -> Optional[str]:
        return _inject_after_super_on_create(
            content,
            "Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(",
            snippet,
            min_locals=3,
        )

    return _fn


def _patch_wizard_activity(content: str) -> Optional[str]:
    snippet = (
        "    const/4 v0, 0x0\n\n"
        "    const/4 v1, 0x0\n\n"
        "    const/4 v2, 0x2\n\n"
        "    invoke-static {p0, v0, v1, v2}, Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(Landroidx/activity/ComponentActivity;ZZI)V\n\n"
        "    invoke-static {p0}, Lcom/miku/tc/PredictiveBackHelper;->syncWizardBack(Lcom/truecaller/wizard/WizardActivity;)V"
    )
    return _inject_after_super_on_create(
        content,
        "Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(",
        snippet,
        min_locals=3,
    )


def apply_hook(decompiled_dir: str, app_profile, verbose: bool = False) -> None:
    count = 0
    if _patch_binary_axml_manifest(decompiled_dir, verbose=verbose):
        count += 1

    targets = [
        ("smali_classes7/com/truecaller/ui/TruecallerInit.smali", _patch_truecaller_init),
        ("smali_classes6/rf1/baz.smali", _patch_floating_toolbar),
        ("smali_classes6/com/truecaller/messaging/conversation/ConversationActivity.smali", _patch_conversation_activity),
        ("smali_classes5/com/truecaller/common/ui/fab/FloatingActionButton.smali", _patch_fab),
        ("smali_classes7/com/truecaller/search/global/GlobalSearchResultActivity.smali", _patch_global_search_activity),
        ("smali_classes7/com/truecaller/search/global/h0.smali", _patch_global_search_presenter),
        ("smali_classes6/com/truecaller/favourite_contacts/add_favourite_contact/AddFavouriteContactActivity.smali", _make_activity_installer(False, False, 0)),
        ("smali_classes5/w41/a.smali", _patch_add_favourite_search),
        ("smali_classes6/com/truecaller/editprofile/impl/ui/legacy/EditProfileLegacyActivity.smali", _make_activity_installer(True, False, 2)),
        ("smali_classes7/com/truecaller/wizard/WizardActivity.smali", _patch_wizard_activity),
        ("smali_classes6/com/truecaller/messaging/insights/MiuiCopyOtpOverlayActivity.smali", _make_activity_installer(True, True, 2)),
        ("smali_classes7/com/truecaller/sdk/ConfirmProfileActivity.smali", _make_activity_installer(True, False, 0)),
        ("smali_classes7/com/truecaller/sdk/FullScreenConfirmActivity.smali", _make_activity_installer(True, False, 0)),
        ("smali_classes7/com/truecaller/sdk/BottomSheetConfirmProfileActivity.smali", _make_activity_installer(True, False, 1)),
        ("smali_classes7/com/truecaller/sdk/oAuth/view/consentScreen/BottomSheetOAuthActivity.smali", _make_activity_installer(True, False, 1)),
    ]

    for rel_path, fn in targets:
        if patch_file(decompiled_dir, rel_path, fn, verbose=verbose):
            count += 1
            if verbose:
                print(f"    [OK] Predictive back ({rel_path})")

    if verbose:
        print(f"    [INFO] Predictive back updated {count} file(s).")
