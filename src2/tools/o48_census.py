#!/usr/bin/env python3
"""o48_census.py — MAIN16 ord-48 (gid 0x1178, 7,666 B) census + FP gate.

Ticket 004-ord48 (org run 20261023-1902).  The segment's own mini-
manifest, in the seg1-spine-manifest method: NE walk (fixdiff.py
conventions), full fixup census (the 20 alg3 WIN87EM FP_PATCH records +
all other records), the CWL/MATHWL member byte-gate for the two FP
spans, and the decomp/MAP anchor cross-check.

Subcommands:
  image                 extract ord-48 image -> O48 extract file (+ md5)
  recs [--json OUT]     full fixup census + the 20 alg3 site table
  libgate               byte-gate the two FP spans vs MATHWL.LIB+CWL.LIB
  inbound               which other ordinals carry fixups targeting 48

All numbers are re-derived from the pinned target iso_extract/MAIN16.DLL.
"""
import json
import struct
import sys
from collections import Counter, defaultdict

sys.path.insert(0, "/".join(__file__.split("/")[:-1]))
from fixdiff import load_ne  # the house NE conventions (SS6)
import s1fp_census as fp

TARGET = "iso_extract/MAIN16.DLL"
ORD = 48
GID = 0x1178
LEN = 7666
# the two -f-compiled spans (p1-roll7 §0.2: 3 sites + 17 sites)
FP_SPANS = [(0x02B5, 0x0308, "fn3-continuation (3 sites)"),
            (0x0624, 0x080E, "fn9 tween fpu14 (17 sites)")]
ALG3_EXPECT = 20


def alg3_rows(recs, seg):
    rows = []
    for r in recs:
        if r["stn"] == 5 and r["alg"] == 3 and r["add"]:
            off = r["soff"]
            ctx = seg[max(0, off - 2):off + 4]
            rows.append({"idx": r["idx"], "soff": off, "t1": r["t1"],
                         "bytes": ctx.hex(" "),
                         "shape": {4: "fwait+ES:", 5: "fwait+ESC",
                                   6: "nop+fwait"}.get(r["t1"], "?")})
    return rows


def classify(recs):
    c = Counter()
    for r in recs:
        if r["stn"] == 5 and r["alg"] == 3 and r["add"]:
            c["alg3 FP_PATCH (WIN87EM class)"] += 1
        elif r["alg"]:  # real import (modref/ordinal)
            c["import"] += 1
        else:
            c[f"internal st{r['stn']}{' add' if r['add'] else ''}"] += 1
    return c


def out_hist(recs):
    h = Counter()
    for r in recs:
        if r["stn"] == 5 and r["alg"] == 3 and r["add"]:
            h["alg3"] += 1
        elif r["alg"]:
            h[f"modref{r['t1']}"] += 1
        else:
            h[f"seg{r['t1']}"] += 1
    return h


def cmd_image(argv):
    ne = load_ne(TARGET, ORD)
    seg = ne["seg"]
    assert len(seg) == LEN, f"len {len(seg)} != {LEN}"
    out = "/tmp/o48/O48_ord48.bin"
    with open(out, "wb") as f:
        f.write(seg)
    import hashlib
    print(f"ord-48 gid 0x{GID:04x} len {LEN} md5 {hashlib.md5(seg).hexdigest()}")
    print(f"fixups {len(ne['recs'])} -> {out}")
    return 0


def cmd_recs(argv):
    ne = load_ne(TARGET, ORD)
    seg, recs = ne["seg"], ne["recs"]
    print(f"ord-48 len {len(seg)} records {len(recs)}")
    print("\n-- record-class census")
    for k, v in sorted(classify(recs).items()):
        print(f"   {v:4d}  {k}")
    rows = alg3_rows(recs, seg)
    print(f"\n-- the {len(rows)} alg3 FP_PATCH sites (st=5 f2=0x07 additive)")
    for r in rows:
        print(f"   idx {r['idx']:3d}  soff 0x{r['soff']:04x}  t1={r['t1']} "
              f"{r['shape']:10s} ctx[{r['bytes']}]")
    print("\n-- outbound target histogram (TLINK emission order preserved "
          "in recs[])")
    for k, v in sorted(out_hist(recs).items(), key=lambda kv: -kv[1]):
        print(f"   {v:4d}  -> {k}")
    if "--json" in argv:
        out = argv[argv.index("--json") + 1]
        with open(out, "w") as f:
            json.dump({"len": len(seg), "nrecs": len(recs),
                       "classes": dict(classify(recs)),
                       "alg3": rows,
                       "hist": dict(out_hist(recs)),
                       "recs": recs}, f, indent=1)
        print(f"\njson -> {out}")
    ok = len(rows) == ALG3_EXPECT
    print(f"\nGATE alg3 == {ALG3_EXPECT}: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


def _member_images(libpath):
    out = []
    for m in fp.census_lib(libpath):
        name = m["theadr"]
        for si, img in m["segs"].items():
            nm = m["segmeta"].get(si, ("?", "?"))[0]
            out.append((name, nm, bytes(img)))
    return out


def cmd_libgate(argv):
    spans = FP_SPANS
    ne = load_ne(TARGET, ORD)
    seg = ne["seg"]
    hits = []
    libs = [".vm/win31/Win/BORLAND/LIB/MATHWL.LIB",
            ".vm/win31/Win/BORLAND/LIB/CWL.LIB"]
    for lib in libs:
        for name, segname, img in _member_images(lib):
            for lo, hi, tag in spans:
                pat = seg[lo:hi]
                if pat in img:
                    at = img.index(pat)
                    hits.append((lib.split("/")[-1], name, segname, tag,
                                 len(img), at))
    if hits:
        for h in hits:
            print(f"   MATCH {h[3]}  <- {h[0]}:{h[1]} seg={h[2]} "
                  f"({h[4]} B, at {h[5]})")
    else:
        print("   no CWL/MATHWL member byte-matches either FP span "
              "(exact-match scan)")
    return 0


def cmd_inbound(argv):
    """Which other ordinals carry fixups targeting seg 48 (internal)."""
    per = {}
    for o in range(1, 58):
        try:
            ne = load_ne(TARGET, o)
        except Exception:
            continue
        n = sum(1 for r in ne["recs"]
                if not r["alg"] and r["t1"] == ORD
                and not (r["stn"] == 5 and r["alg"] == 3))
        if n:
            per[o] = n
    print("-- inbound internal fixups targeting seg 48, by source ord:")
    for o, n in sorted(per.items()):
        print(f"   ord {o:2d}: {n}")
    print(f"   total {sum(per.values())}")
    return 0


def main(argv):
    if not argv or argv[0] == "recs":
        return cmd_recs([a for a in argv[1:]])
    if argv[0] == "image":
        return cmd_image(argv[1:])
    if argv[0] == "libgate":
        return cmd_libgate(argv[1:])
    if argv[0] == "inbound":
        return cmd_inbound(argv[1:])
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
