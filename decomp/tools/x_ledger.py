#!/usr/bin/env python3
"""x_ledger.py - the X-plane per-segment fixup-record ledger (043 §1 gate).

Replaces the /tmp/xplan/ledger*.py throwaways (evicted 2026-10-28): the
per-boot X gate = per-segment record counts + table bytes + the
tonly/conly/shared/form site classes for segs 1..N, built-vs-target.

Decode law (043 §1): the NE fixup-table entry = 8 B
[f1][f2][soff:2][tgtA:2][tgtB:2]; st = f1&7, alg = f2&3, add = f2&4.
table bytes = 2 + 8*recs after each segment image.

Usage:
  python3 decomp/tools/x_ledger.py TARGET.EXE CAND.EXE [--seg-lo N] [--seg-hi N]

Prints one row per segment: trec crec drec dbyte tonly conly shrd form,
then the 2..N-1 totals (the X rows: drec = the +2,232-class, dbyte the
+21,176-class) and, for the final-parity lens, the K-law sector map
(sector_{i+1} = ceil((sector_i*512 + len_i + 2 + 8*recs_i)/512), body
start sector 5) on BOTH sides with the boundary-equality verdict.

Exit 0 always (a gate DATA tool; the CEO readouts pin the verdicts).
"""
import struct
import sys


def segments(path):
    """[(ord, flags, seglen, recs[(raw, soff, tA, tB)])] by ordinal."""
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE", f"{path}: not NE"
    shift = 1 << (d[ne + 0x32] or 9)
    nseg = struct.unpack_from("<H", d, ne + 0x1C)[0]
    segtab = ne + struct.unpack_from("<H", d, ne + 0x22)[0]
    out = []
    for i in range(nseg):
        sfo, slen = struct.unpack_from("<HH", d, segtab + i * 8)
        flags = struct.unpack_from("<H", d, segtab + i * 8 + 6)[0]
        recs = []
        if sfo:
            e = sfo * shift + slen
            cnt = struct.unpack_from("<H", d, e)[0]
            for j in range(cnt):
                raw = d[e + 2 + j * 8: e + 10 + j * 8]
                _, _, soff, tA, tB = struct.unpack_from("<BBHHH", raw, 0)
                recs.append((raw, soff, tA, tB))
            out.append((i + 1, flags, slen, recs))
        else:
            out.append((i + 1, flags, 0, recs))
    return out, d, ne, shift, segtab, nseg


def klaw(d, shift, segtab, nseg, rec_counts):
    """Target-map law: sectors from lens+tables; returns (measured, pred)."""
    secs = []
    for i in range(nseg):
        sfo, _ = struct.unpack_from("<HH", d, segtab + i * 8)
        secs.append(sfo)
    pred = []
    cur = min(s for s in secs if s)
    for i in range(nseg):
        pred.append(cur)
        _, slen = struct.unpack_from("<HH", d, segtab + i * 8)
        end = cur * shift + slen + 2 + 8 * rec_counts.get(i + 1, 0)
        cur = (end + shift - 1) // shift
    return secs, pred


def main(argv):
    tgt, cand = argv[1], argv[2]
    lo, hi = 1, 10 ** 9
    if "--seg-lo" in argv:
        lo = int(argv[argv.index("--seg-lo") + 1])
    if "--seg-hi" in argv:
        hi = int(argv[argv.index("--seg-hi") + 1])
    T, td, tne, tshift, tsegtab, tnseg = segments(tgt)
    C, cd, cne, cshift, csegtab, cnseg = segments(cand)
    assert len(T) == len(C), f"segment counts differ {len(T)} v {len(C)}"
    print(f"# X ledger  target={tgt}  cand={cand}")
    print("# seg trec crec drec dbyte tonly conly shrd form")
    tot = dict(drec=0, dbyte=0, form=0, tonly=0, conly=0)
    for (o1, fl, sl, tr), (o2, _, _, cr) in zip(T, C):
        if not (lo <= o1 <= hi):
            continue
        tmap = {r[1]: r[0] for r in tr}
        cmap = {r[1]: r[0] for r in cr}
        tonly = sum(1 for s in tmap if s not in cmap)
        conly = sum(1 for s in cmap if s not in tmap)
        shrd = [s for s in tmap if s in cmap]
        form = sum(1 for s in shrd if tmap[s] != cmap[s])
        drec = len(tr) - len(cr)
        dbyte = (2 + 8 * len(tr)) - (2 + 8 * len(cr))
        if not (o1 == 1 or o1 == len(T)):
            tot["drec"] += drec
            tot["dbyte"] += dbyte
            tot["form"] += form
            tot["tonly"] += tonly
            tot["conly"] += conly
        eq = "EQ" if len(tr) == len(cr) and form == 0 and tonly == 0 else "  "
        print(f"  {o1:3d} {len(tr):5d} {len(cr):5d} {drec:+5d} {dbyte:+7d} "
              f"{tonly:5d} {conly:5d} {len(shrd):5d} {form:5d}  {eq}")
    print(f"# segs {lo}..{hi} (interior) TOTAL drec {tot['drec']:+d} "
          f"dbyte {tot['dbyte']:+d} tonly {tot['tonly']} conly {tot['conly']} "
          f"form {tot['form']}")
    for side, (segs, d, ne, sh, st, ns) in (
            ("target", (T, td, tne, tshift, tsegtab, tnseg)),
            ("cand", (C, cd, cne, cshift, csegtab, cnseg))):
        rc = {o: len(r) for o, _, _, r in segs}
        secs, pred = klaw(d, sh, st, ns, rc)
        breaks = [i + 1 for i, (a, b) in enumerate(zip(secs, pred))
                  if a and a != b]
        print(f"# K law {side}: predicted == measured? "
              f"{'YES' if not breaks else 'breaks at segs ' + str(breaks)}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
