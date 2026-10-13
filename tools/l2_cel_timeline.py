#!/usr/bin/env python3
"""Per-frame cel identification across the VM school scene.

For every school-scene VM frame (f00110..f00188), template-match each candidate
cel (Gary 16102/16152, Matt 13102/13152) at a REDUCED search (+/-6 px) around
its law position and report the winner + NCC. Output: a cel timeline aligned
with the op timeline (render ticks), plus our own render's cel timeline for
the same ticks (from the pinned baseline render, which encodes the current
select_actor_art law by construction — read via the same matcher against the
render's empty frame).
"""
import numpy as np
from PIL import Image

VM = "golden/macos9/sessions/demo-vm-capture/frames"
R = "golden/macos9/sessions/recomp-demo-hhi-lut/frames"
L2 = "/tmp/l2"
PORT = (69, 21, 571, 273)
RAW_ORIGIN = (317, 84)
SEARCH = 6

def luma(path):
    return np.asarray(Image.open(path).convert("L"), dtype=np.float32)

def canvas_from_raw(raw):
    ox, oy = RAW_ORIGIN
    return raw[oy:oy + 455, ox:ox + 640]

CELS = {}
for cid in (16102, 16152, 13102, 13152):
    CELLS = None
    l = np.asarray(Image.open(f"{L2}/{cid}_luma.pgm"), dtype=np.float32)
    m = np.asarray(Image.open(f"{L2}/{cid}_mask.pgm")) > 127
    CELS[cid] = (l, m)

LAW = {
    6: {16102: (116 + 59 + 129, 59 + 14 + 11), 16152: (116 + 59 + 132, 59 + 14 + 12)},
    3: {13102: (115 + 59 + 67, 50 + 14 + 18), 13152: (115 + 59 + 70, 50 + 14 + 18)},
}

def best_at(frame_c, base_c, cid, law_tl, search=SEARCH):
    cel_l, cel_m = CELS[cid]
    H, W = cel_l.shape
    best = (-2.0, (0, 0))
    for dy in range(-search, search + 1):
        for dx in range(-search, search + 1):
            x0, y0 = law_tl[0] + dx, law_tl[1] + dy
            ys, xs = np.mgrid[y0:y0 + H, x0:x0 + W]
            valid = cel_m & (xs >= PORT[0]) & (xs < PORT[2]) & (ys >= PORT[1]) & (ys < PORT[3])
            if valid.sum() < 2000:
                continue
            comp = base_c.copy()
            sub = comp[y0:y0 + H, x0:x0 + W]
            np.copyto(sub, cel_l, where=cel_m)
            comp = comp[y0:y0 + H, x0:x0 + W]
            a = comp[valid]; b = frame_c[y0:y0 + H, x0:x0 + W][valid]
            a = a - a.mean(); b = b - b.mean()
            den = np.sqrt((a * a).sum() * (b * b).sum())
            ncc = float((a * b).sum() / den) if den > 1e-6 else -1.0
            if ncc > best[0]:
                best = (ncc, (dx, dy))
    return best

def presence(frame_c, base_c, box):
    x0, y0, x1, y1 = box
    d = np.abs(frame_c[y0:y1, x0:x1] - base_c[y0:y1, x0:x1])
    return int((d > 12).sum())

def main():
    vm_empty = canvas_from_raw(luma(f"{VM}/f00188.jpg"))
    r_empty = luma(f"{R}/004830.png").astype(np.float32)

    import csv
    rows = []
    with open("golden/macos9/sessions/demo-vm-capture/vm_manifest.tsv") as f:
        rd = csv.reader(f, delimiter="\t")
        next(rd)
        for path, tick in rd:
            n = int(path.rsplit("f", 1)[1].split(".")[0])
            if 110 <= n <= 188:
                rows.append((int(tick), n))
    rows.sort()
    gbox = (300, 60, 410, 240)   # Gary zone (covers 302..401 span)
    mbox = (236, 60, 336, 240)   # Matt zone
    print("tick  frame | VM: gP g(02/52 ncc) | mP m(02/52 ncc) || R: gP g02/52 | mP m02/52")
    for tick, n in rows:
        vm = canvas_from_raw(luma(f"{VM}/f{n:05d}.jpg"))
        gp = presence(vm, vm_empty, gbox)
        mp = presence(vm, vm_empty, mbox)
        g02 = best_at(vm, vm_empty, 16102, LAW[6][16102])
        g52 = best_at(vm, vm_empty, 16152, LAW[6][16152])
        m02 = best_at(vm, vm_empty, 13102, LAW[3][13102])
        m52 = best_at(vm, vm_empty, 13152, LAW[3][13152])
        # nearest render frame (1 tick = 1 frame in the LUT render)
        rt = min(max(tick, 1), 4830)
        r = luma(f"{R}/{rt:06d}.png").astype(np.float32)
        rgp = presence(r, r_empty, gbox)
        rmp = presence(r, r_empty, mbox)
        rg02 = best_at(r, r_empty, 16102, LAW[6][16102])
        rg52 = best_at(r, r_empty, 16152, LAW[6][16152])
        rm02 = best_at(r, r_empty, 13102, LAW[3][13102])
        rm52 = best_at(r, r_empty, 13152, LAW[3][13152])
        print(f"{tick:5d} f{n:05d} | {gp:5d} G.02={g02[0]:.3f}{g02[1]} G.52={g52[0]:.3f}{g52[1]} | "
              f"{mp:5d} M.02={m02[0]:.3f}{m02[1]} M.52={m52[0]:.3f}{m52[1]} || "
              f"{rgp:5d} {rg02[0]:.3f}/{rg52[0]:.3f} | {rmp:5d} {rm02[0]:.3f}/{rm52[0]:.3f}")

if __name__ == "__main__":
    main()
