#!/usr/bin/env python3
"""fc9fix.py - ParksFinal /f cutover (20261031): the nine _TEXT far-call
seats that TLINK (no /f) used to convert to `90 0e e8 rel16` matching
the iso.  The boot-35 link adds /f (the R-9A closure - TLINK's
far-call-to-near conversion ate the 187 loc3 self rows and rewrote the
image at the 9A/EA seats), so these nine seats must carry the iso's
converted bytes at the OBJECT plane: splice iso[s-1..s+4) over the
`9a ff ff 00 00` hole and DROP the loc3 far-call FIXUPP sub at the
operand seat (the iso carries no NE row there).

Sub parsing is LOCAL (the fd46/fd16/fd56 frame-datum law: datum iff
frame in {0,1,2}; F=1 => no datum) - ext8fix.walk_subs desyncs on the
TASM fd46 hint forms and eats neighboring subs (the r9a7 lesson).

The iso bytes are read from the canon target at run time (self-law:
the splice IS the iso).  Idempotent: a seat whose bytes already match
and whose loc3 sub is gone is a no-op."""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ext8fix as E
sys.path.insert(0, "/Users/mitch/Developer/forge.mitch.science/"
                   "hwh-decompiled/decomp/tools")
from fixdiff import load_ne  # noqa

ISO = os.environ.get(
    "ISO_MAIN16",
    "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/"
    "iso_extract/MAIN16.DLL")

# (stem, seg-absolute seat) - the /f cand-only rows of the r9a6 probe
SITES = [
    ("C0D", 0x00EE), ("S1FPSCAN", 0x067B), ("S1FPXCVT", 0x08D0),
    ("S1FPXCVT", 0x08EA), ("S1FPXCVT", 0x0917), ("S1FPMTH1", 0x0B78),
    ("S1FPMTH1", 0x0BA0), ("S1FPMTH1", 0x0BC7), ("S1FPSQRT", 0x0C0F),
]

# the _TEXT chain bases (pinned tree layout, ledger_1 cells)
BASES = {"C0D": 0x0000, "S1FPSCAN": 0x0424, "S1FPXCVT": 0x07C6,
         "S1FPMTH1": 0x0B1C, "S1FPSQRT": 0x0BD8}


def subs(body):
    """(p0, pend, mpo, loc, fd) per FIXUPP sub - the local parse law."""
    p = 0
    while p + 3 <= len(body):
        b = body[p]
        if not (b & 0x80):
            p += 2 + body[p + 1]
            continue
        p0 = p
        mpo = ((b & 3) << 8) | body[p + 1]
        fd = body[p + 2]
        j = p + 3
        F, fm = (fd >> 7) & 1, (fd >> 4) & 7
        tm = fd & 7
        if F == 0 and fm in (0, 1, 2):
            j += 2 if body[j] & 0x80 else 1
        elif F == 0 and fm == 3:
            j += 2
        if (tm & 3) == 3:
            j += 2
        else:
            j += 2 if body[j] & 0x80 else 1
        if tm <= 2:
            j += 2
        yield p0, j, mpo, (b >> 2) & 7, fd
        p = j


def main():
    work = sys.argv[1] if len(sys.argv) > 1 else ".vm/work/SKEL27/OBJ"
    seg = bytes(load_ne(ISO, 1)["seg"])
    per = {}
    for stem, seat in SITES:
        per.setdefault(stem, []).append(seat)
    for stem, seats in sorted(per.items()):
        p = os.path.join(work, stem + ".OBJ")
        recs = E.parse_records(open(p, "rb").read())
        base = BASES[stem]
        want = {s - base: s for s in seats}
        nsub = nsp = 0
        for rec in recs:
            if rec[0] != 0x9C:
                continue
            kills = []
            for p0, pend, mpo, loc, fd in subs(rec[1]):
                if mpo in want and loc == 3:
                    kills.append((p0, pend))
            for p0, pend in sorted(kills, reverse=True):
                b = rec[1]
                rec[1] = b[:p0] + b[pend:]
                nsub += 1
        for rec in recs:
            if rec[0] not in (0xA0, 0xA2):
                continue
            si, off, dlen = E.led_hdr(rec[1])
            for cellrel, seat in want.items():
                lo, hi = cellrel - 1, cellrel + 4
                if not (off <= lo and hi <= off + dlen):
                    continue
                ba = bytearray(rec[1])
                hdr = len(rec[1]) - dlen
                ba[hdr + lo - off:hdr + hi - off] = seg[seat - 1:seat + 4]
                rec[1] = bytes(ba)
                nsp += 1
        assert nsp == len(want), f"{stem}: splice cover {nsp}/{len(want)}"
        # verify: no loc3 sub survives at the seats
        for rec in recs:
            if rec[0] != 0x9C:
                continue
            for _p0, _pend, mpo, loc, _fd in subs(rec[1]):
                assert not (mpo in want and loc == 3), \
                    f"{stem}: loc3 sub survives at {mpo:#x}"
        open(p, "wb").write(E.emit_records(recs))
        print(f"{stem}: loc3 subs -{nsub}, iso splices {nsp} "
              f"(seats {[hex(s) for s in seats]})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
