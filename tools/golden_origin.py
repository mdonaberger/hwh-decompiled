#!/usr/bin/env python3
"""golden_origin.py — where a golden's 640x455 plane sits in its halved image.

  tools/golden_origin.py GOLDEN.png PORT_FRAME.png

The port's frame put through the capture's model (the (1, 6, 1)/8 blur of the
halving, white to 248) against the halved golden over the editor's right
panel (rows 230..330, columns 515..639 — the pills and the page's buttons,
the engine's own bitmaps on both sides) and the window's frame lines; the
origin with the least mean absolute difference. Printed as DX DY."""
import sys, os
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import golden1x
from modal_diff import _blur, load_port

def find(halved, port, cx=19, cy=30, r=12, rects=((230, 515, 330, 640), (0, 0, 4, 640), (0, 0, 455, 5), (335, 600, 455, 640))):
    """rects: (y0, x0, y1, x1) of the plane the popup leaves uncovered — the
    editor's own chrome under every golden"""
    cap = _blur(port) * golden1x.WHITE / 255.0
    mask = np.zeros((455, 640), bool)
    for y0, x0, y1, x1 in rects:
        mask[y0:y1, x0:x1] = True
    best = None
    H, W = halved.shape[:2]
    for gy in range(cy - r, cy + r + 1):
        for gx in range(cx - r, cx + r + 1):
            if gy + 455 > H or gx + 640 > W:                   # a crop may start below or right of the plane's origin
                continue
            y0, x0 = max(0, -gy), max(0, -gx)
            sub = halved[gy + y0:gy + 455, gx + x0:gx + 640]
            m = mask[y0:, x0:]
            if m.sum() < 2000:
                continue
            d = np.abs(sub - cap[y0:, x0:])[m].mean()
            if best is None or d < best[0]:
                best = (d, gx, gy)
    return best

if __name__ == '__main__':
    h = golden1x.halve(sys.argv[1])
    p = load_port(sys.argv[2])
    rects = ((230, 515, 330, 640), (0, 0, 4, 640), (0, 0, 455, 5), (335, 600, 455, 640))
    seeds = (19, 30)
    for i, a in enumerate(sys.argv):
        if a == '--rects':                            # "y0,x0,y1,x1;y0,x0,y1,x1"
            rects = tuple(tuple(int(v) for v in q.split(',')) for q in sys.argv[i + 1].split(';'))
        if a == '--seed':
            seeds = tuple(int(v) for v in sys.argv[i + 1].split(','))
    d, gx, gy = find(h, p, seeds[0], seeds[1], 14, rects)
    if d is None:
        print('no origin: the golden is smaller than the plane at the seed')
        sys.exit(1)
    print('%d %d  (frame MAE %.2f)' % (gx, gy, d))
