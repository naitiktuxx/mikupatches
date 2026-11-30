"""Disable Tracking & Telemetry: Truecaller Analytics, Firebase Analytics/Crashlytics, and AppsFlyer."""

import os
import sys

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import read_text, replace_method, write_text

VOID_NOOP = ["    .locals 0", "", "    return-void"]
BOOL_FALSE = ["    .locals 1", "", "    const/4 v0, 0x0", "", "    return v0"]


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Neutralizes Truecaller internal event tracking, Firebase Analytics/Crashlytics, and AppsFlyer."""
    patched = 0

    targets = [
        # Truecaller internal Analytics dispatcher (dd0/a.smali)
        (
            os.path.join("smali_classes5", "dd0", "a.smali"),
            [
                ("b(Ldd0/z;)V", VOID_NOOP),
                ("c(Ldd0/t;)V", VOID_NOOP),
                ("d(Ldj3/m;)V", VOID_NOOP),
            ],
        ),
        # Truecaller Analytics queue/uploader storage (dd0/l0.smali)
        (
            os.path.join("smali_classes5", "dd0", "l0.smali"),
            [
                (
                    "e(Ldj3/m;Lgg3/qux;)Ljava/lang/Object;",
                    ["    .locals 1", "", "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;", "", "    return-object v0"],
                ),
            ],
        ),
        # Firebase Analytics wrapper (wd0/d.smali)
        (
            os.path.join("smali_classes5", "wd0", "d.smali"),
            [
                ("a(Landroid/os/Bundle;Ljava/lang/String;)V", VOID_NOOP),
                ("b(Ljava/lang/String;)V", VOID_NOOP),
                ("c(Ljava/util/Map;)V", VOID_NOOP),
            ],
        ),
        # FirebaseAnalytics direct screen tracking
        (
            os.path.join("smali_classes3", "com", "google", "firebase", "analytics", "FirebaseAnalytics.smali"),
            [
                ("setCurrentScreen(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V", VOID_NOOP),
            ],
        ),
        # Firebase Crashlytics (com/google/firebase/crashlytics/c.smali)
        (
            os.path.join("smali_classes3", "com", "google", "firebase", "crashlytics", "c.smali"),
            [
                ("d()Z", BOOL_FALSE),
                ("g()Z", BOOL_FALSE),
                ("i(Ljava/lang/String;)V", VOID_NOOP),
                ("j(Ljava/lang/Throwable;)V", VOID_NOOP),
                ("k(Ljava/lang/Throwable;Lcom/google/firebase/crashlytics/b;)V", VOID_NOOP),
                ("l()V", VOID_NOOP),
                ("s(Ljava/lang/String;Ljava/lang/String;)V", VOID_NOOP),
                ("v(Ljava/lang/String;)V", VOID_NOOP),
            ],
        ),
        # AppsFlyer tracker & initializer (gg0/bar.smali, gg0/baz.smali)
        (
            os.path.join("smali_classes5", "gg0", "bar.smali"),
            [
                ("a(Ljava/lang/String;Ljava/util/Map;)V", VOID_NOOP),
            ],
        ),
        (
            os.path.join("smali_classes5", "gg0", "baz.smali"),
            [
                ("a(Landroid/content/Context;)Lcom/appsflyer/AppsFlyerLib;", ["    .locals 1", "", "    const/4 v0, 0x0", "", "    return-object v0"]),
            ],
        ),
    ]

    for rel, methods in targets:
        abs_path = os.path.join(decompiled_dir, rel)
        if not os.path.exists(abs_path):
            if verbose:
                print(f"    [!] Target not found: {rel}")
            continue
        content = read_text(abs_path)
        for sig, body in methods:
            updated = replace_method(content, sig, body)
            if updated is not None:
                content = updated
                patched += 1
            elif verbose:
                print(f"    [!] Method not matched in {rel}: {sig}")
        write_text(abs_path, content)

    print(f"  -> Disabled Tracking & Telemetry ({patched} analytics/crashlytics/attribution hooks neutralized)")
