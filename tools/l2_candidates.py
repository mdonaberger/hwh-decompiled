#!/usr/bin/env python3
"""Match ALL pose-family cels at their law positions on strategic frames.

For each strategic tick: for each actor, try every candidate cel (all dumped
variants) at law TL = record + K + cel_anchor, +/-6 search; report the ranked
winner. Labels: L=law TL from that cel's own anchor.
"""
import numpy as np
from PIL import Image

VM = "golden/macos9/sessions/demo-vm-capture/frames"
R = "golden/macos9/sessions/recomp-demo-hhi-lut/frames"
L2 = "/tmp/l2"
PORT = (69, 21, 571, 273)
RAW_ORIGIN = (317, 84)
SEARCH = 6

GARY = {16102: (67, 44), 16103: (61, 39), 16152: (70, 45), 16153: (66, 40),
        16202: (70, 58), 16252: (53, 58)}   # cel -> (Kx?, no) placeholder
def law_tl(record, anchor):
    return (record[0] + 59 + anchor[0], record[1] + 14 + anchor[1])

REC = {6: (116, 59), 3: (115, 50)}
ANCH = {6: {16102: (129, 11), 16103: (124, 6), 16152: (132, 12), 16153: (128, 7),
            16202: (129, 25), 16252: (112, 25)},
        3: {13102: (67, 18), 13103: (60, 13), 13152: (70, 18), 13153: (64, 13),
            13202: (27, 16), 13252: (71, 16), 13302: (67, 18), 13352: (72, 18)}}

CELS = {}
for actor_map in ANCH.values():
    for cid in actor_map:
        if cid not in CELS:
            l = np.asarray(Image.open(f"{L2}/{cid}_luma.pgm"), dtype=np.float32)
            m = np.asarray(Image.open(f"{L2}/{cid}_mask.pgm")) > 127
            CELS[cid] = (l, m)

def luma(path):
    return np.asarray(Image.open(path).convert("L"), dtype=np.float32)

def canvas_from_raw(raw):
    ox, oy = RAW_ORIGIN
    return raw[oy:oy + 455, ox:ox + 640]

def best_at(frame_c, base_c, cid, tl, search=SEARCH):
    cel_l, cel_m = CELS[cid]
    H, W = cel_l.shape
    best = (-2.0, (0, 0))
    for dy in range(-search, search + 1):
        for dx in range(-search, search + 1):
            x0, y0 = tl[0] + dx, tl[1] + dy
            if y0 < 0 or x0 < 0 or y0 + H > frame_c.shape[0] or x0 + W > frame_c.shape[1]:
                continue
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

def run(tag, frame_c, base_c):
    out = [tag]
    for actor, rec in REC.items():
        scores = []
        for cid, a in ANCH[actor].items():
            tl = law_tl(rec, a)
            ncc, off = best_at(frame_c, base_c, cid, tl)
            scores.append((ncc, cid, off, tl))
        scores.sort(reverse=True)
        top = " ".join(f"{c}:{n:.3f}{o}" for n, c, o, _ in scores[:3])
        out.append(f"  actor{actor}: {top}")
    return "\n".join(out)

FRAMES = [(3242, 114), (3690, 120), (3810, 126), (3990, 136), (4110, 143), (4290, 153), (4470, 166)]
def main():
    vm_empty = canvas_from_raw(luma(f"{VM}/f00188.jpg"))
    r_empty = luma(f"{R}/004830.png").astype(np.float32)
    for tick, n in FRAMES:
        vm = canvas_from_raw(luma(f"{VM}/f{n:05d}.jpg"))
        print(run(f"VM  tick {tick} f{n:05d}", vm, vm_empty))
        rt = min(max(tick, 1), 4830)
        r = luma(f"{R}/{rt:06d}.png").astype(np.float32)
        print(run(f"R   tick {rt}", r, r_empty))

if __name__ == "__main__":
    main()
