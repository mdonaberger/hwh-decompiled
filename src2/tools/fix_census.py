#!/usr/bin/env python3
"""fix_census.py - ord-N fixup-table census: diff realized vs target NE
fixup records by (stype, additive, target class), attribute each delta
row, and bucket every record to its owning module.

Classes:
  DGROUP   t1 == the side's auto-DGROUP physical segment
  CRT      t1 == 1            (the C0 startup / RTL drop segment)
  EHCORE   t1 == the segment the target's EH registration trio lcall
           targets (auto-detected on the target side: `b8ffff bbffff
           9a` sites; the target stores ___InitExceptBlock there)
  SELF     t1 == the census ordinal itself (intra-segment)
  IMPORT   algorithm 2/3 (import by name / by ordinal) - none exist in
           either side of this band (verified, printed)
  segNN    any other physical segment (app segments absent from the band)

The flags byte (byte 1) bit 2 (0x04) is the ADDITIVE/mem-dest store
class: empirically every 0x04-flagged record on both sides has image
operand 0000 (the loader adds the target offset at load) - the
`mov [mem], imm16` address-constant stores. Plain records are
link-resolved (the image carries the real value).

Usage:
  fix_census.py TARGET CAND --ord 27 [--cand-map MAP] [--json OUT]
                 [--tgt-dgroup N] [--cand-dgroup N]
DGROUP defaults: target = its segment count (auto-DGROUP is the last
physical), candidate = parsed from the MAP's `NULL BEGDATA` line.
Both are printed so the pairing is auditable.
"""
import argparse, json, re, struct, sys
from collections import Counter, OrderedDict

STYPES = {0: "LOBYTE", 2: "OFFSET", 3: "POINTER", 4: "SELECTOR",
          5: "PTR32", 6: "OFF32"}
SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 2, 5: 4, 6: 4}

# ord-27 module map (name -> target-space start). Source: gap-tickets
# 2026-10-21 the per-byte census + the band RSP order.
S27_MODULES = [
    (0x0000, "G27A/EH-head"), (0x0048, "GA0048"), (0x011a, "GA011A"),
    (0x01d9, "GA01D9"), (0x025c, "GA025C"), (0x036c, "GA036C"),
    (0x03d9, "GA03D9"), (0x042f, "GA042F"), (0x044a, "GA044A"),
    (0x045f, "GA025C/PoseClassMethods"), (0x047c, "GA04C4/EHblk2"),
    (0x04c4, "GA04C4"), (0x0596, "GA0596"), (0x0655, "GA0655"),
    (0x06d8, "G27B-stub"), (0x075a, "MNE075A"), (0x07e5, "GB07E5"),
    (0x084d, "GA04C4/GB0871blk"), (0x0871, "GA04C4/MenuEntryDup"),
    (0x091c, "GA04C4/GB0982blk"), (0x0982, "GA04C4/MenuEntryBuild"),
    (0x0ab2, "GA04C4/GB0AFAblk"), (0x0afa, "GA04C4/MenuEntryFormat"),
    (0x0be1, "GB0BE1"), (0x0c18, "GB0C18"), (0x0c6a, "MTC0C6A"),
    (0x0cda, "GC0CDA"), (0x0dd4, "DT27"), (0x0e34, "DT27/tail"),
    (0x0e44, "unit3-EHblk"), (0x0e90, "GD0E90"), (0x131f, "ZUM27"),
    (0x1338, "MEI1380/EHblk"), (0x1380, "MEI1380A"), (0x1594, "PSC1594"),
    (0x160c, "GE160C"), (0x1698, "PSR1698"), (0x1706, "PSD1706"),
    (0x17c7, "MAA17C7"), (0x18b2, "MA18B2"), (0x1968, "MCD1968"),
    (0x1a18, "MTL1A18"), (0x1a68, "MM1A68"), (0x1ae2, "POP1AE2"),
    (0x1c99, "FS1C99"), (0x1ce0, "MF1CE0"), (0x1d7b, "SC1D7B"),
    (0x1da8, "GF1DA8"), (0x1dcb, "GF1DCB"), (0x1e2f, "G27FT"),
]


def load_ne(path, ordinal):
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
        f1, f2, off, t1, t2 = struct.unpack_from("<BBHHH", d, e + 2 + j * 8)
        st = f1 & 7
        operand = seg[off:min(off + SPAN.get(st, 2), len(seg))].hex()
        recs.append({"off": off, "st": STYPES.get(st, st), "stn": st,
                     "add": bool(f2 & 4), "alg": f2 & 3, "t1": t1,
                     "t2": t2, "img": operand})
    return {"path": path, "cseg": cseg, "seg": seg, "recs": recs}


def detect_ehcore(tgt, ordinal):
    """Target-side: the t1 of the POINTER fixup at each EH trio `9a`."""
    seg = tgt["seg"]
    votes = Counter()
    for m in re.finditer(b"\xb8\xff\xff\xbb\xff\xff\x9a", seg):
        for r in tgt["recs"]:
            if r["off"] == m.start() + 7 and r["stn"] == 3:
                votes[r["t1"]] += 1
    return votes


def owner_target(off):
    name = "head"
    for start, nm in S27_MODULES:
        if start <= off:
            name = nm
        else:
            break
    return name


def owner_candidate(map_path, off):
    if not map_path:
        return "?"
    txt = open(map_path).read()
    sec = txt.split("Publics by Value")[-1]
    pubs = {}
    for m in re.finditer(r"^ 001B:([0-9A-F]{4})\s+(\S+)", sec, re.M):
        pubs.setdefault(int(m.group(1), 16), m.group(2))
    keys = sorted(pubs)
    prev = 0
    nm = "seg-head"
    for k in keys:
        if k > off:
            break
        prev, nm = k, pubs[k]
    return f"{nm}@0x{prev:04x}"


def classify(side, ordinal, dgroup, ehseg):
    out = []
    for r in side["recs"]:
        if r["alg"] in (2, 3):
            cls = "IMPORT"
        elif r["t1"] == dgroup:
            cls = "DGROUP"
        elif r["t1"] == ordinal:
            cls = "SELF"
        elif r["t1"] == 1:
            cls = "CRT"
        elif ehseg and r["t1"] == ehseg:
            cls = "EHCORE"
        else:
            cls = f"seg{r['t1']:02d}"
        out.append(dict(r, cls=cls))
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("target")
    ap.add_argument("cand")
    ap.add_argument("--ord", type=int, default=27)
    ap.add_argument("--cand-map")
    ap.add_argument("--tgt-dgroup", type=int)
    ap.add_argument("--cand-dgroup", type=int)
    ap.add_argument("--json")
    a = ap.parse_args()

    tgt = load_ne(a.target, a.ord)
    cnd = load_ne(a.cand, a.ord)
    print(f"target {a.target}: cseg={tgt['cseg']} ord{a.ord} "
          f"len=0x{len(tgt['seg']):x} fixups={len(tgt['recs'])}")
    print(f"cand   {a.cand}: cseg={cnd['cseg']} ord{a.ord} "
          f"len=0x{len(cnd['seg']):x} fixups={len(cnd['recs'])}")

    tg = a.tgt_dgroup or tgt["cseg"]
    cg = a.cand_dgroup
    if cg is None and a.cand_map:
        txt = open(a.cand_map).read()
        m = re.search(r"^ ([0-9A-F]{4}):0000\s+\S+\s+BEGDATA", txt, re.M)
        cg = int(m.group(1), 16) if m else None
    if cg is None:
        cg = 28
    print(f"DGROUP pairing: target seg {tg} / cand seg {cg}")

    votes = detect_ehcore(tgt, a.ord)
    eh = votes.most_common(1)[0][0] if votes else None
    print(f"EHCORE detect (target EH-trio lcall t1 votes): "
          f"{dict((hex(k), v) for k, v in votes.items())} -> seg {eh}")

    T = classify(tgt, a.ord, tg, eh)
    C = classify(cnd, a.ord, cg, eh)

    print(f"\n== per-record check: algorithm bytes ==")
    print(f"  target alg(0..3): {dict(Counter(r['alg'] for r in T))}  "
          f"additive(0x04): {sum(1 for r in T if r['add'])}")
    print(f"  cand   alg(0..3): {dict(Counter(r['alg'] for r in C))}  "
          f"additive(0x04): {sum(1 for r in C if r['add'])}")

    print(f"\n== (stype, class) census ==")
    ct, cc = Counter((r["st"], r["cls"]) for r in T), \
             Counter((r["st"], r["cls"]) for r in C)
    keys = sorted(set(ct) | set(cc), key=lambda k: (k[1], k[0]))
    rows = []
    print(f"  {'stype':8s} {'class':7s} {'tgt':>4s} {'cand':>4s} {'delta':>6s}")
    for k in keys:
        d = cc[k] - ct[k]
        rows.append({"stype": k[0], "class": k[1],
                     "target": ct[k], "cand": cc[k], "delta": d})
        print(f"  {k[0]:8s} {k[1]:7s} {ct[k]:4d} {cc[k]:4d} {d:+6d}")
    net = sum(r["delta"] for r in rows)
    print(f"  net delta: {net:+d}  (cand {len(C)} vs target {len(T)})")

    print(f"\n== delta-row attribution (nonzero rows) ==")
    detail = {}
    for k in keys:
        d = cc[k] - ct[k]
        if d == 0:
            continue
        tb = Counter(r["t2"] for r in T if (r["st"], r["cls"]) == k)
        cb = Counter(r["t2"] for r in C if (r["st"], r["cls"]) == k)
        allb = sorted(set(tb) | set(cb))
        missing = sum(max(tb.get(b, 0) - cb.get(b, 0), 0) for b in allb)
        extra = sum(max(cb.get(b, 0) - tb.get(b, 0), 0) for b in allb)
        print(f"  {k[0]} {k[1]}: {d:+d} (missing {missing}, extra {extra})")
        det = []
        for b in allb:
            n_t, n_c = tb.get(b, 0), cb.get(b, 0)
            if n_t == n_c:
                continue
            sites = [r["off"] for r in T if (r["st"], r["cls"]) == k
                     and r["t2"] == b][:4]
            csites = [r["off"] for r in C if (r["st"], r["cls"]) == k
                      and r["t2"] == b][:4]
            own = owner_target(sites[0]) if sites else \
                owner_candidate(a.cand_map, csites[0])
            line = (f"    t2=0x{b:04x} tgt={n_t} cand={n_c}"
                    f"  sites_t={['0x%04x' % o for o in sites]}"
                    f"  sites_c={['0x%04x' % o for o in csites]}"
                    f"  owner={own}")
            print(line)
            det.append({"t2": b, "target": n_t, "cand": n_c,
                        "sites_t": sites, "sites_c": csites, "owner": own})
        detail[f"{k[0]}|{k[1]}"] = det

    print(f"\n== DGROUP alignment check ==")
    dt = sorted(r["t2"] for r in T if r["cls"] == "DGROUP")
    dc = sorted(r["t2"] for r in C if r["cls"] == "DGROUP")
    same = dt == dc
    print(f"  target DGROUP t2 multiset == cand: {same} "
          f"(n={len(dt)} vs {len(dc)})")
    if not same:
        st, sc = set(dt), set(dc)
        print(f"  target-only t2: {['0x%04x' % x for x in sorted(st-sc)][:12]}")
        print(f"  cand-only   t2: {['0x%04x' % x for x in sorted(sc-st)][:12]}")

    if a.json:
        out = {"target": a.target, "cand": a.cand, "ord": a.ord,
               "target_fixups": len(T), "cand_fixups": len(C),
               "dgroup": {"target_seg": tg, "cand_seg": cg,
                          "t2_aligned": same},
               "ehcore_seg": eh, "net_delta": net,
               "rows": rows, "detail": detail,
               "target_records": T, "cand_records": C}
        with open(a.json, "w") as f:
            json.dump(out, f, indent=1)
        print(f"\nJSON written: {a.json}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
