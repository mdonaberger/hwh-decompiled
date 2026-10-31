#!/usr/bin/env python3
"""gen_c32_sites.py - build decomp/skel43/c32_sites.json (session 47 unit
U-C32, CEO redesign 2026-10-29: loc5 fd50-self PTR32 rows, ZERO EXTDEF).

Machine truth:
  - H rows: /tmp/FMCensus162/final300.json grp == 'FM-C' (29 rows).
  - U rows: /tmp/FMCensus162/U{31,32,35,38,40}.txt census dumps re-parsed
    (the 162 SS1 method: T=PTR32(5,0,0) vs C=OFFSET(2,0,0) at one soff);
    29 rows (ord31/35 seat lists disjoint from H per 162 SS3, ord32/38/40
    seats identical).
Per row the generator:
  1. resolves the owning module (single-SEGDEF cell OBJ whose MAP-anchored
     base covers the seat, segname == SEG{ord}C, carrying a loc2 fd-0x54
     SEGDEF subrecord at rel = soff - base) -- exactly one must pass
     (objwalk 162 SS1 anchor law: base = pubaddr - internal; name law
     @Op<seg>_<off>$qnv <-> op<seg>_<off>(void far*));
  2. cross-checks the base: H base == final300.json base field; U base ==
     the C-side tgt (the lit0+base species law, 162 SS4 FM-C);
  3. dumps the OLD subrecord bytes (assert loc2, fd 0x54, SEGDEF datum ==
     own segidx, 4-byte span, no neighbor inside the new 4-byte span);
  4. builds NEW = [0xD4|(mpo>>8)&3][mpo&0xFF][0x50][omf_idx(segidx)]
     [disp16 LE], disp = (iso_t2 - base) & 0xFFFF.  BOOT-48E LAWS:
     (a) the loc5 fd50-self PTR32 render is t2 = base + disp EXACT
     (all 58 seats, live boot-48e: cand = iso + 1 under the old
     +1 law, the 163 SS5 probe arithmetic was loc2 fd54-specific);
     (b) fd 0x50 target datum = SEGDEF index per the obj_gate
     band-7 law; fd 0x52 would be EXTDEF-resolved -- the F1 rig
     law -- so the own-segment zero-EXTDEF target rides fd 0x50.
Scratch-side only; the manifest it writes is the durable artifact.
"""
import argparse
import glob
import json
import os
import re
import struct
import sys

REPO = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled"
_ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
_ap.add_argument("--objdir", default=os.path.join(REPO, ".vm", "work",
                                                  "SKEL43", "OBJ"),
                 help="staged OBJ tree to regen from (the 176 race-safe "
                      "snapshot law: pass a consistent snapshot)")
_ap.add_argument("--maph", default=os.path.join(REPO, ".vm", "work",
                                                "SKEL43", "HH16.MAP"))
_ap.add_argument("--mapu", default=os.path.join(REPO, ".vm", "work",
                                                "SKEL43", "DGUNL.MAP"))
ARGS = _ap.parse_args()

sys.path.insert(0, os.path.join(REPO, "src2", "skel27"))
sys.path.insert(0, os.path.join(REPO, "src2", "skel43"))
sys.path.insert(0, os.path.join(REPO, "src2", "tools"))
import obj_gate    # parse_obj/_rd_idx/omf_idx/LOC_SPAN
import fp_sidecar  # parse_records/walk_fixupps
from fixdiff import load_ne  # the NE fixup-table loader (the census law)

OBJDIR = ARGS.objdir
ORDS = (31, 32, 35, 38, 40)
REC_LEDATA, REC_FIXUPP = 0xA0, 0x9C
X = lambda m: (_ for _ in ()).throw(SystemExit("X-FIX(gen): " + m))

# ---------------------------------------------------------------- rows
def parse_census_txt(path):
    """{soff: (T_rec, C_rec)} from a census dump (the fixdiff print law)."""
    pat = re.compile(r"^\s*([TC]) soff=(0x[0-9a-f]+) +(\S+)\s+alg=(\d) "
                     r"add=(\d) tgt=(\d+):([0-9a-f]+) img=([0-9a-f ]+?) "
                     r"+cell=")
    recs = {}
    for ln in open(path).read().splitlines():
        m = pat.match(ln)
        if m:
            side, soff, st, alg, add, tseg, toff, img = m.groups()
            recs.setdefault(int(soff, 16), []).append(
                (side, st, int(alg), int(add), int(tseg), int(toff, 16),
                 img.strip()))
    return recs

rows = []
iso_soffs = {}
ISO = {"H": os.path.join(REPO, "iso_extract", "HH16.EXE"),
       "U": os.path.join(REPO, "iso_extract", "UNLOCK.EXE")}
for ordn in ORDS:
    for side in ("H", "U"):
        ne = load_ne(ISO[side], ordn)
        iso_soffs[(side, ordn)] = {x["soff"] for x in ne["recs"]}
    recs = parse_census_txt(f"/tmp/FMCensus162/U{ordn}.txt")
    fmc = []
    for soff, rs in sorted(recs.items()):
        t = next((f for s, *f in rs if s == "T"), None)
        c = next((f for s, *f in rs if s == "C"), None)
        if t and c and t[0] == "PTR32" and t[1] == 0 and t[2] == 0 \
                and c[0] == "OFFSET" and c[1] == 0 and c[2] == 0:
            fmc.append((soff, t, c))
    n0 = len(rows)
    for soff, t, c in fmc:
        rows.append({"side": "U", "ord": ordn, "soff": soff, "t2": t[4],
                     "tseg": t[3], "iso_img": t[5], "c_tgt": c[4]})
    final = json.load(open("/tmp/FMCensus162/final300.json"))
    hrecs = parse_census_txt(f"/tmp/FMCensus162/H{ordn}.txt")
    for r in final:
        if r["grp"] != "FM-C" or r["ord"] != ordn:
            continue
        tseg, t2 = r["T"].split(":")
        t2 = int(t2, 16)
        tseg = int(tseg.split(",")[3].strip())          # "5,0,0,31"
        img = ""
        for soff2, rs in hrecs.items():
            if soff2 == r["soff"]:
                img = next(f for s, *f in rs if s == "T")[5]
        rows.append({"side": "H", "ord": ordn, "soff": r["soff"],
                     "t2": t2, "tseg": tseg, "iso_img": img,
                     "c_tgt": int(r["C"].split(":")[1], 16),
                     "stem_census": r["mod"][:-4], "base_census": r["base"]})
    print(f"ord{ordn}: H {len(rows)-n0-len(fmc)} U {len(fmc)}")
assert len(rows) == 58, f"expected 58 rows, got {len(rows)}"

# ------------------------------------------------- MAP anchors per side
def map_pubs(path):
    pubs, sec = [], None
    for ln in open(path, errors="replace"):
        if "Publics by Value" in ln:
            sec = "v"
            continue
        if sec == "v":
            m = re.match(r"\s*([0-9A-F]{4}):([0-9A-F]{4})\s+(\S+)", ln)
            if m:
                pubs.append((int(m.group(1), 16), int(m.group(2), 16),
                             m.group(3)))
    return pubs

def demangle(nm):
    if nm.startswith("@"):
        nm = nm[1:]
    d = nm.find("$")
    if d > 0:
        nm = nm[:d]
    return nm.lower()

def mapkey(nm):
    p = nm.find("(")
    return (nm[:p] if p > 0 else nm).lower()

midx = {}
for side, mfile in (("H", ARGS.maph), ("U", ARGS.mapu)):
    for g, off, nm in map_pubs(mfile):
        midx.setdefault((side, mapkey(nm)), []).append((g, off))

info = {}
for path in sorted(glob.glob(os.path.join(OBJDIR, "*.OBJ"))):
    stem = os.path.basename(path)[:-4]
    side = "H" if stem.startswith("H") else \
           ("U" if stem.startswith("U") else None)
    if side is None:
        continue
    try:
        m = obj_gate.parse_obj(path)
    except Exception:
        continue
    if len(m.segdefs) != 1:
        continue
    sd = next(iter(m.segdefs.values()))
    bases = {}
    for _sn, off, nm in m.pubs:
        for g, o in midx.get((side, demangle(nm)), []):
            if g == 0 and o == 0:
                continue                                 # absolutes
            bases[o - off] = bases.get(o - off, 0) + 1
    if bases:
        info[stem] = {"side": side, "seg": sd["name"], "len": sd["len"],
                      "bases": sorted(bases)}

def recs_of(stem):
    return fp_sidecar.parse_records(
        open(os.path.join(OBJDIR, stem + ".OBJ"), "rb").read())

def chunk_of(recs, rel):
    for i, (t, b) in enumerate(recs):
        if t != REC_LEDATA:
            continue
        _si, q = obj_gate._rd_idx(b, 0)
        off = struct.unpack_from("<H", b, q)[0]
        d = len(b) - (q + 2)
        if off <= rel < off + d:
            return (i, off, d, q + 2)
    return None

def seat_sub(stem, rel):
    """(rec_index, p0, end, bytes, loc, fd, mpo) of the subrecord at rel."""
    recs = recs_of(stem)
    ch = chunk_of(recs, rel)
    if ch is None:
        return None
    li, off, _d, _ds = ch
    hits = []
    for j in range(li + 1, len(recs)):
        if recs[j][0] == REC_LEDATA:
            break
        if recs[j][0] != REC_FIXUPP:
            continue
        body = recs[j][1]
        for p0, loc, fd, end, mp in fp_sidecar.walk_fixupps(body):
            if mp == rel - off:
                hits.append((j, p0, end, body[p0:end], loc, fd, mp))
    return hits[0] if len(hits) == 1 else (None if not hits else hits)

# ------------------------------------------------------ resolve + build
cells, sites, w2mis, n_ok = {}, [], 0, 0
for r in rows:
    segname = f"SEG{r['ord']:02d}C"
    cands = [st for st, v in info.items()
             if v["side"] == r["side"] and v["seg"] == segname
             and any(b <= r["soff"] < b + v["len"] for b in v["bases"])]
    hits = []
    for st in cands:
        base = next(b for b in info[st]["bases"]
                    if b <= r["soff"] < b + info[st]["len"])
        rel = r["soff"] - base
        sub = seat_sub(st, rel)
        if isinstance(sub, list):
            X(f"{st} rel {rel:#x}: {len(sub)} subrecords at the seat mpo")
        if sub is not None:
            hits.append((st, base, sub))
    if len(hits) != 1:
        X(f"side {r['side']} ord {r['ord']} soff {r['soff']:#x}: "
          f"{len(hits)} module hits (cands {cands})")
    stem, base, (fj, p0, end, old, loc, fd, mpo) = hits[0]
    rel = r["soff"] - base
    # base cross-checks (the lit0+base species law + census anchor law)
    if r["side"] == "H":
        if stem != r["stem_census"] or base != r["base_census"]:
            X(f"{stem} base {base:#x} != census "
              f"{r['stem_census']} {r['base_census']:#x}")
    if base != r["c_tgt"]:
        X(f"{stem} base {base:#x} != C-side lit0+base tgt {r['c_tgt']:#x}")
    # old-form law: loc2 fd 0x54 SEGDEF own-seg, 4 B, no pad
    sd = next(iter(obj_gate.parse_obj(
        os.path.join(OBJDIR, stem + ".OBJ")).segdefs.values()))
    segidx = next(iter(obj_gate.parse_obj(
        os.path.join(OBJDIR, stem + ".OBJ")).segdefs))
    if not ((loc == 2 and fd == 0x54) or (loc == 5 and fd == 0x50)):
        X(f"{stem} rel {rel:#x}: old subrecord loc{loc} fd {fd:#04x} "
          "!= the loc2 fd54 SEGDEF species (nor a stamped loc5 fd50)")
    want_old = bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF, 0x54]) \
        + obj_gate.omf_idx(segidx)
    want_new = bytes([0xD4 | ((mpo >> 8) & 3), mpo & 0xFF, 0x50]) \
        + obj_gate.omf_idx(segidx)
    if old == want_old:
        pass
    elif len(old) == 6 and old[:4] == want_new:
        # idempotent regen on a STAMPED tree: the seat already
        # carries the d4 fd50-self form; the pre-form is the
        # c8/fd54 4-byte TASM shape (the disp is re-derived from
        # iso t2 below, so a law change re-publishes correctly).
        old = want_old
    else:
        X(f"{stem} rel {rel:#x}: old bytes {old.hex()} != the TASM "
          "loc2 fd54 own-seg form (nor a stamped d4 form)")
    if len(old) != 4:
        X(f"{stem} rel {rel:#x}: old span {len(old)} B")
    # new-form construction (fd50-self, ZERO EXTDEF); 185 additive
    # ledword law: the fd50 P=0 SEGDEF-target render is
    # t2 = (word_seat + tb + disp) & 0xFFFF with tb = the cell base
    # (own segment) -> disp = (iso_t2 - word_seat - base) & 0xFFFF.
    # word_seat = the LEDATA image word at the seat (0 for the 58
    # closed rows -> shipped disp byte-stable; a non-zero word
    # re-authors and closes - the word prints per row and the
    # re-derive assert judges).
    recs = recs_of(stem)
    ch = chunk_of(recs, rel)
    imgb = recs[ch[0]][1]
    word_seat = None
    if ch[3] + mpo + 2 <= len(imgb):
        word_seat = struct.unpack_from("<H", imgb, ch[3] + mpo)[0]
    if word_seat is None:
        X(f"{stem} rel {rel:#x}: seat word runs past the LEDATA record "
          "end (185 unrenderable)")
    print(f"  {stem} mpo {mpo:#x}: LEDATA word {word_seat:#06x} "
          f"(iso t2 {r['t2']:#06x}, base {base:#x})")
    disp = (r["t2"] - word_seat - base) & 0xFFFF
    if not (0 <= disp <= 0xFFFF):
        X(f"{stem} rel {rel:#x}: disp {disp:#x} out of range")
    new = (bytes([0xD4 | ((mpo >> 8) & 3), mpo & 0xFF, 0x50])
           + obj_gate.omf_idx(segidx) + struct.pack("<H", disp))
    # neighbor collision guard inside the new span [mpo, mpo+4): a
    # neighbor whose IMAGE span intersects the new PTR32 span is legal
    # ONLY when the iso itself carries a fixup row at that absolute soff
    # (the pair-2 '+3 POINTER' overlap exists in the vendor NE tables:
    # 12 seats per binary; anything else X-FIXes loud)
    li, off = ch[0], ch[1]
    for j in range(li + 1, len(recs)):
        if recs[j][0] == REC_LEDATA:
            break
        if recs[j][0] != REC_FIXUPP:
            continue
        body = recs[j][1]
        for p20, l20, _f2, e2, mp2 in fp_sidecar.walk_fixupps(body):
            if mp2 == mpo:
                continue
            nspan = obj_gate.LOC_SPAN.get(l20, 2)
            if mp2 < mpo + 4 and mp2 + nspan > mpo:
                nsoff = base + off + mp2
                if nsoff not in iso_soffs[(r["side"], r["ord"])]:
                    X(f"{stem} mpo {mpo:#x}: neighbor at mpo {mp2:#x} "
                      f"(soff {nsoff:#x}) straddles the new PTR32 span "
                      "with no iso row there")
                n_ok = n_ok + 1
    # LEDATA image word2 vs the iso bytes (report-only; word1 = 00 00 vs
    # iso ff ff is the pre-existing parked-word state)
    imgb = recs[li][1]
    ours2 = imgb[ch[3] + mpo + 2: ch[3] + mpo + 4].hex()
    iso2 = r["iso_img"].split(" ")[2:4]
    iso2 = "".join(iso2)
    if ours2 != iso2:
        w2mis += 1
        print(f"  note {stem} mpo {mpo:#x}: LEDATA word2 {ours2} != iso "
              f"{iso2}")
    key = stem
    if key not in cells:
        m = obj_gate.parse_obj(os.path.join(OBJDIR, stem + ".OBJ"))
        extn = sum(len(fp_sidecar.extdef_names(b)) for t, b in recs
                   if t == 0x8C)
        cells[key] = {"side": r["side"], "ord": r["ord"], "base": base,
                      "segname": segname, "segdef_len": sd["len"],
                      "segidx": segidx, "extdefs": extn}
    sites.append({
        "stem": stem, "side": r["side"], "ord": r["ord"],
        "soff": r["soff"], "rel": rel, "mpo": mpo, "base": base,
        "tseg": r["tseg"], "t2": r["t2"], "old": old.hex(),
        "new": new.hex(), "iso_img": r["iso_img"], "optional": False,
        "word": word_seat})

# re-derive every new subrecord (the expect_sub law) before publishing
for s in sites:
    disp = (s["t2"] - s["word"] - s["base"]) & 0xFFFF
    sub = (bytes([0xD4 | ((s["mpo"] >> 8) & 3), s["mpo"] & 0xFF, 0x50])
           + obj_gate.omf_idx(cells[s["stem"]]["segidx"])
           + struct.pack("<H", disp))
    if sub.hex() != s["new"]:
        X(f"{s['stem']} mpo {s['mpo']:#x}: re-derived {sub.hex()} != "
          f"manifest {s['new']}")

man = {
    "ticket": "session-47 U-C32 (162 SS6 unit #2), CEO redesign 2026-10-29",
    "law": {
        "old": "TASM-emitted loc2 BASE fd-0x54 SEGDEF own-seg (no disp): "
               "[c8|mpo9:8][mpo7:0][54][segidx] - renders NE (2,0,0,seg,"
               "lit0+base); the 162 SS4 FM-C C-species (lit = LEDATA word "
               "at the seat = 0000)",
        "new": "loc5 fd50-self (163 SS5, 185 additive ledword law, st2a0/"
               "166 emission, boot-47 live): [d4|mpo9:8][mpo7:0][50]"
               "[segidx][disp16], M=1 bit set, disp = (iso_t2 - word_seat "
               "- cell_base) & 0xFFFF -> renders NE (5,0,0,seg,t2) with "
               "t2 = (word + base + disp) & 0xFFFF EXACT (185 pure "
               "additive, no -1; word_seat = the LEDATA image word at "
               "the seat, 0x0000 on all 58 rows -> the shipped disp is "
               "byte-stable; a non-zero word re-authors and closes).  "
               "fd 0x50 target datum = SEGDEF index (obj_gate band-7 "
               "law); fd 0x52 would EXTDEF-resolve the datum (F1 rig "
               "law) - the own-segment zero-EXTDEF target rides fd 0x50 "
               "per CEO redesign 'loc5 ... SEGDEF target, ZERO EXTDEF'",
        "render": "NE (st,alg,add,t1,t2) = (5,0,0,ord,(word_seat + base "
                  "+ disp) & 0xFFFF) - the 185 additive law (no -1); "
                  "iso ground truth fixdiff.load_ne(iso_extract/"
                  "HH16.EXE|UNLOCK.EXE, ord)",
        "extdef": "ZERO EXTDEF deltas (CEO redesign); per-stem extdefs "
                  "counts asserted unchanged by c32fix; 156 SS5 budget "
                  "law vacuous-true (no append)",
        "per_binary": "ord31/35 seat lists are per-binary disjoint (162 "
                      "SS3): H and U stems both encoded, keyed by stem; "
                      "the injector processes whatever --work contains "
                      "and reports absent OBJ stems",
        "wiring": "after ext31221fix/ext35fix/ext16fix --work + re-mint, "
                  "before the vintage refile gate + order_stamp; no FM-C "
                  "stem is in order_sites.json (checked, none)",
    },
    "cells": cells,
    "sites": sites,
}
out = os.path.join(REPO, "src2", "skel43", "c32_sites.json")
with open(out, "w") as f:
    json.dump(man, f, indent=1)
hs = [s for s in sites if s["side"] == "H"]
us = [s for s in sites if s["side"] == "U"]
print(f"wrote {out}: {len(sites)} rows "
      f"(H {len(hs)} / U {len(us)}), {len(cells)} stems "
      f"(H {len({s['stem'] for s in hs})} / "
      f"U {len({s['stem'] for s in us})}), word2 notes {w2mis}, "
      f"iso-backed span overlaps {n_ok}")
per = {}
for s in sites:
    per.setdefault((s["side"], s["ord"]), 0)
    per[(s["side"], s["ord"])] += 1
print("per-ord:", {f"{k[0]}{k[1]}": v for k, v in sorted(per.items())})
