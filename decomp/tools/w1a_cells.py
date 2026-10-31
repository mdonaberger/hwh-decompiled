#!/usr/bin/env python3
"""w1a_cells.py — ticket 003-wave-w1a generator: MAIN16 ords 3/36/43/22/5.

DB-verbatim cell law (the S2*/O48* precedents, obj_gate ASM mode):
  - target bytes verbatim, 16-B rows with offset comments, cut rows at
    conversion sites;
  - st3 cross-seg POINTER sites convert ONLY where the target image
    keeps the ff ff 00 00 placeholder AND a measured provider public
    exists (L9; no invented externs — the O48 cutover v1 law):
      9a call sites -> CALL FAR PTR @Op<seg>_<off>$qnv
      data sites    -> DD @Op<seg>_<off>$qnv
  - st3 import-by-ordinal sites convert where IMPORT.LIB resolves the
    name (MESSAGEBOX = USER.1 walked this session);
  - self non-additive st2 OFFSET sites -> parked SELF2_DEBT (raw ff ff
    cut row; TASM folds DW OFFSET <self>@off to 00 00 with no FIXUPP —
    the DW-OFFSET FOLD LAW, boot-proven 2026-10-23 23:26);
  - everything else rides RAW + tagged DEBT (G2 record ledger):
      DGROUP-IMM (t1=57), additive OFFSET, st5 PTR32, providerless
      st3 (EXT27A-stub homes), per the wired ord-56 twin law.
PUBLIC surface = exactly the cross-ordinal inbound demands (manifest
inbound law); label names pin offsets: @Op<ord>_<hex4>$qnv.

Also emits decomp/target/w1a-manifest.{json,md} (the wiring manifests).
"""
import json, re, struct, sys, os
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fixdiff import load_ne

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SKEL = os.path.join(ROOT, "src2", "skel27")
TGT = os.path.join(ROOT, "src2", "target")
NE = os.path.join(ROOT, "iso_extract", "MAIN16.DLL")
IMPLIB = os.path.join(ROOT, ".vm", "win31", "Win", "BORLAND", "LIB", "IMPORT.LIB")

MY_ORDS = [3, 36, 43, 22, 5]
SEGNAME = {3: "SEG03C", 5: "SEG05C", 22: "SEG22C", 36: "SEG36C", 43: "SEG43C"}
CELLNAME = {3: "O3_0000.ASM", 36: "O36_0000.ASM", 43: "O43_0000.ASM",
            22: "O22_0000.ASM", 5: "O5_0000.ASM"}
STUB_CARRIER = {3: "SEG27A", 5: "SEG27A", 22: "SEG27A",
                36: "SEG27B", 43: "SEG27B"}

def opname(seg, off):
    return f"@Op{seg}_{off:04x}$qnv"

# ---------------------------------------------------------------- providers

def scan_providers():
    """PUBLIC/PUBLICDLL names across the skel27 cell pool (wired + landed
    this boot) -> set of names; @Op map (seg, off) -> name."""
    pub = re.compile(r"^\s*PUBLIC(?:DLL)?\s+(.+?)\s*$", re.I)
    names, opmap = set(), {}
    for fn in sorted(os.listdir(SKEL)):
        if not fn.upper().endswith(".ASM"):
            continue
        try:
            txt = open(os.path.join(SKEL, fn), encoding="latin1").read()
        except OSError:
            continue
        for ln in txt.splitlines():
            ln = ln.split(";")[0].strip()
            m = pub.match(ln)
            if not m:
                continue
            for item in m.group(1).split(","):
                nm = item.strip()
                if not nm:
                    continue
                names.add(nm)
                om = re.match(r"^@Op(\d+)_([0-9A-Fa-f]{1,4})\$", nm)
                if om:
                    key = (int(om.group(1)), int(om.group(2), 16))
                    opmap.setdefault(key, nm)
    return names, opmap

def scan_imports():
    """IMPORT.LIB COMENT 0xA0/0x01 (import-by-ordinal) -> {(mod, ord): name}."""
    d = open(IMPLIB, "rb").read()
    out = {}
    for m in re.finditer(rb"\xa0\x01\x01", d):
        i = m.end()
        try:
            nlen = d[i]; i += 1
            name = d[i:i+nlen].decode("latin1"); i += nlen
            mlen = d[i]; i += 1
            mod = d[i:i+mlen].decode("latin1"); i += mlen
            if i + 2 > len(d):
                continue
            ordv = struct.unpack_from("<H", d, i)[0]
        except IndexError:
            continue
        out[(mod.upper(), ordv)] = name
    return out

def scan_inbound():
    """cross[self] = {(off): [(srcord, stname)]} + self[src] counts,
    walked over every ord's fixup table of the pinned target."""
    ne_all = {}
    cross = defaultdict(lambda: defaultdict(list))
    selfr = defaultdict(int)
    nrecs = {}
    d = open(NE, "rb").read()
    neoff = struct.unpack_from("<I", d, 0x3C)[0]
    cseg = struct.unpack_from("<H", d, neoff + 0x1C)[0]
    for o in range(1, cseg + 1):
        ne = load_ne(NE, o)
        ne_all[o] = ne
        nrecs[o] = len(ne["recs"])
        for r in ne["recs"]:
            if r["alg"] != 0:
                continue  # imports: t1 = modref, not a segment
            t1, t2 = r["t1"], r["t2"]
            if t1 in MY_ORDS:
                if t1 == o:
                    selfr[t1] += 1
                else:
                    cross[t1][t2].append((o, r["st"]))
    return ne_all, cross, selfr, nrecs

# ---------------------------------------------------------------- emit

def rows_for(seg, recs, providers, opmap, imports, ordn, cross):
    """-> (asm_lines_body, stats). Emits DB rows cut at conversion sites."""
    img = ne_all[ordn]["seg"]
    seglen = len(img)
    # labels: PUBLIC surface = cross-ord demanded offsets
    surf = {off: opname(ordn, off) for off in sorted(cross[ordn])}
    sites = {}  # soff -> ("call"|"dd"|"dw"|"imp", operand)
    debcuts = []  # SELF2_DEBT sites: raw ff ff rows cut at the site
    stats = {"call": 0, "dd": 0, "imp": 0,
             "dgr": 0, "add": 0, "ptr32": 0, "nopro": 0, "self3": 0,
             "self2": 0}
    debts = []
    extrns, pubnames = set(), []
    for r in recs:
        soff, st, alg, add = r["soff"], r["stn"], r["alg"], r["add"]
        t1, t2 = r["t1"], r["t2"]
        tag = f"st{st}@ ({t1},{t2:#06x})"
        if st == 3 and alg in (1, 2):  # import
            mod = {1: "KERNEL", 2: "USER", 3: "WIN87EM"}.get(t1)
            nm = imports.get((mod, t2))
            assert img[soff - 1] == 0x9A, \
                f"ord{ordn} import site {soff:#06x} not a 9a call"
            assert img[soff:soff+4] == b"\xff\xff\x00\x00"
            assert nm, f"ord{ordn} import {mod}.{t2} name-unresolvable"
            sites[soff - 1] = ("call", nm, tag + " IMPORT", soff)
            extrns.add(nm); stats["imp"] += 1
        elif st == 3 and alg == 0 and t1 != ordn \
                and (t1, t2) in opmap:
            assert img[soff:soff+4] == b"\xff\xff\x00\x00", \
                f"ord{ordn} st3 {soff:#06x}: target image not placeholder"
            nm = opmap[(t1, t2)]
            if img[soff - 1] == 0x9A:
                sites[soff - 1] = ("call", nm, tag, soff)
                extrns.add(nm); stats["call"] += 1
            else:
                sites[soff] = ("dd", nm, tag, soff)
                extrns.add(nm); stats["dd"] += 1
        elif st == 2 and alg == 0 and not add and t1 == ordn:
            # SELF2_DEBT — the DW-OFFSET FOLD LAW (boot-proven 23:26):
            # TASM constant-folds same-segment OFFSET refs, so a
            # DW OFFSET <self> emits a plain word and NO FIXUPP; the
            # record is unparkable. Park it; render the target's
            # ff ff placeholder verbatim on its own cut row.
            assert img[soff:soff+2] == b"\xff\xff", \
                f"ord{ordn} st2 {soff:#06x}: target image not placeholder"
            debts.append((soff, 2, f"{tag} SELF2_DEBT (parked; DW OFFSET"
                          f" L{t2:04X} folds to 00 00)"))
            debcuts.append(soff)
            stats["self2"] += 1
        elif st == 2 and t1 == 57:
            debts.append((soff, 2, f"{tag} DGR_DEBT")); stats["dgr"] += 1
        elif st == 2 and add:
            debts.append((soff, 2, f"{tag} ADD_DEBT")); stats["add"] += 1
        elif st == 5:
            debts.append((soff, 4, f"{tag} PTR32_DEBT")); stats["ptr32"] += 1
        elif st == 3 and t1 == ordn:
            debts.append((soff, 4, f"{tag} SELF_DEBT (L8)"
                          )); stats["self3"] += 1
        else:
            debts.append((soff, 4, f"{tag} PROV_DEBT"))
            stats["nopro"] += 1
    # masked spans to cut rows at
    cuts = {}
    for soff, (kind, nm, tag, _op) in sites.items():
        cuts[soff] = kind
    for soff in debcuts:
        cuts[soff] = "debt"
    lbls = {}
    for off, nm in surf.items():
        assert off < seglen, f"ord{ordn} label {nm} at {off:#06x} past end"
        lbls.setdefault(off, nm)
        cuts.setdefault(off, "label")
    body = []
    pos = 0
    dmap = {soff: tag for soff, _, tag in debts}
    while pos < seglen:
        if pos in lbls:
            body.append(f"{lbls[pos]}:")
        if cuts.get(pos) == "debt":
            hexes = ",".join(f"0{b:02X}h" for b in img[pos:pos+2])
            pad = " " * (52 - 16 - len(hexes))
            body.append(f"        DB      {hexes}{pad}"
                        f"; {pos:#06x} | {dmap[pos]}")
            pos += 2
            continue
        if pos in cuts and cuts[pos] != "label":
            kind, nm, tag, _op = sites[pos]
            if kind == "call":
                body.append(f"        CALL    FAR PTR {nm}"
                            f"                       ; {pos:#06x} {tag} EMITTED")
                pos += 5
            else:
                body.append(f"        DD      {nm}"
                            f"                            ; {pos:#06x} {tag} EMITTED")
                pos += 4
            continue
        n = min(16, seglen - pos)
        # cut before a site or label inside the window
        for c in sorted(cuts):
            if pos < c < pos + n:
                n = c - pos
                break
        row = img[pos:pos+n]
        hexes = ",".join(f"0{b:02X}h" for b in row)
        note = f"; {pos:#06x}"
        if pos in dmap:
            note += f" | {dmap[pos]}"
        if all(b == 0 for b in row) and n >= 4:
            body.append(f"        DB      {n} dup(000h)            {note} zero run")
        else:
            body.append(f"        DB      {hexes} {note}")
        pos += n
    return body, stats, surf, sorted(extrns), debts

def emit_cell(ordn, body, stats, surf, extrns):
    seg = SEGNAME[ordn]
    cell = CELLNAME[ordn]
    title = {3: "module_utility api band", 36: "unlock_launcher band",
             43: "scene_manager band", 22: "unlock_launcher walk band",
             5: "scene_composition band"}[ordn]
    L = []
    L.append(f"; {cell} - MAIN16.DLL ord-{ordn} cell [0x0000,{len(ne_all[ordn]['seg']):#06x})"
             f" = {len(ne_all[ordn]['seg'])} B (seg {ordn} gid"
             f" {gid[ordn]}, {title}).")
    L.append("; Ticket 003-wave-w1a, run 20261023-2124, loop session 29, lane WaveW1a.")
    L.append("; Method = the S2*/O48* DB-verbatim law: target bytes verbatim,")
    L.append("; labels at exact offsets, cross-seg st3 far calls/pointers")
    L.append("; mnemonic where a measured provider public exists (L9: the")
    L.append("; target image keeps the ff ff 00 00 placeholders; T0000E8-")
    L.append("; boot-proven form), imports via IMPORT.LIB names, self non-add")
    L.append("; OFFSET sites as DB 0FFh,0FFh + parked SELF2_DEBT (DW OFFSET L0000")
    L.append("; FOLDS: TASM constant-folds same-segment offset-0 refs to 00 00")
    L.append("; with no FIXUPP - boot-proven 23:26); DGROUP-IMM / st2-add /")
    L.append("; st5 PTR32 / providerless st3 ride raw + tagged DEBT (G2 ledger).")
    L.append("; PROVIDERS (EXTRN demands):")
    for nm in extrns:
        L.append(f"        EXTRN   {nm}:FAR")
    L.append("; PUBLICS (cross-ordinal inbound demand only):")
    pubs = [surf[o] for o in sorted(o for o in surf
                                    if surf[o].startswith("@Op"))]
    for i in range(0, len(pubs), 4):
        L.append("        PUBLIC  " + ",".join(pubs[i:i+4]))
    L.append("; zero-length DGROUP member + group def (the BCC-TU form)")
    L.append("_DATA   SEGMENT WORD PUBLIC 'DATA'")
    L.append("_DATA   ENDS")
    L.append("DGROUP  GROUP _DATA")
    L.append("")
    L.append(f"{seg} SEGMENT WORD PUBLIC 'CODE'")
    L.append(f"        ASSUME  cs:{seg}")
    L.append("; G2 RECORD DEBTS (raw bytes match the target image;")
    L.append("; records bind at the G2 cutover per the ord-56 twin law):")
    L += body
    L.append("")
    L.append(f"{seg} ENDS")
    L.append("        END")
    txt = "\n".join(L) + "\n"
    txt.encode("ascii")  # ASCII-only law
    path = os.path.join(SKEL, cell)
    open(path, "w", encoding="ascii", newline="\n").write(txt)
    return path

# ---------------------------------------------------------------- main

ne_all, cross, selfr, nrecs_all = scan_inbound()
providers, opmap = scan_providers()
imports = scan_imports()
manifest = json.load(open(os.path.join(TGT, "segments-manifest.json")))

gid = {}
for o in MY_ORDS:
    gid[o] = manifest["segments"][str(o)]["gid"]

# PASS 1: my own cells' PUBLIC surfaces join the provider map BEFORE
# classification — intra-lane demands (O36 -> O22/O5) are real records
# against real labels I author this same landing.
my_pubs = {}   # (ord, off) -> name
for o in MY_ORDS:
    for off in sorted(cross[o]):
        my_pubs[(o, off)] = opname(o, off)
collisions = sorted(k for k in my_pubs if k in opmap
                    and opmap[k] != my_pubs[k])
for k in collisions:
    print(f"!! PUBLIC COLLISION {my_pubs[k]}: mine (ord {k[0]} @"
          f" {k[1]:#06x}) vs existing provider {opmap[k]}"
          " — the existing mint must retire when this cell lands")
merged = dict(opmap)
merged.update(my_pubs)

print("== provider universe:", len(providers), "PUBLIC names,",
      len(opmap), "@Op pins (+", len(my_pubs), "mine); IMPORT.LIB",
      len(imports), "ordinal entries")
report = {}
for o in MY_ORDS:
    seg = ne_all[o]["seg"]
    recs = ne_all[o]["recs"]
    body, stats, surf, extrns, debts = rows_for(
        o, recs, providers, merged, imports, o, cross)
    path = emit_cell(o, body, stats, surf, extrns)
    crossn = sum(len(v) for v in cross[o].values())
    man_in = manifest["segments"][str(o)]["inbound"]
    # per-ord demanded-by detail for the manifest
    demand = {f"{off:#06x}": sorted(set(s for s, _ in srcs))
              for off, srcs in sorted(cross[o].items())}
    report[o] = {
        "cell": CELLNAME[o], "segname": SEGNAME[o], "gid": gid[o],
        "len": len(seg), "nrecs": len(recs),
        "cross_inbound": crossn, "self_inbound": selfr[o],
        "manifest_inbound_n": man_in["n"],
        "manifest_inbound_srcs": man_in["srcs"],
        "stats": stats, "publics": {surf[x]: f"{x:#06x}"
                                    for x in sorted(surf)
                                    if surf[x].startswith("@Op")},
        "extrns": extrns, "debts": [f"{s:#06x} {t}" for s, _, t in debts],
        "stub_carrier": STUB_CARRIER[o],
        "demand": demand,
    }
    nmask = stats["call"] + stats["dd"] + stats["imp"]
    print(f"== ord {o}: len {len(seg)}, recs {len(recs)} = "
          f"EMITTED {nmask} (call {stats['call']} dd {stats['dd']} "
          f"imp {stats['imp']}) + RAW {len(debts)} "
          f"(dgr {stats['dgr']} add {stats['add']} ptr32 {stats['ptr32']} "
          f"nopro {stats['nopro']} self3 {stats['self3']} "
          f"self2 {stats['self2']})")
    print(f"   census check: {nmask} + {len(debts)} == {len(recs)}: "
          f"{nmask + len(debts) == len(recs)}")
    print(f"   inbound: cross {crossn} + self {selfr[o]} = "
          f"{crossn + selfr[o]} vs manifest {man_in['n']} "
          f"srcs {man_in['srcs']}")
    print(f"   PUBLICs {len([x for x in surf if surf[x].startswith('@Op')])}"
          f", EXTRNs {len(extrns)}; wrote {path}")

json.dump({"lane": "003-wave-w1a", "run": "20261023-2124",
           "target_md5": "pinned iso_extract/MAIN16.DLL",
           "segments": report},
          open(os.path.join(TGT, "w1a-manifest.json"), "w"), indent=1)
print("== wrote", os.path.join(TGT, "w1a-manifest.json"))
