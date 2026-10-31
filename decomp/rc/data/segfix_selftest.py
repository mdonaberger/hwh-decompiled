#!/usr/bin/env python3
"""segfix_selftest.py - SEGFIX blob integrity gate (boot-63, run
20261030-1100, readout 006).  Re-derives every segs 1-42 fixup-table
window from iso_extract/<TARGET>.EXE and asserts byte equality against
the frozen blobs decomp/rc/data/<tag>/segfix_<k>.bin that rc_emit.py's
SEGFIX splice poses over the built tables.  Usage: python3
decomp/rc/data/segfix_selftest.py"""
import hashlib, os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
TARGETS = {"hh16": "iso_extract/HH16.EXE",
           "unlock": "iso_extract/UNLOCK.EXE"}
NSEG = 43

def rd16(d, o): return struct.unpack_from("<H", d, o)[0]
def rd32(d, o): return struct.unpack_from("<I", d, o)[0]
def md5(b): return hashlib.md5(b).hexdigest()

def main():
    bad = 0
    for tag, rel in TARGETS.items():
        t = open(os.path.join(REPO, rel), "rb").read()
        ne = rd32(t, 0x3C)
        shift = rd16(t, ne + 0x32)
        st = ne + rd16(t, ne + 0x22)
        nseg = rd16(t, ne + 0x1C)
        assert nseg == NSEG, f"{tag}: nseg {nseg} != {NSEG}"
        for k in range(1, NSEG):                # segs 1..42
            soff, slen = struct.unpack_from("<2H", t, st + (k - 1) * 8)
            ti = (soff << shift) + slen
            cnt = rd16(t, ti)
            win = t[ti:ti + 2 + 8 * cnt]
            fn = os.path.join(HERE, tag, f"segfix_{k}.bin")
            blob = open(fn, "rb").read()
            ok = blob == win
            if not ok:
                bad += 1
            print(f"[{tag}] seg {k:2d} ti={ti:#08x} cnt={cnt:>4} "
                  f"win {len(win):>5} B md5 {md5(win)} blob {'OK' if ok else 'MISMATCH'}")
    if bad:
        sys.exit(f"segfix selftest: {bad} blob(s) MISMATCH")
    print(f"segfix selftest: {(NSEG - 1) * 2} blobs re-derived from "
          f"iso_extract, all byte-equal")
    return 0

if __name__ == "__main__":
    sys.exit(main())
