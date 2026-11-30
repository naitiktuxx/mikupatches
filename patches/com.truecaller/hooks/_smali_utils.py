"""Shared Smali bytecode transformation helpers for Truecaller hooks."""

import os
import re
from typing import List, Optional


def read_text(path: str) -> str:
    with open(path, "r", encoding="utf-8", errors="ignore") as f:
        return f.read()


def write_text(path: str, content: str) -> None:
    with open(path, "w", encoding="utf-8") as f:
        f.write(content)


def replace_method(content: str, signature_prefix: str, new_body_lines: List[str]) -> Optional[str]:
    """Replaces the full body of a Smali method matching exact signature_prefix."""
    pattern = re.compile(
        r"(^[ \t]*\.method[^\n]*\s" + re.escape(signature_prefix) + r"(?:[ \t]*\n))"
        r".*?"
        r"(^[ \t]*\.end method)",
        re.MULTILINE | re.DOTALL,
    )
    match = pattern.search(content)
    if not match:
        return None
    header = match.group(1)
    footer = match.group(2)
    body = "\n".join(new_body_lines) + "\n"
    return content[:match.start()] + header + body + footer + content[match.end():]


def inject_after_locals(content: str, signature_prefix: str, marker: str, inject_lines: List[str]) -> Optional[str]:
    """Injects Smali lines immediately after .locals/.registers inside a method (idempotent via marker)."""
    method_rx = re.compile(
        r"(^[ \t]*\.method[^\n]*\s" + re.escape(signature_prefix) + r"(?:[ \t]*\n))"
        r"(.*?)"
        r"(^[ \t]*\.end method)",
        re.MULTILINE | re.DOTALL,
    )
    match = method_rx.search(content)
    if not match:
        return None
    body = match.group(2)
    if marker in body:
        return content
    locals_rx = re.compile(r"(^[ \t]*\.(?:locals|registers)\s+\d+[^\n]*\n)", re.MULTILINE)
    loc_match = locals_rx.search(body)
    if not loc_match:
        return None
    injected = "\n".join(inject_lines) + "\n"
    new_body = body[:loc_match.end()] + injected + body[loc_match.end():]
    return content[:match.start(2)] + new_body + content[match.end(2):]


def get_super_class(content: str) -> Optional[str]:
    m = re.search(r"^\.super\s+(L[^;\s]+;)", content, re.MULTILINE)
    return m.group(1) if m else None


def patch_activity_auto_finish(smali_path: str, verbose: bool = False) -> bool:
    """Replaces Activity.onCreate(Bundle) with super.onCreate(p1); finish(); return-void."""
    if not os.path.exists(smali_path):
        return False
    content = read_text(smali_path)
    super_cls = get_super_class(content)
    if not super_cls:
        return False
    new_body = [
        "    .locals 0",
        "",
        f"    invoke-super {{p0, p1}}, {super_cls}->onCreate(Landroid/os/Bundle;)V",
        "",
        "    invoke-virtual {p0}, Landroid/app/Activity;->finish()V",
        "",
        "    return-void",
    ]
    updated = replace_method(content, "onCreate(Landroid/os/Bundle;)V", new_body)
    if updated is None:
        return False
    write_text(smali_path, updated)
    if verbose:
        print(f"    Auto-finished Activity onCreate: {os.path.basename(smali_path)}")
    return True


def build_feature_gate_guard(features: List[str], prefix: str) -> List[str]:
    """Builds a Dalvik guard returning true when p1 matches any PremiumFeature enum in features."""
    hit_label = f":{prefix}_hit"
    orig_label = f":{prefix}_orig"
    lines: List[str] = [f"    # {prefix}"]
    for feat in features:
        lines.extend([
            f"    sget-object v0, Lcom/truecaller/premium/data/feature/PremiumFeature;->{feat}:Lcom/truecaller/premium/data/feature/PremiumFeature;",
            f"    if-eq p1, v0, {hit_label}",
        ])
    lines.extend([
        f"    goto {orig_label}",
        f"    {hit_label}",
        "    const/4 v0, 0x1",
        "    return v0",
        f"    {orig_label}",
    ])
    return lines
