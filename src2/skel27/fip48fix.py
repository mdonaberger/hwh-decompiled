#!/usr/bin/env python3
"""fip48fix.py - ParksFinal (20261031): clone the 13 iso-side WIN87EM
FP_PATCH import hints into O48TW9N.OBJ at the ISO seats.

The O48TW9N BCC codegen emits 17 fd46 loc1 import-hint subs at cand
seats 0x69b..0x70c; the iso table carries the same imports at
0x695..0x6fa (the cand seats ride the module's +0x12/+0x6 codegen
shift - the TU48 NO-LEVER permanent).  4 pair seat-for-seat (equal);
13 are iso-only.  This tool injects an fd46 clone at each iso seat
with the twin's EXTDEF (t1 -> ext map measured on the cand3 link:
t1 4 -> FIERQQ(6), t1 5 -> FIDRQQ(4), t1 6 -> FIWRQQ(5)) so the NE
table renders the import rows at the iso seats with the iso form
(05,03,modref,ord).  Idempotent: a seat that already carries an fd46
sub is skipped."""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ext8fix as E

CELL = "O48TW9N"
BASE = 0x624          # SEG48C chain base of the O48TW9N piece

# (iso seat, EXTDEF idx) - the 13 unpaired iso rows, cand3 pairing
SITES = [
    (0x695, 4), (0x699, 4), (0x69D, 5), (0x6AE, 4), (0x6B2, 4),
    (0x6B6, 4), (0x6CC, 4), (0x6D0, 5), (0x6DD, 6), (0x6E2, 5),
    (0x6E7, 6), (0x6F6, 4), (0x6FA, 4),
]


def main():
    work = sys.argv[1] if len(sys.argv) > 1 else ".vm/work/SKEL27/OBJ"
    p = os.path.join(work, CELL + ".OBJ")
    recs = E.parse_records(open(p, "rb").read())
    have = set()
    for rec in recs:
        if rec[0] != 0x9C:
            continue
        q = 0
        while q + 3 <= len(rec[1]):
            b = rec[1][q]
            if not (b & 0x80):
                q += 2 + rec[1][q + 1]
                continue
            mpo = ((b & 3) << 8) | rec[1][q + 1]
            fd = rec[1][q + 2]
            if fd == 0x46:
                have.add(mpo)
            q += 3          # fd46: no frame datum, 1-B ext idx, no disp
            q += 2 if rec[1][q] & 0x80 else 1
    add = [(s - BASE, e) for s, e in SITES if (s - BASE) not in have]
    if not add:
        print(f"{CELL}: fd46 clones already present (0 new) - idempotent")
        return 0
    subs = bytearray()
    for cellrel, ext in sorted(add):
        hi = (cellrel >> 8) & 3
        subs += bytes([0xC4 | hi, cellrel & 0xFF, 0x46, ext])
    ins = next(k for k, (t, _b) in enumerate(recs) if t == 0x9C)
    recs[ins:ins] = [[0x9C, bytes(subs)]]
    open(p, "wb").write(E.emit_records(recs))
    print(f"{CELL}: fd46 clones +{len(add)} at cellrels "
          f"{[hex(c) for c, _ in add]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
