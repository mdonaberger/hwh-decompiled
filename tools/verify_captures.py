#!/usr/bin/env python3
"""Pixel-exact capture verification (PLAN §4 Stage 1).

Recomputes the expected RGB frame per tick from the same deterministic
pattern + palette the C side uses, and asserts EVERY pixel of EVERY captured
tNNNNN.png matches it exactly. This catches flips, channel swaps, row-stride
errors, 639-vs-640 scaling, LUT misindexing — anything the presenter or
capture seam could get wrong. Exit 0 only on a perfect match.
"""
import glob
import os
import sys

from PIL import Image

W, H = 640, 455
BAR_W = 16


def expected_rgb(t, x, y):
    v = ((x // 4 + y // 4) & 0xFF)
    bar_x = (t * 8) % (W + BAR_W) - BAR_W
    if bar_x <= x < bar_x + BAR_W:
        v = 0xFF
    # palette: B=i, G=i//2, R=255-i
    return (255 - v, v // 2, v)


def main(capture_dir, expected_frames):
    files = sorted(glob.glob(os.path.join(capture_dir, "t?????.png")))
    want = [os.path.join(capture_dir, "t%05d.png" % t)
            for t in range(expected_frames)]
    if files != want:
        sys.exit("FAIL: capture set mismatch (got %d files, want %d named "
                 "t00000..t%05d)" % (len(files), expected_frames,
                                     expected_frames - 1))
    bad = 0
    for t, f in enumerate(want):
        im = Image.open(f).convert("RGB")
        if im.size != (W, H):
            sys.exit("FAIL: %s is %s, want (640, 455)" % (f, im.size))
        px = im.load()
        for y in range(H):
            for x in range(W):
                e = expected_rgb(t, x, y)
                g = px[x, y]
                if g != e:
                    bad += 1
                    if bad <= 5:
                        print("  MISMATCH %s (%d,%d): got %s want %s"
                              % (f, x, y, g, e))
    if bad:
        sys.exit("FAIL: %d mismatched pixels across %d frames" % (bad, len(want)))
    print("PIXEL-EXACT: %d frames x %d px, 0 mismatches" % (len(want), W * H))


if __name__ == "__main__":
    cap = sys.argv[1] if len(sys.argv) > 1 else "recomp/build/cap"
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 30
    main(cap, n)
