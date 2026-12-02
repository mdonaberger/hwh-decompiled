#!/usr/bin/env python3
"""modal_diff.py — the editor's popups against the owner's Mac goldens.

  tools/modal_diff.py GOLDEN.png PORT_FRAME.png [--rect x,y,w,h] [--out DIR]

GOLDEN.png is one of golden/editor-portion/reference/editor-NN.png: a 2x
screenshot of the original's window, cropped by hand (tools/golden1x.py says
what the capture did to it: a quarter-phase bilinear doubling, a lossy pass
that reads white as 248). The port's frame is the 640x460 chrome plane at 1x.

The plane's origin in the halved golden (each 2x2 block averaged) is found
from the window frame — the outer 12 px of every golden are the engine's own
chrome, identical on both sides — by a search around the (18, 28) the crops
keep. Then two comparisons on the 640x455 plane:

  sharp     the golden deconvolved to 1x and levelled (tools/golden1x.py)
            against the port's frame: pixel for pixel at 1x
  capture   the port's frame put through the capture's model (the (1, 6, 1)/8
            blur of the halving, white to 248) against the halved golden:
            what the two would have scored had the port been photographed
            the same way

Both are mean absolute differences over RGB, 0..255, over the whole plane
and inside --rect (the popup itself), with the share of its pixels within 8
of each other. --out DIR writes side.png (golden 1x | port | abs diff x4) and
diff.png (the diff, 2x nearest).
"""
import sys
import os
import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import golden1x

PLANE_W, PLANE_H = 640, 455


def load_port(path):
    return np.asarray(Image.open(path).convert('RGB')).astype(np.float64)[:PLANE_H, :PLANE_W]


def _blur(a):
    """the halving's kernel, (1, 6, 1)/8 along x then y"""
    k = (1.0, 6.0, 1.0)
    p = np.pad(a, ((0, 0), (1, 1), (0, 0)), mode='edge')
    a = (k[0] * p[:, :-2] + k[1] * p[:, 1:-1] + k[2] * p[:, 2:]) / 8.0
    p = np.pad(a, ((1, 1), (0, 0), (0, 0)), mode='edge')
    return (k[0] * p[:-2] + k[1] * p[1:-1] + k[2] * p[2:]) / 8.0


DEFAULT_RECTS = ((262, 0, 313, 520), (320, 617, 455, 640), (440, 0, 455, 600))


def plane_region(halved, gx, gy):
    """the golden's 640x455 plane at origin (gx, gy) in the halved image as
    the capture shows it (the blur of the halving, white at 248) where that
    lies inside the image; a crop may start below or right of the origin,
    and the rest reads NaN"""
    out = np.full((PLANE_H, PLANE_W, 3), np.nan)
    y0, x0 = max(0, -gy), max(0, -gx)
    h = min(PLANE_H - y0, halved.shape[0] - max(0, gy))
    w = min(PLANE_W - x0, halved.shape[1] - max(0, gx))
    if h > 0 and w > 0:
        out[y0:y0 + h, x0:x0 + w] = halved[max(0, gy):max(0, gy) + h, max(0, gx):max(0, gx) + w]
    return out


def find_origin(halved, port, seeds=((18, 28),), rects=DEFAULT_RECTS):
    """the (gx, gy) in the halved golden where the port's plane's origin lies,
    by the chrome under every popup — the Character bar's stripes, the
    script page's scroll bar and the page's last rows, or the rects the
    caller names as y0, x0, y1, x1 — put through the capture's model; the
    search stays within six pixels of the seed"""
    mask = np.zeros((PLANE_H, PLANE_W), bool)
    for y0, x0, y1, x1 in rects:
        mask[y0:y1, x0:x1] = True
    capture = _blur(port) * golden1x.WHITE / 255.0
    best = None
    for sx, sy in seeds:
        for dy in range(-6, 7):
            for dx in range(-6, 7):
                gx, gy = sx + dx, sy + dy
                if gy + PLANE_H > halved.shape[0] or gx + PLANE_W > halved.shape[1]:
                    continue
                g = plane_region(halved, gx, gy)[mask]
                ok = ~np.isnan(g)
                if ok.sum() < mask.sum() // 4:
                    continue
                m = np.abs(g[ok] - capture[mask][ok]).mean()
                if best is None or m < best[0]:
                    best = (m, gx, gy)
    return best


def compare(golden_path, port_path, rect=None, out=None, seeds=((18, 28),), align=DEFAULT_RECTS):
    halved = golden1x.halve(golden_path)
    port = load_port(port_path)
    m, gx, gy = find_origin(halved, port, seeds, align)
    sharp = golden1x.plane(golden_path, gx, gy)
    capture = _blur(port) * golden1x.WHITE / 255.0
    gold_cap = plane_region(halved, gx, gy)
    print('%s %s: plane origin (%d,%d) in the halved golden, frame MAE %.2f' %
          (os.path.basename(golden_path), halved.shape, gx, gy, m))

    def report(name, sl):
        d = np.abs(sharp[sl] - port[sl])
        dc = np.abs(gold_cap[sl] - capture[sl])
        dc = dc[~np.isnan(dc)]
        close = (d.max(axis=2) <= 8).mean()
        print('  %-26s sharp %7.3f   capture %7.3f   within 8: %5.1f%%' %
              (name, d.mean(), dc.mean() if dc.size else float('nan'), close * 100))
        return d

    full = (slice(None), slice(None))
    d = report('plane 640x455', full)
    if rect:
        x, y, w, h = rect
        d = report('rect %s' % (rect,), (slice(y, y + h), slice(x, x + w)))
    if out:
        os.makedirs(out, exist_ok=True)
        dfull = np.clip(np.abs(np.nan_to_num(sharp) - port) * 4, 0, 255).astype(np.uint8)
        side = np.concatenate([np.nan_to_num(sharp), port, dfull], axis=1).astype(np.uint8)
        Image.fromarray(side).save(os.path.join(out, 'side.png'))
        Image.fromarray(dfull).resize((PLANE_W * 2, PLANE_H * 2), Image.NEAREST).save(os.path.join(out, 'diff.png'))
    return gx, gy, sharp, port


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--') and not a[0].isdigit()]
    golden_path, port_path = args[0], args[1]
    rect = out = None
    seeds = ((18, 28),)
    align = DEFAULT_RECTS
    for i, a in enumerate(sys.argv[1:]):
        if a == '--rect':                                  # x,y,w,h of the popup in the plane
            rect = tuple(int(v) for v in sys.argv[i + 2].split(','))
        if a == '--out':
            out = sys.argv[i + 2]
        if a == '--seed':                                  # the plane's origin DX,DY in the halved golden, searched within six
            seeds = (tuple(int(v) for v in sys.argv[i + 2].split(',')),)
        if a == '--align':                                 # the plane's rects the alignment reads: y0,x0,y1,x1;...
            align = tuple(tuple(int(v) for v in q.split(',')) for q in sys.argv[i + 2].split(';'))
    compare(golden_path, port_path, rect, out, seeds, align)


if __name__ == '__main__':
    main()
