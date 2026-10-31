#!/usr/bin/env python3
"""union660d.py — ticket 003-exe-f1-39 (F1-39): cell hygiene +
tool-derived EXT43 union residual (the union660 law, ord-39 port).
1. Per-cell laws: ASCII-only, LF, <=250 lines, SEGMENT/ENDS/END
   present, no per-cell EXTRN-inter-PUBLIC.
2. DELTA CONFINEMENT PER SIDE (the relay law): each side's chain
   bytes rebuilt FROM the ASM must equal that side's own iso
   segment bytes — per cell (zone == iso window) AND per chain
   (concatenation == the whole segment).
3. STAIRCASE REPRODUCTION: the rebuilt chains' difflib staircase
   (per-SIDE fixup-window masks) must reproduce the iso
   alignment's steps exactly (2 canceling steps for ord 39 — the
   atlas-gap twin's one local reorder, sum +0).
4. EXTRN union of the new cells vs the WIRED provider surface
   -> residual must be 0/0 post-edit.
5. Demand symmetry: ord 39 is THE ATLAS-GAP class -> H==U
   REQUIRED (fixup tables byte-identical both sides, so both
   sides' EXTRN demand is the same 11 names — unlike ords 5/31,
   whose per-side tables diverge and whose checks live in
   union660b/union660c over their own cell sets)."""
import re
import sys

sys.path.insert(0, "/tmp")
import p2m

SK = "decomp/skel43"
ORDS = (39,)
cells = []  # (side, ordn, name, lo, hi)
import glob
for path in sorted(glob.glob(f"{SK}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-(\d+) cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\)",
        txt, re.M)
    if m and "ticket 003-exe-f1-39" in txt:
        cells.append((m.group(1)[0], int(m.group(3)), m.group(1),
                      int(m.group(4), 16), int(m.group(5), 16)))
assert cells, "no F1-39 cells found"
SPANS = {}
for side, ordn, name, lo, hi in cells:
    SPANS.setdefault((side, ordn), []).append((name, lo, hi))
for k in SPANS:
    SPANS[k].sort(key=lambda t: t[1])


def parse(path):
    txt = open(path, "rb").read()
    info = {"ascii": all(c < 128 for c in txt), "crlf": b"\r\n" in txt}
    lines = txt.decode("ascii").split("\n")
    info["lines"] = len(lines)
    info["extrn"] = set(re.findall(
        r"^\s+EXTRN\s+([@\w$]+):(?:FAR|NEAR)", txt.decode("ascii"), re.M))
    info["public"] = set(re.findall(
        r"^\s+PUBLIC\s+([@\w$]+)", txt.decode("ascii"), re.M))
    info["seg"] = re.findall(r"^(\w+)\s+SEGMENT", txt.decode("ascii"), re.M)
    return info


def zone_bytes(path, lo, hi):
    """Reconstruct the cell's zone bytes: DB rows verbatim; EMITTED
    9a-call rows render their target-true 9a ff ff 00 00 unit; PARKED
    RAW rows are DB rows (already counted); labels and directives
    contribute nothing."""
    out = bytearray()
    for ln in open(path, encoding="ascii"):
        s = ln.rstrip("\n")
        if "CALL    FAR PTR " in s:
            out += bytes.fromhex("9affff0000")
            continue
        m = re.match(r"^\s*DB ((?:0[0-9a-f]{2}h(?:, )?)+)", s)
        if m:
            out += bytes(int(x, 16) for x in
                         re.findall(r"0([0-9a-f]{2})h", m.group(1)))
    assert len(out) == hi - lo, f"{path}: reconstructed {len(out)} B"
    return bytes(out)


bad = 0
demand = {"H": set(), "U": set()}
for side, ordn, name, lo, hi in cells:
    p = f"{SK}/{name}.ASM"
    info = parse(p)
    probs = []
    if not info["ascii"]:
        probs.append("non-ASCII")
    if info["crlf"]:
        probs.append("CRLF")
    if info["lines"] > 250:
        probs.append(f"{info['lines']} lines > 250")
    if len(info["seg"]) != 1:
        probs.append(f"segments {info['seg']}")
    inter = info["extrn"] & info["public"]
    if inter:
        probs.append(f"EXTRN∩PUBLIC {sorted(inter)}")
    tail = open(p).read().rstrip().split("\n")[-3:]
    if not any(l.strip() == "END" for l in tail):
        probs.append(f"no END at tail: {tail}")
    if probs:
        bad += 1
        print(f"HYGIENE FAIL {name}: {probs}")
    demand[side] |= info["extrn"]

print("-- per-side delta confinement (zone bytes rebuilt from the "
      "ASM == own iso bytes) --")
for (side, ordn), grp in sorted(SPANS.items()):
    tag = "HH16" if side == "H" else "UNLOCK"
    seg = p2m.getseg(tag, ordn)
    chain = bytearray()
    for name, lo, hi in grp:
        zb = zone_bytes(f"{SK}/{name}.ASM", lo, hi)
        if zb != seg["data"][lo:hi]:
            print(f"  {name}: ZONE != iso window")
            bad += 1
        chain += zb
    if bytes(chain) != seg["data"]:
        print(f"  ord {ordn} {side}: CHAIN != iso segment")
        bad += 1
    else:
        print(f"  ord {ordn} {side}: chain of {len(grp)} cells == iso "
              f"{seg['len']} B (zone-true, per side)")

print("-- staircase reproduction (rebuilt chains, per-side masks) --")


def staircase_of(a, b, fix_a, fix_b):
    import difflib
    ma = set()
    for soff, flg, tg in fix_a:
        for o in range(max(0, soff - 1), min(len(a), soff + 3)):
            ma.add(o)
    mb = set()
    for soff, flg, tg in fix_b:
        for o in range(max(0, soff - 1), min(len(b), soff + 3)):
            mb.add(o)
    sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
    blocks = [m for m in sm.get_matching_blocks() if m.size > 0]
    gaps = []
    pa = pb = 0
    for m in blocks:
        if m.a > pa or m.b > pb:
            gaps.append([pa, m.a, pb, m.b])
        pa, pb = m.a + m.size, m.b + m.size
    if pa < len(a) or pb < len(b):
        gaps.append([pa, len(a), pb, len(b)])
    merged = []
    for g in gaps:
        if merged and (g[0] - merged[-1][1]) < 8:
            merged[-1][1], merged[-1][3] = g[1], g[3]
        else:
            merged.append(g)
    total = 0
    steps = []
    for a1, a2, b1, b2 in merged:
        d = (a2 - a1) - (b2 - b1)
        total += d
        if d:
            steps.append((d, a2))
    assert total == len(a) - len(b)
    return steps


for ordn in ORDS:
    seg_h = p2m.getseg("HH16", ordn)
    seg_u = p2m.getseg("UNLOCK", ordn)
    hb = b"".join(zone_bytes(f"{SK}/{n}.ASM", lo, hi)
                  for n, lo, hi in SPANS[("H", ordn)])
    ub = b"".join(zone_bytes(f"{SK}/{n}.ASM", lo, hi)
                  for n, lo, hi in SPANS[("U", ordn)])
    st_live = staircase_of(hb, ub, seg_h["fixups"], seg_u["fixups"])
    st_iso = staircase_of(seg_h["data"], seg_u["data"],
                          seg_h["fixups"], seg_u["fixups"])
    ok = st_live == st_iso
    if not ok:
        bad += 1
    print(f"  ord {ordn}: steps {len(st_live)} "
          + " ".join(f"{d:+d}@0x{a:04x}" for d, a in st_live)
          + f" == iso alignment: {'YES' if ok else 'NO'}")

# wired provider surface: RSP-linked cells + this round's landings + EXT43
wired = set()
for rsp in ("S43H16.RSP", "S43UNL.RSP"):
    wired |= set(re.findall(r"\\SKEL43\\OBJ\\(\w+)\.OBJ",
                            open(f"{SK}/{rsp}").read()))
surf = {"H": set(), "U": set()}
ext = open(f"{SK}/EXT43.ASM", encoding="latin1").read()
for side in "HU":
    surf[side] |= set(re.findall(r"^\s+PUBLIC\s+([@\w$]+)", ext, re.M))
stems = {w for w in wired if w[0] in "HU"}
stems |= {name for side, ordn, name, lo, hi in cells}
for stem in sorted(stems):
    try:
        t = open(f"{SK}/{stem}.ASM", encoding="latin1").read()
    except FileNotFoundError:
        continue  # C0W/DGMAIN/DGD*/DGREC
    if stem.startswith("S43P") or stem == "EXT43":
        continue
    if stem[0] in "HU":
        surf[stem[0]] |= set(re.findall(r"^\s+PUBLIC\s+([@\w$]+)", t,
                                        re.M))

print("-- union residual (demand minus wired surface + EXT43) --")
for side in "HU":
    resid = sorted(demand[side] - surf[side])
    print(f"  {side}: demand {len(demand[side])}, residual {len(resid)}")
    for r in resid:
        print(f"    {r}")
    if resid:
        bad += 1

# demand symmetry: ord 39 is THE ATLAS-GAP class - the fixup
# tables are BYTE-IDENTICAL both sides, so the per-side EXTRN
# demand is EQUAL (measured; assert-locked). Ords 5/31 stay in
# union660b/union660c's own FIXDELTA sets over their own cells.
PLAIN, FIXDELTA = {39}, set()
dby = {o: {s2: set() for s2 in "HU"} for o in PLAIN | FIXDELTA}
for side, ordn, name, lo, hi in cells:
    info = parse(f"{SK}/{name}.ASM")
    dby[ordn][side] |= info["extrn"]
print("-- demand symmetry --")
for o in sorted(PLAIN):
    eq = dby[o]["H"] == dby[o]["U"]
    print(f"  ord {o}: H==U {eq} ({len(dby[o]['H'])} names each) "
          "- must be True (plain twin)")
    if not eq:
        bad += 1
for o in sorted(FIXDELTA):
    fd = sorted(dby[o]["H"] ^ dby[o]["U"])
    print(f"  ord {o}: H!=U by design; symmetric difference "
          f"{len(fd)}")
    if dby[o]["H"] == dby[o]["U"]:
        print(f"  ord {o}: UNEXPECTED symmetry — per-side rows did "
              "not land as per-binary demand")
        bad += 1
print(f"HYGIENE: {'FAIL %d' % bad if bad else 'all cells clean'}")
sys.exit(1 if bad else 0)
