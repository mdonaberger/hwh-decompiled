#!/usr/bin/env python3
"""CLUT-side probe (CorpusTone, wave 16): inventory every clut resource,
realize clut 999 exactly like hwh-assets palette.rs (proven Win16 cascade),
then compute per-backdrop palette statistics for the tone table.

Outputs (scratch recomp/target/tone16/):
  clut_inventory.json  - every clut resource across iso_extract/*.RF
  realized_palette.json- clut 999 raw + realized (hex per slot)
  backdrop_stats.json  - per Im08 family: used slots, mean RGB under the
                         realized palette, 16-bin luma histogram
"""

import json
import os
import struct

import numpy as np

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ISO = os.path.join(REPO, "iso_extract")
TMP = os.path.join(REPO, "recomp/target/tone16")
os.makedirs(TMP, exist_ok=True)

TARGETS = [(1, (191, 0, 0)), (2, (0, 191, 0)), (3, (191, 191, 0)),
           (4, (0, 0, 191)), (5, (191, 0, 191)), (6, (0, 191, 191)),
           (7, (192, 192, 192)), (8, (192, 220, 192)), (9, (164, 200, 240)),
           (246, (255, 251, 240)), (247, (160, 160, 164)), (248, (128, 128, 128)),
           (249, (255, 0, 0)), (250, (0, 255, 0)), (251, (255, 255, 0)),
           (252, (0, 0, 255)), (253, (255, 0, 255)), (254, (0, 255, 255))]


def map_entries(path, want):
    out = []
    with open(path, "rb") as f:
        header = f.read(256)
        data_off, map_off, _dl, ml = struct.unpack_from(">IIII", header, 0)
        f.seek(map_off)
        rm = f.read(ml)
        tlo = struct.unpack_from(">H", rm, 24)[0]
        n = struct.unpack_from(">H", rm, tlo)[0] + 1
        for i in range(n):
            code, cnt, ref_off = struct.unpack_from(">4sHH", rm, tlo + 2 + i * 8)
            if code != want:
                continue
            rs = tlo + ref_off
            for r in range(cnt + 1):
                rid = struct.unpack_from(">h", rm, rs + r * 12)[0]
                dhi = rm[rs + r * 12 + 5]
                dlo = struct.unpack_from(">H", rm, rs + r * 12 + 6)[0]
                out.append((rid, data_off + ((dhi << 16) | dlo)))
    return out


def read_res(path, want, rid_want):
    for rid, off in map_entries(path, want):
        if rid == rid_want:
            with open(path, "rb") as f:
                f.seek(off)
                ln = struct.unpack(">I", f.read(4))[0]
                return f.read(ln)
    return None

def decode_clut(d):
    """Exact port of palette.rs decode_clut: count = u16@6 + 1; entries at
    8 + c*8: value u16, R/G/B u16 each (>>8). Index = entry order."""
    if len(d) < 8:
        return {}
    count = min(struct.unpack_from(">H", d, 6)[0] + 1, 256)
    cols = {}
    for c in range(count):
        off = 8 + c * 8
        if off + 8 > len(d):
            break
        r, g, b = struct.unpack_from(">HHH", d, off + 2)
        cols[c] = (r >> 8, g >> 8, b >> 8)
    return cols


def manhattan(a, b):
    return abs(a[0] - b[0]) + abs(a[1] - b[1]) + abs(a[2] - b[2])


def realize(clut):
    pal = dict(clut)
    used = set()
    for slot, target in TARGETS:
        best, best_d = None, 10 ** 9
        for idx in range(1, 255):
            if idx in used or idx == slot:
                continue
            d = manhattan(pal[idx], target)
            if d < best_d:
                best_d, best = d, idx
        if best is not None and best != slot:
            pal[slot], pal[best] = pal[best], pal[slot]
            used.add(slot)
    return pal


def im08_indices(path, rid):
    d = read_res(path, b"Im08", rid)
    if d is None:
        return None
    c1_off = struct.unpack_from("<I", d, 12)[0]
    c1_size = struct.unpack_from("<I", d, 32)[0]
    ver = struct.unpack_from(">I", d, 8)[0]
    if ver != 0x101:
        return None
    width = struct.unpack_from(">h", d, 6)[0]
    height = struct.unpack_from(">h", d, 4)[0]
    row_bytes = (width + 3) & ~3
    raw = packbits_decompress(d[c1_off:c1_off + c1_size], height * row_bytes)
    return raw, width, height, row_bytes


def packbits_decompress(data, expect):
    out = bytearray()
    p = 0
    n = len(data)
    while len(out) < expect and p < n:
        ctrl = data[p]
        p += 1
        if ctrl < 128:
            cnt = ctrl + 1
            out += data[p:p + cnt]
            p += cnt
        elif ctrl > 128:
            cnt = 257 - ctrl
            out += bytes([data[p]]) * cnt
            p += 1
    return bytes(out)


def main():
    # 1. clut inventory
    inv = {}
    for fn in sorted(os.listdir(ISO)):
        if not fn.endswith(".RF"):
            continue
        path = os.path.join(ISO, fn)
        inv[fn] = sorted(rid for rid, _ in map_entries(path, b"clut"))
    print("clut inventory:", json.dumps(inv))

    # 2. clut 999 raw + realized
    raw = read_res(os.path.join(ISO, "MAIN.RF"), b"clut", 999)
    clut = decode_clut(raw)
    pal = realize(clut)
    assert len(clut) == 256 and len(pal) == 256
    with open(os.path.join(TMP, "realized_palette.json"), "w") as f:
        json.dump(dict(raw={str(k): v for k, v in sorted(clut.items())},
                       realized={str(k): v for k, v in sorted(pal.items())}), f, indent=0)
    # fixture cross-check: recomp/crates/hwh-assets/fixtures/palette999_realized.bin
    fx = os.path.join(REPO, "recomp/crates/hwh-assets/tests/fixtures/palette999_realized.bin")
    if os.path.exists(fx):
        blob = open(fx, "rb").read()
        ok = all(tuple(blob[i * 3:i * 3 + 3]) == pal[i] for i in range(256))
        print("fixture byte-exact vs python realize:", ok)
    swaps = [(s, clut[s], pal[s]) for s, _t in TARGETS if clut.get(s) != pal.get(s)]
    print("swapped slots:", [(s, clut[s], "->", pal[s]) for s, _o, _n in []] or
          [(s, o, "->", n) for s, o, n in swaps])

    # 3. backdrop stats
    scenes = {170: "SCENES1.RF", 110: "SCENES1.RF", 370: "SCENES2.RF",
              600: "SCENES3.RF", 380: "SCENES3.RF", 350: "SCENES3.RF",
              360: "SCENES3.RF", 440: "SCENES3.RF", 441: "SCENES3.RF"}
    stats = {}
    for fam, rf in sorted(scenes.items()):
        got = im08_indices(os.path.join(ISO, rf), fam)
        if got is None:
            for alt in ("SCENES2.RF", "SCENES3.RF", "SCENES1.RF"):
                got = im08_indices(os.path.join(ISO, alt), fam)
                if got:
                    rf = alt
                    break
        if got is None:
            print("Im08 %d: NOT FOUND" % fam)
            continue
        raw_px, w, h, rb = got
        px = np.frombuffer(raw_px[:h * rb], np.uint8).reshape(h, rb)[:, :w]
        px = px.ravel()
        px = px[px != 255]  # transparent
        cnt = np.bincount(px, minlength=256)
        used = np.nonzero(cnt)[0]
        rgbs = np.array([pal[int(i)] for i in used], np.float64)
        wts = cnt[used].astype(np.float64)
        mean_rgb = (rgbs * wts[:, None]).sum(0) / wts.sum()
        luma = 0.299 * rgbs[:, 0] + 0.587 * rgbs[:, 1] + 0.114 * rgbs[:, 2]
        hist = np.zeros(16)
        bins = np.clip((luma // 16).astype(int), 0, 15)
        for bidx, wtx in zip(bins, wts):
            hist[bidx] += wtx
        hist /= wts.sum()
        stats[str(fam)] = dict(rf=rf, w=int(w), h=int(h), n_used=int(len(used)),
                               mean_rgb=[round(x, 1) for x in mean_rgb],
                               mean_luma=round(float((luma * wts).sum() / wts.sum()), 1),
                               luma_hist=[round(float(x), 4) for x in hist])
        print("Im08 %3d (%s): %dx%d used=%d meanRGB=%s luma=%.1f" %
              (fam, rf, w, h, len(used), stats[str(fam)]["mean_rgb"],
               stats[str(fam)]["mean_luma"]))
    with open(os.path.join(TMP, "backdrop_stats.json"), "w") as f:
        json.dump(dict(inventory=inv, backdrops=stats), f, indent=1)
    print("wrote", os.path.join(TMP, "backdrop_stats.json"))


if __name__ == "__main__":
    main()
