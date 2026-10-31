#!/usr/bin/env python3
"""seg_cmp.py — fixup-aware positional byte diff of one NE segment between
two files. Both sides' load-time fixup operand bytes are wildcarded (they
are loader-supplied, not linker-deterministic). Reports matched bytes over
the common length, the divergent ranges, and first-diff context.

Usage: seg_cmp.py FILE_A FILE_B ORD [--log PATH]
"""
import struct, sys, argparse

NE_SPAN = {0: 1, 1: 2, 2: 2, 3: 4}


def seg_and_fixups(path, ordinal):
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE", f"{path}: not NE"
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    shift = 1 << (d[ne + 0x32] or 9)
    assert ordinal <= cseg
    sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (ordinal - 1) * 8)
    soff = sfo * shift
    data = d[soff:soff + slen]
    e = soff + slen
    cnt = struct.unpack_from("<H", d, e)[0]
    recs = []
    for j in range(cnt):
        r = d[e + 2 + j * 8:e + 2 + j * 8 + 8]
        if len(r) < 8:
            break
        off = struct.unpack_from("<H", r, 2)[0]
        span = NE_SPAN.get(r[0] & 3, 2)
        if off + span <= slen:
            recs.append((off, span))
    return data, recs


def mask_of(data, recs):
    m = bytearray(len(data))
    for off, span in recs:
        for k in range(off, min(off + span, len(data))):
            m[k] = 1
    return m


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("file_a")
    ap.add_argument("file_b")
    ap.add_argument("ordinal", type=int)
    ap.add_argument("--log")
    a = ap.parse_args()

    da, fa = seg_and_fixups(a.file_a, a.ordinal)
    db_, fb = seg_and_fixups(a.file_b, a.ordinal)
    ma, mb = mask_of(da, fa), mask_of(db_, fb)
    n = min(len(da), len(db_))
    print(f"A {a.file_a} seg{a.ordinal}: {len(da)}B, {len(fa)} fixups")
    print(f"B {a.file_b} seg{a.ordinal}: {len(db_)}B, {len(fb)} fixups")
    print(f"common length: {n}B (A-tail {len(da)-n}B, B-tail {len(db_)-n}B)")
    same = diff = wild = 0
    div_ranges = []
    cur = None
    for i in range(n):
        if ma[i] or mb[i]:
            wild += 1
            if cur:
                div_ranges.append(cur)
                cur = None
            continue
        if da[i] == db_[i]:
            same += 1
            if cur:
                div_ranges.append(cur)
                cur = None
        else:
            diff += 1
            if cur and cur[1] == i:
                cur = (cur[0], i + 1)
            else:
                cur = (i, i + 1)
    if cur:
        div_ranges.append(cur)
    total = n - wild
    print(f"non-fixup bytes: {total}; byte-equal: {same} ({100*same/max(total,1):.1f}% "
          f"of non-fixup; {100*same/n:.1f}% of segment); differ: {diff}; "
          f"fixup-masked: {wild}")
    print(f"divergent ranges: {len(div_ranges)}")
    for s, e in sorted(div_ranges, key=lambda r: -(r[1]-r[0]))[:25]:
        print(f"  0x{s:04x}-0x{e:04x} ({e-s}B)  A {da[s:min(s+8,e)].hex()}  "
              f"B {db_[s:min(s+8,e)].hex()}")
    if div_ranges:
        s = min(r[0] for r in div_ranges)
        print(f"first divergence at 0x{s:04x}")
        lo = max(0, s - 8)
        print(f"  A[{lo:04x}:{s+16:04x}] {da[lo:s+16].hex()}")
        print(f"  B[{lo:04x}:{s+16:04x}] {db_[lo:s+16].hex()}")
    if a.log:
        with open(a.log, "w") as f:
            f.write("\n".join([f"seg_cmp {a.file_a} vs {a.file_b} seg{a.ordinal}",
                               f"A={len(da)}B B={len(db_)}B common={n}"] +
                              [l for l in [f"non-fixup={total} equal={same} "
                                           f"({100*same/max(total,1):.2f}%) differ={diff} wild={wild}"]] +
                              [f"  0x{s:04x}-0x{e:04x} ({e-s}B)" for s, e in div_ranges]) + "\n")


if __name__ == "__main__":
    main()
