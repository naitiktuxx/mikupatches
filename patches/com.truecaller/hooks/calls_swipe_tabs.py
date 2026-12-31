#!/usr/bin/env python3
"""Swipe between Calls 'All' and 'Missed' screens for Truecaller v26.31.5.

Installs CallsSwipeHelper$SwipeWindowCallback on TruecallerInit's Window
(without modifying any ModernUiHelper*.smali files):
- Swipe left on Calls -> All switches to Missed; swipe right on Missed switches
  back to All.
- Tracks finger drag 1:1 on the call log list and the header segmented pill
  (filterThumb + All/Missed text color crossfade), with velocity-aware fling
  commit, rubber-band resistance at the outer edges, and smooth slide/fade
  transition into the newly filtered list.
- Excludes left/right system gesture insets (min 28dp) so Predictive Back edge
  gestures are never hijacked, and steps aside immediately for vertical scrolls
  and multi-touch.
"""

from __future__ import annotations

import os
import re
import sys
from typing import Optional

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import patch_file


def _patch_truecaller_init(content: str) -> Optional[str]:
    if "Lcom/miku/tc/CallsSwipeHelper;->install(" in content:
        return None

    updated = content
    if "Lcom/miku/tc/ModernUiHelper;->setup(Landroid/app/Activity;)V" in updated:
        updated, n_create = re.subn(
            r"(invoke-static \{v0\}, Lcom/miku/tc/ModernUiHelper;->setup\(Landroid/app/Activity;\)V)",
            r"\1\n\n    invoke-static {v0}, Lcom/miku/tc/CallsSwipeHelper;->install(Landroid/app/Activity;)V",
            updated,
            count=1,
        )
    else:
        updated, n_create = re.subn(
            r"(invoke-virtual \{v0, v13\}, Landroidx/appcompat/app/AppCompatActivity;->setContentView\(Landroid/view/View;\)V)",
            r"\1\n\n    invoke-static {v0}, Lcom/miku/tc/CallsSwipeHelper;->install(Landroid/app/Activity;)V",
            updated,
            count=1,
        )
    if not n_create:
        return None

    updated, n_resume = re.subn(
        r"(invoke-super \{p0\}, Lcom/truecaller/ui/FragmentActivityBase;->onResume\(\)V)",
        r"\1\n\n    invoke-static {p0}, Lcom/miku/tc/CallsSwipeHelper;->install(Landroid/app/Activity;)V",
        updated,
        count=1,
    )
    if not n_resume:
        return None

    return updated


def apply_hook(decompiled_dir: str, app_profile, verbose: bool = False) -> None:
    rel_path = "smali_classes7/com/truecaller/ui/TruecallerInit.smali"
    if patch_file(decompiled_dir, rel_path, _patch_truecaller_init, verbose=verbose):
        if verbose:
            print(f"    [OK] Calls All/Missed swipe ({rel_path})")
