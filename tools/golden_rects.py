#!/usr/bin/env python3
"""golden_rects.py — the dark frame lines of a golden, as 1x runs.

  tools/golden_rects.py GOLDEN.png DX DY x,y,w,h [minlen]

The golden deconvolved to the plane (tools/golden1x.py, origin DX,DY as
tools/modal_diff.py finds it) and the dark runs (< 60) of at least minlen
pixels along the rows and then the columns of the region: the frames of the
Mac controls, read as (row: from..to) and (col: from..to) on the 640x455
plane."""
import sys
import os
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import golden1x


def runs(line, minlen, thr=60):
    out = []
    start = None
    for i, v in enumerate(line):
        if v < thr and start is None:
            start = i
        elif v >= thr and start is not None:
            if i - start >= minlen:
                out.append((start, i - 1))
            start = None
    if start is not None and len(line) - start >= minlen:
        out.append((start, len(line) - 1))
    return out


def main():
    path = sys.argv[1]
    dx, dy = int(sys.argv[2]), int(sys.argv[3])
    x, y, w, h = (int(v) for v in sys.argv[4].split(','))
    minlen = int(sys.argv[5]) if len(sys.argv) > 5 else 20
    plane = golden1x.plane(path, dx, dy).mean(axis=2)
    sub = plane[y:y + h, x:x + w]
    print('rows (y: x from..to):')
    for r in range(sub.shape[0]):
        rr = runs(sub[r], minlen)
        if rr:
            print('  %3d: %s' % (y + r, '  '.join('%d..%d' % (x + a, x + b) for a, b in rr)))
    print('cols (x: y from..to):')
    for c in range(sub.shape[1]):
        rr = runs(sub[:, c], minlen)
        if rr:
            print('  %3d: %s' % (x + c, '  '.join('%d..%d' % (y + a, y + b) for a, b in rr)))


if __name__ == '__main__':
    main()
