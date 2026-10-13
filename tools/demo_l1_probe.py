#!/usr/bin/env python3
"""L1 decomposition probe (wave 10): is the port free-fit gain geometry or
resample smoothing? Tick 3400/4620, G port interior (70,22)+500x249 vs R:
  a identity        R[22:271, 70:570]
  b code-rect rows  R[21:270, 70:570]   (SCENE_AT row 21 start)
  c 1px-left        R[22:271, 69:569]   (fit dx, no resample, 500 wide)
  d fit-resample    R[22:271, 69:570] (501x249) -> 500x249 bilinear
  e resample-only   R[22:271, 70:569+1+?] -- 502-wide code rect crop -> 500x249
  f halfpx-free     R[21:270, 69:569]
Shares of full-frame MAE reported per variant.
"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import demo_floor_analysis as dfa
import numpy as np
from PIL import Image as PILImage
import demo_stage_term as dst  # reuse constants + luma loaders (imports run main? no, guarded)

dfa.CROP = (316, 84, 957, 539)

def port_stats(name, g, r, rect, full_mae):
    x0, y0, x1, y1 = rect
    rc = r[y0:y1, x0:x1]
    d = rc - g
    mae = float(np.abs(d).mean())
    px = (x1 - x0) * (y1 - y0) / (640.0 * 455.0)
    print("  %-28s mean|d| %6.2f  share %5.3f  tone %+.2f  NCC %.3f"
          % (name, mae, mae * px, float(d.mean()), dst.ncc(g, rc)))

for tick, vmf in ((3400, "frames/f00114.jpg"), (4620, "frames/f00174.jpg")):
    g = np.array(dfa.mid_luma_640x455(os.path.join(dfa.VM, vmf))).reshape(455, 640)
    v, n = dfa.best_pair(dfa.golden_chain(os.path.join(dfa.VM, vmf))[0], tick)
    r = np.array(dfa.png_luma_640x455(os.path.join(dfa.RECOMP, "%06d.png" % n))).reshape(455, 640)
    gp = g[22:271, 70:570]
    print("tick %d (render %06d.png, full-frame mid MAE %.2f):" % (tick, n, float(np.abs(r - g).mean())))
    port_stats("a identity 70,22+500x249", gp, r, (70, 22, 570, 271), 0)
    port_stats("b code rows 70,21+500x249", g[21:270, 70:570], r, (70, 21, 570, 270), 0)
    port_stats("c 1px-left 69,22+500x249", gp, r, (69, 22, 569, 271), 0)
    port_stats("f 69,21+500x249", g[21:270, 70:570], r, (69, 21, 569, 270), 0)
    # resample variants (501/502-wide R crops -> 500x249)
    for nm, (rx0, rx1) in (("d fit 69..570 (501w)", (69, 570)), ("e code 69..571 (502w)", (69, 571)),
                           ("g 70..570 resample (500w identity-size)", (70, 570))):
        crop = r[22:271, rx0:rx1]
        rs = np.array(PILImage.fromarray(np.clip(crop, 0, 255).astype(np.uint8)).resize((500, 249), PILImage.BILINEAR), float)
        d = rs - gp
        mae = float(np.abs(d).mean())
        px = (500 * 249) / (640.0 * 455.0)
        print("  %-28s mean|d| %6.2f  share %5.3f  tone %+.2f  NCC %.3f"
              % (nm, mae, mae * px, float(d.mean()), dst.ncc(gp, rs)))
    print()
