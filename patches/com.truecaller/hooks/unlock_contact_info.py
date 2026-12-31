"""Show contact Address/More Info, Email, Job, and Website instead of Premium locks.

In Truecaller v26.31.5, PremiumContactFieldsHelperImpl (oz2/bar.smali) checks
whether non-blank fields already loaded in the Contact entity should be masked
behind "More info available / Email available / Job available — Upgrade to
Premium to view". Returning Boolean.FALSE reveals whatever data the server has
already returned to the client without spoofing Premium subscription state.
"""

import os
import sys

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import read_text, replace_method, write_text

RETURN_FALSE_BOXED = [
    "    .locals 1",
    "",
    "    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;",
    "",
    "    return-object v0",
]

LOCK_METHODS = [
    # Contact Details v1 (nb1/g.smali)
    "R0(Lcom/truecaller/data/entity/Contact;Lgg3/qux;)Ljava/lang/Object;",
    "U0(Lcom/truecaller/data/entity/Contact;Ljava/lang/String;Lgg3/qux;)Ljava/lang/Object;",
    "W0(Lcom/truecaller/data/entity/Contact;Lgg3/qux;)Ljava/lang/Object;",
    # Contact Details v2 Compose (fe1/b0.smali)
    "S0(Lvg2/s;Ljava/lang/String;Lgg3/qux;)Ljava/lang/Object;",
    "V0(Lvg2/s;Ljava/lang/String;Lgg3/qux;)Ljava/lang/Object;",
    "X0(Lvg2/s;Ljava/lang/String;Lgg3/qux;)Ljava/lang/Object;",
    "Y0(Lvg2/s;Ljava/lang/String;Lgg3/qux;)Ljava/lang/Object;",
    # Core helpers used directly by nb1/g.smali & S0/V0/X0/Y0
    "T0(Lgg3/qux;Ljava/lang/String;Z)Ljava/lang/Object;",
    "f1(Lcom/truecaller/data/entity/Contact;Lcom/truecaller/premium/util/PremiumContactFieldsHelperImpl$ContactDataType;Ljava/lang/String;Lgg3/qux;)Ljava/lang/Object;",
]


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Disables client-side Premium lock masks on contact details fields."""
    rel = os.path.join("smali_classes7", "oz2", "bar.smali")
    path = os.path.join(decompiled_dir, rel)
    if not os.path.exists(path):
        print(f"  [!] Target not found: {rel}")
        return

    content = read_text(path)
    patched = 0
    for sig in LOCK_METHODS:
        updated = replace_method(content, sig, RETURN_FALSE_BOXED)
        if updated is not None:
            content = updated
            patched += 1
        elif verbose:
            print(f"    [!] Method not matched in {rel}: {sig}")

    write_text(path, content)
    print(f"  -> Unlocked contact info masks ({patched}/{len(LOCK_METHODS)} checks cleared)")
