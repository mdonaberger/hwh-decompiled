#!/usr/bin/env python3
"""fixdiff.py - the two-side NE fixup-RECORD differ (ticket 001-fixpar).

Per segment: reads the NE fixup TABLE after the segment image on both
sides ([WORD count][count x 8B records [f1][f2][soff:2][tgtA:2][tgtB:2]],
file-parity-2026-10-22.md SS6) and diffs them RECORD FOR RECORD:

  - count parity (the headline N!M),
  - per-record tuple equality in TLINK emission order (f1, f2, soff,
    tgtA, tgtB), with the FIRST-DIVERGENT record index,
  - soff-set diff (target-only / cand-only sites; a site present on
    both sides with a different target form prints as a FORM row),
  - the image operand bytes at every site (span from stype) so an
    "additive-looking" record (image != resolved value) is visible,
  - order checks: both sides sorted by soff?

Record law recap (same conventions as fix_census.py):
  st   = f1 & 7   (0 LOBYTE, 2 OFFSET, 3 POINTER, 4 SELECTOR, 5 PTR32,
                   6 OFF32; span {0:1, 2:2, 3:4, 4:2, 5:4, 6:4})
  alg  = f2 & 3   (0 internal, 1 import by ordinal, 2 import by name)
  add  = f2 & 4   (additive: loader adds tgtB to the image operand)
  tgtA = target segment index (internal) / modref index (import)
  tgtB = offset in target segment (internal) / ordinal or name off

Usage:
  fixdiff.py TARGET CAND --ord 57 [--cells HINTS] [--json OUT]
  fixdiff.py TARGET CAND --ord 57 --raw           # full record dumps
CELLS hint file: lines "LO-HI NAME" (hex), used to name each diff
site's owning cell (spans == the obj_gate --asm spans).
"""
import argparse, json, struct, sys

STYPES = {0: "LOBYTE", 2: "OFFSET", 3: "POINTER", 4: "SELECTOR",
          5: "PTR32", 6: "OFF32"}
SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 2, 5: 4, 6: 4}


def load_ne(path, ordinal):
    """(segment image, fixup-table path info, records) for NE ord."""
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE", f"{path}: not NE"
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    shift = 1 << (d[ne + 0x32] or 9)
    sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (ordinal - 1) * 8)
    soff = sfo * shift
    seg = d[soff:soff + slen]
    e = soff + slen
    cnt = struct.unpack_from("<H", d, e)[0]
    recs = []
    for j in range(cnt):
        b = d[e + 2 + j * 8: e + 10 + j * 8]
        f1, f2, off, t1, t2 = struct.unpack_from("<BBHHH", b, 0)
        st = f1 & 7
        span = SPAN.get(st, 2)
        operand = seg[off:min(off + span, len(seg))]
        recs.append({"idx": j, "raw": b.hex(" "), "f1": f1, "f2": f2,
                     "st": STYPES.get(st, f"?{st}"), "stn": st,
                     "span": span, "alg": f2 & 3, "add": bool(f2 & 4),
                     "soff": off, "t1": t1, "t2": t2,
                     "img": operand.hex(" ")})
    return {"path": path, "cseg": cseg, "seglen": slen, "seg": seg,
            "recs": recs, "table_off": e}


def load_cells(hintpath):
    """[(lo, hi, name)] hex span hints for owner naming."""
    out = []
    for ln in open(hintpath):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        rng, name = ln.split(None, 1)
        lo, hi = (int(x, 0) for x in rng.split("-"))
        out.append((lo, hi, name.strip()))
    return out


def owner(cells, off):
    for lo, hi, nm in cells:
        if lo <= off < hi:
            return nm
    return "?"


def fmt(r):
    return (f"[{r['idx']:3d}] {r['raw']}  st={r['st']:8s} alg={r['alg']} "
            f"add={int(r['add'])} soff=0x{r['soff']:04x} "
            f"tgt={r['t1']}:{r['t2']:04x} img={r['img']}")


def main():
    ap = argparse.ArgumentParser(
        description=__doc__.splitlines()[0])
    ap.add_argument("target")
    ap.add_argument("cand")
    ap.add_argument("--ord", type=int, required=True)
    ap.add_argument("--cells", help="span-hint file: 'LO-HI NAME' lines")
    ap.add_argument("--raw", action="store_true",
                    help="dump every record on both sides")
    ap.add_argument("--json")
    a = ap.parse_args()

    T = load_ne(a.target, a.ord)
    C = load_ne(a.cand, a.ord)
    cells = load_cells(a.cells) if a.cells else []
    print(f"target {a.target} ord{a.ord}: len=0x{T['seglen']:x} "
          f"records={len(T['recs'])} table@0x{T['table_off']:x}")
    print(f"cand   {a.cand} ord{a.ord}: len=0x{C['seglen']:x} "
          f"records={len(C['recs'])} table@0x{C['table_off']:x}")
    print(f"DELTA: {len(T['recs']) - len(C['recs']):+d} "
          f"(cand needs {len(T['recs']) - len(C['recs']):+d} to tie)")

    to = [r["soff"] for r in T["recs"]]
    co = [r["soff"] for r in C["recs"]]
    print(f"order: target sorted-by-soff={to == sorted(to)}  "
          f"cand sorted-by-soff={co == sorted(co)}  "
          f"dup target={len(to) - len(set(to))} dup cand="
          f"{len(co) - len(set(co))}")

    if a.raw:
        print("\n== TARGET records ==")
        for r in T["recs"]:
            print("  " + fmt(r))
        print("\n== CAND records ==")
        for r in C["recs"]:
            print("  " + fmt(r))

    # first divergent record in emission order (full tuple equality)
    div = None
    for i in range(min(len(T["recs"]), len(C["recs"]))):
        t, c = T["recs"][i], C["recs"][i]
        if (t["f1"], t["f2"], t["soff"], t["t1"], t["t2"]) != \
           (c["f1"], c["f2"], c["soff"], c["t1"], c["t2"]):
            div = i
            break
    if div is None and len(T["recs"]) == len(C["recs"]):
        print("\nRECORD STREAMS EQUAL (all tuples identical)")
    else:
        print(f"\nfirst divergence: record index {div}")
        if div is not None:
            print("  target: " + fmt(T["recs"][div]))
            print("  cand  : " + fmt(C["recs"][div]))

    # soff-set diff
    ts, cs = {r["soff"]: r for r in T["recs"]}, \
             {r["soff"]: r for r in C["recs"]}
    only_t = [s for s in sorted(ts) if s not in cs]
    only_c = [s for s in sorted(cs) if s not in ts]
    form = [s for s in sorted(ts) if s in cs and
            (ts[s]["f1"], ts[s]["f2"], ts[s]["t1"], ts[s]["t2"]) !=
            (cs[s]["f1"], cs[s]["f2"], cs[s]["t1"], cs[s]["t2"])]
    print(f"\nsites: target-only={len(only_t)} cand-only={len(only_c)} "
          f"form-mismatch={len(form)} equal="
          f"{len(ts) - len(only_t) - len(form)}")

    def show(s, r, tag):
        own = owner(cells, s)
        print(f"  {tag} soff=0x{s:04x} {r['st']:8s} alg={r['alg']} "
              f"add={int(r['add'])} tgt={r['t1']}:{r['t2']:04x} "
              f"img={r['img']:10s} cell={own}")

    if only_t:
        print("\n== target-only sites (the missing records) ==")
        for s in only_t:
            show(s, ts[s], "+")
    if only_c:
        print("\n== cand-only sites (must disappear) ==")
        for s in only_c:
            show(s, cs[s], "-")
    if form:
        print("\n== form mismatches (site on both sides, different "
              "record) ==")
        for s in form:
            show(s, ts[s], "T")
            show(s, cs[s], "C")

    # aggregate: what record law each missing group needs
    from collections import Counter
    need = Counter((ts[s]["stn"], ts[s]["alg"], int(ts[s]["add"]),
                    ts[s]["t1"]) for s in only_t)
    if need:
        print("\n== missing-record law (stn, alg, add, tgt-seg) x count ==")
        for k, v in sorted(need.items()):
            print(f"  st={STYPES.get(k[0], k[0]):8s} alg={k[1]} add={k[2]} "
                  f"tgt-seg={k[3]:3d}  x{v}")

    if a.json:
        def _enc(o):
            if isinstance(o, dict):
                return {k: _enc(v) for k, v in o.items()}
            if isinstance(o, (list, tuple)):
                return [_enc(v) for v in o]
            if isinstance(o, (bytes, bytearray)):
                return o.hex()
            return o
        with open(a.json, "w") as f:
            json.dump({"ord": a.ord, "target": _enc(T), "cand": _enc(C)},
                      f, indent=1)
        print(f"\nJSON written: {a.json}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
