#!/usr/bin/env python3
"""Compile patches/com.truecaller/src/com/miku/tc/*.java -> base/smali_classes9/com/miku/tc/
and update modern_ui / calls_swipe_tabs entries in patch_groups.json.

Preserves PredictiveBackHelper*.smali untouched.
"""

import glob
import json
import os
import shutil
import subprocess
import tempfile
import zipfile

ROOT = os.path.dirname(os.path.abspath(__file__))
SRC_DIR = os.path.join(ROOT, "src", "com", "miku", "tc")
SMALI_OUT = os.path.join(ROOT, "base", "smali_classes9", "com", "miku", "tc")
PATCH_GROUPS = os.path.join(ROOT, "patch_groups.json")

ANDROID_JAR = "/Users/naitik/Library/Android/sdk/platforms/android-35/android.jar"
JAVAC = "/opt/homebrew/opt/openjdk@21/bin/javac"
D8 = "/opt/homebrew/bin/d8"
APKTOOL = "/opt/homebrew/bin/apktool"


def run(cmd):
    print("+", " ".join(cmd))
    subprocess.run(cmd, check=True)


def main():
    java_files = sorted(glob.glob(os.path.join(SRC_DIR, "*.java")))
    if not java_files:
        raise SystemExit("No Java source files found in " + SRC_DIR)

    with tempfile.TemporaryDirectory(prefix="tc_ui_build_") as tmp:
        classes_dir = os.path.join(tmp, "classes")
        dex_dir = os.path.join(tmp, "dex")
        apk_path = os.path.join(tmp, "ui.apk")
        dec_dir = os.path.join(tmp, "dec")
        os.makedirs(classes_dir)
        os.makedirs(dex_dir)

        # 1. Compile Java -> .class (Java 11 bytecode for widest d8/ART compatibility)
        run([
            JAVAC,
            "-source", "11", "-target", "11",
            "-Xlint:none",
            "-cp", ANDROID_JAR,
            "-d", classes_dir,
            *java_files,
        ])

        # 2. Dex with d8 (--min-api 26 for PathInterpolator / APIs, guarded >=31 for RenderEffect)
        class_files = sorted(glob.glob(os.path.join(classes_dir, "com", "miku", "tc", "*.class")))
        run([
            D8,
            "--min-api", "26",
            "--lib", ANDROID_JAR,
            "--output", dex_dir,
            *class_files,
        ])

        # 3. Wrap classes.dex in a minimal zip and disassemble with apktool
        with zipfile.ZipFile(apk_path, "w") as z:
            z.write(os.path.join(dex_dir, "classes.dex"), "classes.dex")
        run([APKTOOL, "d", "-f", "-r", "-o", dec_dir, apk_path])

        new_smali_dir = os.path.join(dec_dir, "smali", "com", "miku", "tc")
        new_smali_files = sorted(glob.glob(os.path.join(new_smali_dir, "*.smali")))
        if not new_smali_files:
            raise SystemExit("apktool produced no smali files!")

        # 4. Remove old non-PredictiveBack smali files and copy new ones
        os.makedirs(SMALI_OUT, exist_ok=True)
        for existing in glob.glob(os.path.join(SMALI_OUT, "*.smali")):
            if not os.path.basename(existing).startswith("PredictiveBackHelper"):
                os.remove(existing)

        copied_modern = {}
        copied_swipe = {}
        for src in new_smali_files:
            name = os.path.basename(src)
            shutil.copy2(src, os.path.join(SMALI_OUT, name))
            rel = f"smali_classes9/com/miku/tc/{name}"
            if name.startswith("CallsSwipeHelper"):
                copied_swipe[rel] = f"Clean swipe facade ({name})"
            else:
                copied_modern[rel] = f"Clean Native Glass UI ({name})"

    # 5. Update patch_groups.json cleanly
    with open(PATCH_GROUPS, "r", encoding="utf-8") as f:
        groups = json.load(f)

    for g in groups:
        if g.get("id") == "modern_ui":
            g["files"] = copied_modern
        elif g.get("id") == "calls_swipe_tabs":
            g["files"] = copied_swipe

    with open(PATCH_GROUPS, "w", encoding="utf-8") as f:
        json.dump(groups, f, indent=2)
        f.write("\n")

    print(f"Done: {len(copied_modern)} modern_ui + {len(copied_swipe)} calls_swipe_tabs smali files written.")


if __name__ == "__main__":
    main()
