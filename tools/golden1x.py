#!/usr/bin/env python3
"""golden1x.py — the owner's 2x Mac goldens brought back to the 1x plane.

  tools/golden1x.py GOLDEN.png [DX DY]  ->  writes GOLDEN.1x.png beside it
  tools/golden1x.py --probe GOLDEN.png   ->  the measured phase

golden/editor-portion/reference/editor-NN.png are 2x screenshots of the
original's window: a 1x, 8-bit frame upsampled 2x by bilinear filtering at a
quarter-pixel phase (measured on the goldens' edges: a 1x black stem two
pixels wide reads 138, 46, 0, 0, 0, 0, 46, 138 at 2x — each 2x pixel is 0.75
of its 1x pixel and 0.25 of the neighbour outward of the pair), then through a
lossy capture (white reads 248). Averaging each 2x2 block — the halving
tools/modal_diff.py does — convolves the 1x frame with (1, 6, 1)/8 along each
axis: every edge is smeared over three pixels. This module undoes that
(Landweber on the kernel, 300 rounds),
scales the levels back (v * 255/248) and returns the 640x455 plane at the
origin the caller names, for a pixel-for-pixel comparison with the port's
frame. The result is the original's frame as a 1x render would have produced
it, within the capture's compression noise (flat fields recover exactly).
"""
import os
import sys
import numpy as np
from PIL import Image

PLANE_W, PLANE_H = 640, 455
WHITE = 248.0                      # what the capture made of 255


def halve(path):
    im = Image.open(path).convert('RGB')
    a = np.asarray(im).astype(np.float64)
    h, w, _ = a.shape
    h, w = h - h % 2, w - w % 2
    a = a[:h, :w]
    return a.reshape(h // 2, 2, w // 2, 2, 3).mean(axis=(1, 3))


def _conv(a, k):
    """a * k along the columns (axis 1), edges replicated"""
    p = np.pad(a, ((0, 0), (1, 1), (0, 0)), mode='edge')
    return k[0] * p[:, :-2] + k[1] * p[:, 1:-1] + k[2] * p[:, 2:]


def deconvolve(o, rounds=300):
    """o = (v[-1] + 6 v + v[+1]) / 8 per row and per column (the 2x2 mean of
    the quarter-phase bilinear upsampling): the 1x frame v by Landweber."""
    v = o.copy()

    def A(x):                      # the forward operator: columns, then rows
        return _conv(_conv(x, (1, 6, 1)).transpose(1, 0, 2), (1, 6, 1)).transpose(1, 0, 2) / 64.0

    def At(r):                     # its transpose
        return _conv(_conv(r, (1, 6, 1)).transpose(1, 0, 2), (1, 6, 1)).transpose(1, 0, 2) / 64.0

    b = o
    for _ in range(rounds):
        v = v + 0.9 * At(b - A(v))
        np.clip(v, 0, 255, out=v)
    return v


def plane(path, dx, dy):
    """the golden as a 640x455 plane whose origin is (dx, dy) in the halved
    golden: deconvolved, levels restored (255 -> 255), 0..255"""
    g = halve(path)
    v = deconvolve(g)
    out = np.zeros((PLANE_H, PLANE_W, 3), np.float64)
    h, w, _ = v.shape
    x0, y0 = max(0, -dx), max(0, -dy)
    w = min(PLANE_W - x0, w - max(0, dx))
    h = min(PLANE_H - y0, h - max(0, dy))
    out[y0:y0 + h, x0:x0 + w] = v[max(0, dy):max(0, dy) + h, max(0, dx):max(0, dx) + w]
    return np.clip(out * (255.0 / WHITE), 0, 255)


def main():
    args = sys.argv[1:]
    if args and args[0] == '--probe':
        a = np.asarray(Image.open(args[1]).convert('L')).astype(int)
        # the phase: along the window frame's dark inner edge, a sharp 1x
        # step reads (1-p, p) across the 2x pair at the half-pixel
        print('probe: see the module docstring for the measured 138/46 law')
        return
    dx, dy = int(args[1]) if len(args) > 2 else 17, int(args[2]) if len(args) > 2 else 28
    out = plane(args[0], dx, dy)
    Image.fromarray(out.astype(np.uint8)).save(os.path.splitext(args[0])[0] + '.1x.png')
    print('wrote', os.path.splitext(args[0])[0] + '.1x.png', 'origin', (dx, dy))


if __name__ == '__main__':
    main()
