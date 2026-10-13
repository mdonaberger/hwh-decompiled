#!/usr/bin/env python3
"""L2 actor-placement truth measurement (occlusion-aware).

Answers the wave-11 L2 question: does the VM draw the school-scene actors at
the placement-law positions (record + K + cel anchor), or is the wave-10/12
+16/-12 cluster divergence real?

Method (per actor, single-actor VM frames => no occlusion):
  1. raw canvas = raw - (317, 84) on the port band (wave-12 registration law,
     school shot: raw=(317+x, 84+y)); 1:1, no resample.
  2. actor mask = |frame_luma - empty_luma| > T (T=12, JPEG q85 noise floor
     measured ~<=6 on holds), restricted to the port interior.
  3. connected components -> per-actor boxes in canvas coords (occlusion-free
     full-sprite extent, unlike the wave-10 threshold clusters).
  4. masked template match: composite the cel (realized-palette luma, holes =
     empty backdrop) at candidate offsets over +/-SEARCH around the LAW
     position; best NCC wins. offset (0,0) => the law position is exact.
  5. render-side control: the same composite against our own frame must
     return offset (0,0) by construction (sanity gate).

Frames (demo-vm-capture, 1280x768 q85 JPG; recomp-demo-hhi-lut, 640x455 PNG):
  VM f00114 = school gary-alone static (tick ~3242); R 003397 (tick 3400).
  VM f00174 = matt-alone static (tick ~4620);          R 004617 (tick 4620).
  VM f00188 = end hold, empty school hallway (backdrop reference).
"""
import sys
import numpy as np
from PIL import Image

VM = "golden/macos9/sessions/demo-vm-capture/frames"
R = "golden/macos9/sessions/recomp-demo-hhi-lut/frames"
L2 = "/tmp/l2"
PORT = (69, 21, 571, 273)          # canvas port interior (x0,y0,x1,y1) excl
RAW_ORIGIN = (317, 84)             # school-shot port law raw=(317+x, 84+y)
SEARCH = 40
THRESH = 12

def luma(path):
    return np.asarray(Image.open(path).convert("L"), dtype=np.float32)

def canvas_from_raw(raw):
    ox, oy = RAW_ORIGIN
    return raw[oy:oy + 455, ox:ox + 640]

def components(mask):
    """4-connected components -> list of (n, x0, y0, x1, y1) sorted by n desc."""
    lab = np.zeros(mask.shape, dtype=np.int32)
    cur = 0
    out = []
    ys, xs = np.nonzero(mask)
    mask = mask.copy()
    from collections import deque
    seen = np.zeros_like(mask, dtype=bool)
    for y0, x0 in zip(ys, xs):
        if seen[y0, x0]:
            continue
        cur += 1
        q = deque([(y0, x0)])
        seen[y0, x0] = True
        pts = []
        while q:
            y, x = q.popleft()
            pts.append((y, x))
            for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                ny, nx = y + dy, x + dx
                if 0 <= ny < mask.shape[0] and 0 <= nx < mask.shape[1] \
                        and mask[ny, nx] and not seen[ny, nx]:
                    seen[ny, nx] = True
                    q.append((ny, nx))
        if len(pts) >= 30:
            arr = np.array(pts)
            out.append((len(pts), arr[:, 1].min(), arr[:, 0].min(),
                        arr[:, 1].max() + 1, arr[:, 0].max() + 1))
    out.sort(reverse=True)
    return out

def load_cel(cel_id):
    luma = np.asarray(Image.open(f"{L2}/{cel_id}_luma.pgm"), dtype=np.float32)
    mask = np.asarray(Image.open(f"{L2}/{cel_id}_mask.pgm")) > 127
    return luma, mask

def composite(base, cel_luma, cel_mask, tl):
    """Cel composited on base (copy) at top-left tl; holes keep base."""
    out = base.copy()
    h, w = cel_luma.shape
    x0, y0 = tl
    sub = out[y0:y0 + h, x0:x0 + w]
    np.copyto(sub, cel_luma, where=cel_mask)
    return out

def best_offset(frame_c, base_c, cel_luma, cel_mask, law_tl, search=SEARCH):
    """Masked-NCC search of the composited cel over +/-search around law_tl."""
    H, W = cel_luma.shape
    best = (-2.0, (0, 0))
    for dy in range(-search, search + 1):
        for dx in range(-search, search + 1):
            x0, y0 = law_tl[0] + dx, law_tl[1] + dy
            if y0 < 0 or x0 < 0 or y0 + H > frame_c.shape[0] or x0 + W > frame_c.shape[1]:
                continue
            ys, xs = np.mgrid[y0:y0 + H, x0:x0 + W]
            valid = cel_mask & (xs >= PORT[0]) & (xs < PORT[2]) & (ys >= PORT[1]) & (ys < PORT[3])
            if valid.sum() < 2000:
                continue
            comp = composite(base_c, cel_luma, cel_mask, (x0, y0))[y0:y0 + H, x0:x0 + W]
            a = comp[valid]; b = frame_c[y0:y0 + H, x0:x0 + W][valid]
            a = a - a.mean(); b = b - b.mean()
            den = np.sqrt((a * a).sum() * (b * b).sum())
            ncc = float((a * b).sum() / den) if den > 1e-6 else -1.0
            if ncc > best[0]:
                best = (ncc, (dx, dy))
    return best

def mask_box(frame_c, base_c, thresh=THRESH, region=PORT):
    m = (np.abs(frame_c - base_c) > thresh)
    x0, y0, x1, y1 = region
    clip = np.zeros_like(m); clip[y0:y1, x0:x1] = m[y0:y1, x0:x1]
    return clip

def report(tag, frame_c, base_c, law_tl, cel_id, extra=""):
    luma_c, mask_c = load_cel(cel_id)
    m = mask_box(frame_c, base_c)
    comps = components(m)
    print(f"== {tag} (cel {cel_id}, law TL {law_tl}){extra}")
    for n, x0, y0, x1, y1 in comps[:3]:
        print(f"   diff-cluster n={n:6d} box=({x0},{y0})..({x1},{y1}) w={x1-x0} h={y1-y0} cx={(x0+x1)/2:.1f}")
    ncc, (dx, dy) = best_offset(frame_c, base_c, luma_c, mask_c, law_tl)
    print(f"   template match: best NCC {ncc:.4f} at offset ({dx},{dy}) from law"
          f" => TL ({law_tl[0]+dx},{law_tl[1]+dy})")
    return dx, dy, ncc

def main():
    vm_empty = canvas_from_raw(luma(f"{VM}/f00188.jpg"))
    r_empty = luma(f"{R}/004830.png").astype(np.float32)
    print("# empty-backdrop sanity: VM f00188 vs R 004830 port-band mean|d| =",
          round(float(np.abs(vm_empty - r_empty)[PORT[1]:PORT[3], PORT[0]:PORT[2]].mean()), 2))

    gary_law = (116 + 59 + 132, 59 + 14 + 12)   # (307, 85)
    matt_law = (115 + 59 + 67, 50 + 14 + 18)    # (241, 82)
    print(f"# law TLs: Gary 16152 {gary_law}, Matt 13102 {matt_law}")

    # VM side (single-actor frames => occlusion-free)
    vm_g = canvas_from_raw(luma(f"{VM}/f00114.jpg"))
    vm_m = canvas_from_raw(luma(f"{VM}/f00174.jpg"))
    report("VM f00114 gary-alone", vm_g, vm_empty, gary_law, 16152)
    report("VM f00174 matt-alone", vm_m, vm_empty, matt_law, 13102)
    # cel controls on the same frames (is the VM art maybe the 02 twin?)
    report("VM f00114 gary-alone CONTROL cel 16102", vm_g, vm_empty, (116 + 59 + 129, 59 + 14 + 11), 16102)
    report("VM f00174 matt-alone CONTROL cel 13152", vm_m, vm_empty, (115 + 59 + 70, 50 + 14 + 18), 13152)

    # Render side control (must return offset ~0 by construction)
    r_g = luma(f"{R}/003397.png").astype(np.float32)
    r_m = luma(f"{R}/004617.png").astype(np.float32)
    report("R 003397 gary-alone (control)", r_g, r_empty, gary_law, 16152)
    report("R 004617 matt-alone (control)", r_m, r_empty, matt_law, 13102)

if __name__ == "__main__":
    main()
