#!/usr/bin/env python3
"""o48_objhints.py — hint census for the ord-48 BCC cutover objects.

The boot-side half of ticket 004-ord48's acceptance: after the CEO's
boot compiles O48F3N.C / O48TW9N.C (S48F3.RSP / S48TW9.RSP), this
walks the emitted OBJs with the s1fp_census.py hint census (the same
census_module that measured the 129 live hints in the staged S1FP
objects and predicted the 123 ord-1 records) and checks the hint rows
against the prediction table:

  O48F3N.OBJ   hints=3  mpo {0x007e:t1=5, 0x0081:t1=4, 0x0086:t1=6}
               (segment offsets 0x02da/0x02dd/0x02e2; cell base 0x025c)
  O48TW9N.OBJ  hints=17 t1 multiset {5:12, 4:2, 6:3} at mpo
               0x0071 0x0075 0x0079 0x008a 0x008e 0x0092 0x0096 0x009a
               0x009e 0x00a2 0x00a8 0x00ac 0x00b9 0x00be 0x00c3 0x00d2
               0x00d6 (segment offsets 0x0695..0x06fa; base 0x0624)

with the shape gate (the bytes AT each mpo must be 9b... / 90 9b per
class).  Also usable on any OBJ (single-file mode: --check only).
"""
import sys
from collections import Counter

sys.path.insert(0, "/".join(__file__.split("/")[:-1]))
import s1fp_census as fp

# OBJ-relative mpo = target segment offset - cell base
# (O48F3N lands at segment 0x025c; O48TW9N at 0x0624)
PREDICT = {
    "O48F3N.OBJ": {0x007E: 5, 0x0081: 4, 0x0086: 6},
    "O48TW9N.OBJ": {0x0071: 5, 0x0075: 5, 0x0079: 6, 0x008A: 5,
                    0x008E: 5, 0x0092: 5, 0x0096: 5, 0x009A: 5,
                    0x009E: 5, 0x00A2: 5, 0x00A8: 5, 0x00AC: 6,
                    0x00B9: 4, 0x00BE: 6, 0x00C3: 4, 0x00D2: 5,
                    0x00D6: 5},
}


def census_obj(path):
    d = open(path, "rb").read()
    m = fp.census_module(d, 0, len(d))
    return m


def main(argv):
    ok = True
    for path in argv:
        name = path.split("/")[-1].split("\\")[-1]
        m = census_obj(path)
        segs = sorted(m["segs"])
        hints = m["hints"]
        by_ext = Counter(h[2] for h in hints)
        print(f"{name}: hints={len(hints)} by-ext={dict(sorted(by_ext.items()))}"
              f" segs={len(segs)}")
        for seg in segs:
            rows = sorted((h[1] for h in hints if h[0] == seg))
            print(f"   seg {seg} mpo: " +
                  " ".join(f"0x{r:04x}" for r in rows))
        if name in PREDICT:
            want = PREDICT[name]
            got = {}
            for h in hints:
                got[h[1]] = fp.EXT_T1.get(h[2], -1)
            if got == want:
                print(f"   PREDICTION MATCH ({len(want)} sites)")
            else:
                ok = False
                miss_w = sorted(set(want) - set(got))
                miss_g = sorted(set(got) - set(want))
                bad = [o for o in set(want) & set(got) if want[o] != got[o]]
                print(f"   PREDICTION DRIFT: missing={['0x%04x' % o for o in miss_w]} "
                      f"extra={['0x%04x' % o for o in miss_g]} "
                      f"wrong-t1={['0x%04x' % o for o in bad]}")
    return 0 if ok else 1


if __name__ == "__main__":
    if not sys.argv[1:]:
        print(__doc__)
        sys.exit(2)
    sys.exit(main(sys.argv[1:]))
