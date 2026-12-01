#!/usr/bin/env python3
"""
Generates Miku-branded thumbnail placeholders and replacement logos for MovieBox (com.community.newroom):
1. res/mipmap-xhdpi/ic_img_placeholder.png (120x171) - Homepage cards & banner thumbnail placeholder
2. res/mipmap-xxhdpi/home_ic_default_res.webp (90x120) - Subject/resource card default thumbnail
3. res/mipmap-xxhdpi/ic_default_cover.webp (300x300) - Widget cover thumbnail placeholder
4. res/mipmap-xxhdpi/ic_default_push.webp (300x300) - Push notification thumbnail placeholder
5. res/mipmap-xxhdpi/logo_moviebox_ad.webp (144x144) - Splash ad Miku logo (day)
6. res/mipmap-night-xxhdpi/logo_moviebox_ad.webp (144x144) - Splash ad Miku logo (night)
7. res/mipmap-xxhdpi/ic_forground_logo.png (60x60) - Widget foreground Miku logo
8. res/mipmap-xxhdpi/ic_default_video.webp (768x768) - Video cover placeholder
9. res/mipmap-xxhdpi/short_tv_ic_default_video.webp (768x768) - Short TV video cover placeholder
"""

import math
import os
import struct
import subprocess
import zlib

BASE_DIR = "patches/com.community.newroom/base"


def read_png(path):
    with open(path, "rb") as f:
        f.read(8)
        idat = b""
        while True:
            c = f.read(8)
            if not c:
                break
            l, t = struct.unpack(">I4s", c)
            d = f.read(l)
            f.read(4)
            if t == b"IHDR":
                w, h, bd, ctype = struct.unpack(">IIBB", d[:10])
                if ctype != 6 or bd != 8:
                    raise ValueError(f"Expected 8-bit RGBA PNG, got ctype={ctype}, bd={bd} for {path}")
            elif t == b"IDAT":
                idat += d
    raw = bytearray(zlib.decompress(idat))
    stride = 1 + w * 4
    out = bytearray(w * h * 4)
    for y in range(h):
        ft = raw[y * stride]
        row = raw[y * stride + 1 : (y + 1) * stride]
        pr = out[(y - 1) * w * 4 : y * w * 4] if y > 0 else bytearray(w * 4)
        for x in range(w):
            for c in range(4):
                curr = row[x * 4 + c]
                left = out[y * w * 4 + (x - 1) * 4 + c] if x > 0 else 0
                ab = pr[x * 4 + c]
                dg = pr[(x - 1) * 4 + c] if x > 0 else 0
                if ft == 0:
                    v = curr
                elif ft == 1:
                    v = (curr + left) & 0xFF
                elif ft == 2:
                    v = (curr + ab) & 0xFF
                elif ft == 3:
                    v = (curr + (left + ab) // 2) & 0xFF
                elif ft == 4:
                    p = left + ab - dg
                    pa, pb, pc = abs(p - left), abs(p - ab), abs(p - dg)
                    pr_v = left if (pa <= pb and pa <= pc) else (ab if pb <= pc else dg)
                    v = (curr + pr_v) & 0xFF
                else:
                    raise ValueError(f"Unsupported PNG filter {ft}")
                out[y * w * 4 + x * 4 + c] = v
    return w, h, out


def write_png(path, w, h, data):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    raw = bytearray()
    for y in range(h):
        raw.append(0)
        raw.extend(data[y * w * 4 : (y + 1) * w * 4])
    compressed = zlib.compress(bytes(raw), 9)
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n")
        ihdr = struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0)
        crc = zlib.crc32(b"IHDR" + ihdr)
        f.write(struct.pack(">I4s", 13, b"IHDR") + ihdr + struct.pack(">I", crc))
        crc = zlib.crc32(b"IDAT" + compressed)
        f.write(struct.pack(">I4s", len(compressed), b"IDAT") + compressed + struct.pack(">I", crc))
        crc = zlib.crc32(b"IEND")
        f.write(struct.pack(">I4s", 0, b"IEND") + struct.pack(">I", crc))


def extract_cropped_logo():
    """Decode launch_logo.webp and crop tightly to the Miku 'm' logo."""
    tmp_launch = "/tmp/miku_launch_src.png"
    subprocess.run(
        ["/opt/homebrew/bin/dwebp", f"{BASE_DIR}/res/mipmap-xxhdpi/launch_logo.webp", "-o", tmp_launch],
        check=True,
        stdout=subprocess.DEVNULL,
    )
    w, h, data = read_png(tmp_launch)
    xs = [x for y in range(h) for x in range(w) if data[(y * w + x) * 4 + 3] > 10]
    ys = [y for y in range(h) for x in range(w) if data[(y * w + x) * 4 + 3] > 10]
    x0, x1 = min(xs), max(xs)
    y0, y1 = min(ys), max(ys)
    cw, ch = x1 - x0 + 1, y1 - y0 + 1
    cropped = bytearray(cw * ch * 4)
    for y in range(ch):
        src_off = ((y + y0) * w + x0) * 4
        dst_off = y * cw * 4
        cropped[dst_off : dst_off + cw * 4] = data[src_off : src_off + cw * 4]
    crop_path = "/tmp/miku_logo_cropped.png"
    write_png(crop_path, cw, ch, cropped)
    return crop_path, cw, ch


def resize_png(src_path, dst_path, tw, th):
    subprocess.run(
        ["sips", "-z", str(th), str(tw), src_path, "--out", dst_path],
        check=True,
        stdout=subprocess.DEVNULL,
    )


def make_dark_card_with_logo(
    out_w,
    out_h,
    logo_path,
    logo_aspect,
    logo_width_ratio,
    bg_center,
    bg_edge,
    logo_opacity,
    out_path,
    webp_lossless=False,
):
    logo_w = max(1, round(out_w * logo_width_ratio))
    logo_h = max(1, round(logo_w / logo_aspect))
    tmp_logo = f"/tmp/miku_logo_{logo_w}x{logo_h}.png"
    resize_png(logo_path, tmp_logo, logo_w, logo_h)
    lw, lh, ldata = read_png(tmp_logo)

    canvas = bytearray(out_w * out_h * 4)
    cx, cy = out_w / 2.0, out_h / 2.0
    max_r = math.hypot(cx, cy) or 1.0

    for y in range(out_h):
        for x in range(out_w):
            t = min(1.0, math.hypot(x - cx, y - cy) / max_r)
            idx = (y * out_w + x) * 4
            canvas[idx] = round(bg_center[0] + (bg_edge[0] - bg_center[0]) * t)
            canvas[idx + 1] = round(bg_center[1] + (bg_edge[1] - bg_center[1]) * t)
            canvas[idx + 2] = round(bg_center[2] + (bg_edge[2] - bg_center[2]) * t)
            canvas[idx + 3] = 255

    ox = (out_w - lw) // 2
    oy = (out_h - lh) // 2
    for y in range(lh):
        for x in range(lw):
            src_idx = (y * lw + x) * 4
            a = (ldata[src_idx + 3] / 255.0) * logo_opacity
            if a <= 0.0:
                continue
            dst_idx = ((y + oy) * out_w + (x + ox)) * 4
            inv = 1.0 - a
            canvas[dst_idx] = min(255, round(ldata[src_idx] * a + canvas[dst_idx] * inv))
            canvas[dst_idx + 1] = min(255, round(ldata[src_idx + 1] * a + canvas[dst_idx + 1] * inv))
            canvas[dst_idx + 2] = min(255, round(ldata[src_idx + 2] * a + canvas[dst_idx + 2] * inv))

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    if out_path.endswith(".png"):
        write_png(out_path, out_w, out_h, canvas)
    else:
        tmp_png = f"/tmp/tmp_{os.path.basename(out_path)}.png"
        write_png(tmp_png, out_w, out_h, canvas)
        cmd = ["/opt/homebrew/bin/cwebp"]
        if webp_lossless:
            cmd.append("-lossless")
        else:
            cmd.extend(["-q", "92"])
        cmd.extend([tmp_png, "-o", out_path])
        subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def main():
    print("Generating Miku placeholder and brand logo assets...")
    crop_path, cw, ch = extract_cropped_logo()
    aspect = cw / ch

    # 1. Homepage cards & banner placeholder (120x171 PNG)
    make_dark_card_with_logo(
        out_w=120,
        out_h=171,
        logo_path=crop_path,
        logo_aspect=aspect,
        logo_width_ratio=0.46,
        bg_center=(32, 33, 38),
        bg_edge=(24, 24, 28),
        logo_opacity=0.88,
        out_path=f"{BASE_DIR}/res/mipmap-xhdpi/ic_img_placeholder.png",
    )
    print("  ✓ res/mipmap-xhdpi/ic_img_placeholder.png (120x171)")

    # 2. Subject/resource default placeholder (90x120 WebP)
    make_dark_card_with_logo(
        out_w=90,
        out_h=120,
        logo_path=crop_path,
        logo_aspect=aspect,
        logo_width_ratio=0.48,
        bg_center=(32, 33, 38),
        bg_edge=(24, 24, 28),
        logo_opacity=0.88,
        out_path=f"{BASE_DIR}/res/mipmap-xxhdpi/home_ic_default_res.webp",
    )
    print("  ✓ res/mipmap-xxhdpi/home_ic_default_res.webp (90x120)")

    # 3 & 4. Widget default cover & push default placeholder (300x300 WebP)
    for rel in ("res/mipmap-xxhdpi/ic_default_cover.webp", "res/mipmap-xxhdpi/ic_default_push.webp"):
        make_dark_card_with_logo(
            out_w=300,
            out_h=300,
            logo_path=crop_path,
            logo_aspect=aspect,
            logo_width_ratio=0.50,
            bg_center=(34, 34, 42),
            bg_edge=(16, 16, 20),
            logo_opacity=1.0,
            out_path=f"{BASE_DIR}/{rel}",
        )
        print(f"  ✓ {rel} (300x300)")

    # 5 & 6. Splash ad MovieBox logo -> Miku app logo (144x144 lossless WebP with alpha)
    tmp_launcher = "/tmp/miku_launcher_192.png"
    tmp_ad_logo = "/tmp/miku_ad_logo_144.png"
    subprocess.run(
        ["/opt/homebrew/bin/dwebp", f"{BASE_DIR}/res/mipmap-xxxhdpi/ic_launcher.webp", "-o", tmp_launcher],
        check=True,
        stdout=subprocess.DEVNULL,
    )
    resize_png(tmp_launcher, tmp_ad_logo, 144, 144)
    for rel in ("res/mipmap-xxhdpi/logo_moviebox_ad.webp", "res/mipmap-night-xxhdpi/logo_moviebox_ad.webp"):
        out_p = f"{BASE_DIR}/{rel}"
        os.makedirs(os.path.dirname(out_p), exist_ok=True)
        subprocess.run(
            ["/opt/homebrew/bin/cwebp", "-lossless", tmp_ad_logo, "-o", out_p],
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        print(f"  ✓ {rel} (144x144)")

    # 7. Widget foreground logo (60x60 transparent RGBA PNG)
    fg_w, fg_h = 60, 60
    lw = 52
    lh = round(lw / aspect)
    tmp_fg_logo = "/tmp/miku_fg_52.png"
    resize_png(crop_path, tmp_fg_logo, lw, lh)
    rw, rh, rdata = read_png(tmp_fg_logo)
    fg_canvas = bytearray(fg_w * fg_h * 4)
    ox = (fg_w - rw) // 2
    oy = (fg_h - rh) // 2
    for y in range(rh):
        src_off = y * rw * 4
        dst_off = ((y + oy) * fg_w + ox) * 4
        fg_canvas[dst_off : dst_off + rw * 4] = rdata[src_off : src_off + rw * 4]
    write_png(f"{BASE_DIR}/res/mipmap-xxhdpi/ic_forground_logo.png", fg_w, fg_h, fg_canvas)
    print("  ✓ res/mipmap-xxhdpi/ic_forground_logo.png (60x60)")

    # 8 & 9. Default video cover placeholders (768x768 WebP)
    for rel in ("res/mipmap-xxhdpi/ic_default_video.webp", "res/mipmap-xxhdpi/short_tv_ic_default_video.webp"):
        make_dark_card_with_logo(
            out_w=768,
            out_h=768,
            logo_path=crop_path,
            logo_aspect=aspect,
            logo_width_ratio=0.44,
            bg_center=(34, 34, 42),
            bg_edge=(18, 18, 22),
            logo_opacity=0.95,
            out_path=f"{BASE_DIR}/{rel}",
        )
        print(f"  ✓ {rel} (768x768)")

    print("Done!")


if __name__ == "__main__":
    main()
