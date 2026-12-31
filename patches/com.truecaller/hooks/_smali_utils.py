"""Minimal Smali text transformation helpers for Truecaller UI hooks."""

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
    body = "\n".join(new_body_lines) + "\n"
    return content[:match.start()] + match.group(1) + body + match.group(2) + content[match.end():]


def patch_file(decompiled_dir: str, rel_path: str, fn, verbose: bool = False) -> bool:
    """Applies fn(content) -> updated_content or None if unchanged."""
    abs_path = os.path.join(decompiled_dir, rel_path)
    if not os.path.exists(abs_path):
        if verbose:
            print(f"    [!] Target not found: {rel_path}")
        return False
    original = read_text(abs_path)
    updated = fn(original)
    if not updated or updated == original:
        if verbose:
            print(f"    [!] Pattern not matched: {rel_path}")
        return False
    write_text(abs_path, updated)
    return True
