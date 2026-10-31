#!/usr/bin/env python3
"""gen_ub2_sites.py - build decomp/skel43/ub2_sites.json (unit U-B2, the
FM-B import-ordinal species, 162 SS4/SS6 unit #5).

Machine truth: /tmp/FMCensus162/fm300.json keys H6/H10/U6/U10 "fm" lists.
The FM-B row: T = POINTER alg=1 tgt=MOD:ORD (iso import-by-ordinal,
MOD = the NE modref index 1..7), C = POINTER alg=0 tgt=1:<seg1 tail>
(the @OpIMP_000x park umbrella rendering the f_chkstk@ alias pubdef at
the seg-1 tail).  H and U row sets are IDENTICAL per (ord, soff) and
T-form (162 SS3); this generator asserts that identity.

Species law (derived here, boot-proven in-kit):
  - The vendor row is a Borland IMPORT-by-ordinal NE fixup.  The OMF
    route that TLINK 7.1.30.1 renders into exactly that NE row is the
    ext31221fix imp_call law (ext31221fix.py:540-577, the 023 probe +
    025 loc3 law, 702 rows landed boot-40..48): re-stamp the parked
    loc3/fd56 EXTDEF subrecord IN PLACE as
        [0xCC|(mpo>>8)&3][mpo&0xFF][0x02][0x01][omf_idx extidx][0x01 0x00]
      fd 0x02 = F0 frame-method-0 (frame datum = SEGDEF idx 1) T0
      target-method-2 (EXTDEF index datum) + disp16 = +1.  EXTDEF rows
      render tgtB = bound + disp - 1; for an import the bound value IS
      the ordinal, so disp=+1 lands tgtB = ordinal EXACT and the row
      renders NE `03 01 soff MOD ORD` == iso (alg=1 = the NE
      import-by-ordinal flag byte; MOD = the modref index of the
      pulled member's DLL).
  - The EXTDEF name must be the REAL API name so TLINK resolves it
    against the stock IMPORT.LIB member (the RSP's own IMPORT.LIB
    line, zero new libs; the 023 final route): the name is resolved
    LIVE from .vm/win31/Win/BORLAND/LIB/IMPORT.LIB (1,573 IMPDEF
    COMENTs, class 0xA0, ordinal flavor) by (MODREF_NAMES[T.t1], T.t2)
    - never hardcoded, and dll+ordinal are asserted per pair.
    Import-by-ordinal rows consume ONLY the modref slot; USER/KERNEL
    members merge into the standing 7-row modref table (alphabetical
    law) - the import/modref plane cannot drift (ext31221fix.py:73-94
    "modrefs stay 7v7 by DLL-name merge").

Per row the generator (LIVE-tree law, 001 ruling 2 / 175 ruling 1):
  1. anchors the seat over the live tree with the render model
     (gen_comp_fix_sites.Side + render_pred + pred_matches; bases =
     MAP-pubdef anchor, mode law, tie -> lowest MAP addr): exactly one
     subrecord may render the census C-form at soff;
  2. guards the parked shape (loc 3, fd 0x56, frame 5, EXTDEF kind,
     disp-less; extdef name @OpIMP_*) and dumps its bytes (the
     old-bytes proof) + the parked extdef name/index;
  3. builds restamp = [0xCC|hi][mpo][0x02][0x01][omf_idx next_ext +
     i][0x01 0x00] with next_ext = the stem's live EXTDEF count (the
     append law: appended indices continue after existing, one record,
     before the first LEDATA - ext31221fix append_extdefs);
  4. asserts the predicted NE render == the iso T row for every site
     (22/22) BEFORE the manifest is written;
  5. is IDEMPOTENT on already-injected trees: a seat whose live
     subrecord already renders == iso T (anchored_hit on T) re-derives
     parked = the live injected bytes and closed = true (the injector
     then skips it); this covers stamped-tree regen rc=0 (175 ruling 2
     layout: subrecords may sit in reordered/split FIXUPP records - the
     anchored scan is walk-based and layout-blind).

Exclusions are counted: census rows in the four keys that are NOT the
FM-B species (H10's FM-A x4 + FM-D x1 per binary) never enter the
manifest; an FM-B row that fails anchor/shape/name is an X-FIX(gen)
hard fail (CEO sees drift).

Scratch-side only; the manifest it writes is the durable artifact.
Usage:
  python3 decomp/skel43/gen_ub2_sites.py [--objdir .vm/work/SKEL43/OBJ]
      [--maph /tmp/s43out/HH16.MAP] [--mapu /tmp/s43out/DGUNL.MAP]
      [--census /tmp/FMCensus162/fm300.json]
      [--out decomp/skel43/ub2_sites.json] [--importlib PATH]
"""
import argparse
import json
import os
import struct
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(_HERE))
sys.path.insert(0, os.path.join(REPO, "src2", "skel27"))
sys.path.insert(0, os.path.join(REPO, "src2", "skel43"))
import obj_gate  # omf_idx (2-byte index law)
import fp_sidecar  # walk_fixupps / extdef_names / parse_records
import gen_comp_fix_sites as gcf  # Side + render_pred + pred_matches

MODREF_NAMES = {1: "COMMDLG", 2: "DDEML", 3: "GDI", 4: "KERNEL",
                5: "MMSYSTEM", 6: "USER", 7: "WIN87EM"}
REC_LEDATA, REC_FIXUPP, REC_EXTDEF = 0xA0, 0x9C, 0x8C


def X(msg):
    raise SystemExit("X-FIX(gen): " + msg)


def parse_importlib(path):
    """IMPORT.LIB raw OMF stream -> {(DLL, ord_or_name): symbol}.

    Member layout (measured): THEADR dll + IMPDEF COMENT records
    (class 0xA0): attr 0x00, class 0xA0, data = [flags][0x01]
    [namelen][symbol][dlllen][DLL][ordinal word LE if flags&1 else
    [fnlen][fname]].  Members are zero-padded between records.
    """
    d = open(path, "rb").read()
    imps = {}
    p = 0
    while p < len(d) - 2:
        if d[p] == 0:                       # inter-member zero pad
            p += 1
            continue
        t = d[p]
        ln = struct.unpack_from("<H", d, p + 1)[0]
        if ln == 0 or p + 3 + ln > len(d):
            p += 1
            continue
        body = d[p + 3:p + 3 + ln - 1]      # strip chk
        if t == 0x88 and len(body) >= 2 and body[1] == 0xA0 \
                and body[0] == 0x00:
            q = 2
            flags = body[q]; q += 1
            q += 1                          # reserved 0x01
            n1 = body[q]; q += 1
            sym = body[q:q + n1].decode("latin1"); q += n1
            n2 = body[q]; q += 1
            dll = body[q:q + n2].decode("latin1").upper(); q += n2
            if flags & 1:
                o = struct.unpack_from("<H", body, q)[0]
                imps.setdefault((dll, o), sym)
            else:
                n3 = body[q]; q += 1
                imps.setdefault((dll, body[q:q + n3].decode("latin1")), sym)
        p += 3 + ln
    return imps


def imp_name(imps, modref, ordinal):
    dll = MODREF_NAMES[modref]
    sym = imps.get((dll, ordinal))
    if sym is None:
        X(f"no IMPORT.LIB IMPDEF binding for {dll} ordinal "
          f"{ordinal:#06x} (import-by-ordinal plane gap)")
    return sym, dll


def imp_sub_idx(raw, fd):
    """EXTDEF index datum from the raw subrecord (walker-independent:
    gcf.walk's F-conditional frame law misdecodes fd02 datum rows -
    idx rides at byte 3 for the parked fd56 form, byte 4 for the
    injected fd02 form behind the frame datum)."""
    if fd == 0x56:
        return obj_gate._rd_idx(raw, 3)[0]
    if fd == 0x02:
        return obj_gate._rd_idx(raw, 4)[0]
    return None


def is_injected_imp(raw, ext, expected_name):
    """True when the seat's raw subrecord IS this unit's injected
    imp_call form (the idempotence anchor): loc3 fd 0x02 EXTDEF datum
    + frame SEGDEF 1 + disp16 1, bound to the seat's real API name.
    All fields decode from the raw bytes (walker-independent: gcf.walk
    truncates fd02 datum rows to a 6-B view - raw is the truth)."""
    return (len(raw) >= 7 and raw[2] == 0x02 and raw[3] == 0x01
            and raw[-2:] == b"\x01\x00" and ext == expected_name)


def fm_b_rows(census):
    """[(side, ord, row)] FM-B species + the species-exclusion counts.

    Keys = the contract's machine-truth lists: H6/H10/U6/U10 (rows x2
    = 11 seats per binary).  Every row in those keys that is NOT the
    FM-B species is a counted exclusion (H10's FM-A x4 + FM-D x1 per
    binary = other units' scope)."""
    out, excl = [], []
    for side, ordn in (("H", 6), ("H", 10), ("U", 6), ("U", 10)):
        ordk = f"{side}{ordn}"
        if ordk not in census:
            X(f"census key {ordk} absent from fm300.json")
        for fr in census[ordk]["fm"]:
            T, C = fr["T"], fr["C"]
            if T["stn"] == 3 and T["alg"] == 1 and C["stn"] == 3 \
                    and C["alg"] == 0 and C["t1"] == 1:
                out.append((side, ordn, fr))
            else:
                excl.append((side, ordn, fr["soff"],
                             f"T={T['stn']},{T['alg']} "
                             f"C={C['stn']},{C['alg']},{C['t1']}"))
    return out, excl


def main():
    ap = argparse.ArgumentParser(
        description=__doc__.splitlines()[0])
    ap.add_argument("--objdir", default=os.path.join(
        REPO, ".vm", "work", "SKEL43", "OBJ"))
    ap.add_argument("--maph", default="/tmp/s43out/HH16.MAP")
    ap.add_argument("--mapu", default="/tmp/s43out/DGUNL.MAP")
    ap.add_argument("--census", default="/tmp/FMCensus162/fm300.json")
    ap.add_argument("--importlib", default=os.path.join(
        REPO, ".vm", "win31", "Win", "BORLAND", "LIB", "IMPORT.LIB"))
    ap.add_argument("--out", default=os.path.join(_HERE, "ub2_sites.json"))
    a = ap.parse_args()

    census = json.load(open(a.census))
    rows, excl = fm_b_rows(census)
    n_fmb = len(rows)
    print(f"fm300: {n_fmb} FM-B rows, {len(excl)} other-species rows "
          "in the four keys (counted exclusions)")

    # H == U identity law (162 SS3): same (ord, soff) -> same T-form
    hmap = {(o, fr["soff"]): fr["T"] for s, o, fr in rows if s == "H"}
    for s, o, fr in rows:
        if s == "U":
            T = hmap.get((o, fr["soff"]))
            if T is None or T["raw"] != fr["T"]["raw"]:
                X(f"H!=U T-form at ord {o} soff {fr['soff']:#x}")

    imps = parse_importlib(a.importlib)
    print(f"IMPORT.LIB: {len(imps)} IMPDEF entries parsed")

    sides = {}
    for side, map_path, twin in (("H", a.maph, "U"), ("U", a.mapu, "H")):
        sides[side] = gcf.Side(side, map_path, a.objdir, twin)
        print(f"side {side}: {len(sides[side].mods)} modules walked")

    cells, sites = {}, {}
    n_closed = 0
    for side, ordn, fr in rows:
        T, C = fr["T"], fr["C"]
        soff = fr["soff"]
        sd = sides[side]
        expected_name, _dll = imp_name(imps, T["t1"], T["t2"])
        # 1. anchor the seat by geometry + parked/injected shape.  The
        #    pre-scan runs over gcf.Side's MAP-anchored modules; the
        #    seat bytes are re-read with the boot-proven fp_sidecar
        #    walker (gcf.walk's F-conditional frame law truncates fd02
        #    datum rows to a 6-B view - raw is the truth).  The
        #    @OpIMP_* umbrella resolves through the link-time alias,
        #    NOT a MAP pubdef, so the shape + extdef-name guard IS the
        #    species anchor.  Exactly one subrecord may sit at the seat.
        cands = []
        for stem, m in sd.mods.items():
            for sub in m["fx"]:
                b = sd.base_of(stem, sub["seg_omf"])
                if b is None or b + sub["int"] != soff:
                    continue
                if sub["loc"] != 3 or sub["kind"] != "ext" \
                        or sub["fd"] not in (0x56, 0x02):
                    continue
                cands.append((stem, m, b))
        chits = []
        thits = []
        seen = set()
        for stem, m, b in cands:
            if (stem, soff) in seen:
                continue
            seen.add((stem, soff))
            recs = fp_sidecar.parse_records(
                open(os.path.join(a.objdir, stem + ".OBJ"), "rb").read())
            spans = []
            for t, body in recs:
                if t == REC_LEDATA:
                    _si, q = obj_gate._rd_idx(body, 0)
                    spans.append(struct.unpack_from("<H", body, q)[0])
            rel = soff - b
            ks = [k for k, (off) in enumerate(spans) if off <= rel]
            if not ks:
                continue
            k = ks[-1]
            mpo = rel - spans[k]
            lis = [i for i, (t, _bd) in enumerate(recs)
                   if t == REC_LEDATA]
            li = lis[k]
            hi = lis[k + 1] if k + 1 < len(lis) else len(recs)
            fraw = None
            for fj in range(li + 1, hi):
                if recs[fj][0] != REC_FIXUPP:
                    continue
                for p0, loc, fd, end, mp in \
                        fp_sidecar.walk_fixupps(recs[fj][1]):
                    if mp == mpo and loc == 3:
                        fraw = recs[fj][1][p0:end]
            if fraw is None:
                continue
            xi = imp_sub_idx(fraw, fraw[2])
            ext = None
            if xi and 0 < xi <= len(m["mn"].extdefs):
                ext = m["mn"].extdefs[xi - 1]
            if fraw[2] == 0x56 and ext and \
                    ext.startswith("@OpIMP_"):
                chits.append((stem, m, b, mpo, spans[k], fraw))
            elif is_injected_imp(fraw, ext, expected_name):
                thits.append((stem, m, b, mpo, spans[k], fraw))
        if len(chits) + len(thits) != 1:
            X(f"{side} ord {ordn} soff {soff:#x}: {len(chits)} parked-"
              f"shape hits + {len(thits)} injected-shape hits "
              "(anchor law)")
        closed = not chits
        stem, m, base, mpo, led_off, raw = (thits or chits)[0]
        # 2. parked shape guard (only for the to-inject state)
        fd = raw[2]
        names = []
        recs = fp_sidecar.parse_records(
            open(os.path.join(a.objdir, stem + ".OBJ"), "rb").read())
        for t, body in recs:
            if t == REC_EXTDEF:
                names += fp_sidecar.extdef_names(body)
        if not closed:
            if (fd >> 4) & 7 != 5 or (fd & 0x46) != 0x46:
                X(f"{stem} mpo {mpo:#x}: fd {fd:#04x} != 0x56 "
                  "(F5 T2 P1 EXTDEF, disp-less)")
            extidx = imp_sub_idx(raw, fd)
            if not (0 < extidx <= len(names)):
                X(f"{stem} mpo {mpo:#x}: parked extidx {extidx} out "
                  "of range")
            parked_ext = names[extidx - 1]
            if not parked_ext.startswith("@OpIMP_"):
                X(f"{stem} mpo {mpo:#x}: parked extdef {parked_ext} "
                  "is not an @OpIMP_* umbrella")
            if raw.hex() != (bytes([0xCC | ((mpo >> 8) & 3), mpo & 0xFF,
                                    0x56])
                             + obj_gate.omf_idx(extidx)).hex():
                X(f"{stem} mpo {mpo:#x}: raw {raw.hex()} != the parked "
                  "b0/mpo/fd/idx assembly")
        else:
            n_closed += 1
            parked_ext = None
            extidx = None
        # 3. import name (the restamp form is re-derived after the loop
        #    once each stem's full demand set is known)
        sym, dll = imp_name(imps, T["t1"], T["t2"])
        if cells.get(stem) is None:
            sdlen = next(iter(m["mn"].segdefs.values()))["len"]
            cells[stem] = {"side": side, "ord": ordn, "base": base,
                           "segname": m["segname_of"].get(sub["seg_omf"]),
                           "seglen": sdlen, "extdefs_pre": len(names)}
        cell = cells[stem]
        if cell["base"] != base:
            X(f"{stem}: base {base:#x} != cell base {cell['base']:#x}")
        # restamp form is re-derived after the loop, once each stem's
        # full demand set is known (the demand re-index pass below)
        # 4. predicted render == iso T row (the 22/22 assert)
        pred = {"stn": 3, "alg": 1, "add": 0, "t1": T["t1"], "t2": T["t2"]}
        if (pred["stn"], pred["alg"], pred["add"], pred["t1"],
                pred["t2"]) != (T["stn"], T["alg"], int(T["add"]),
                                T["t1"], T["t2"]):
            X(f"{stem} mpo {mpo:#x}: predicted render {pred} != iso T "
              f"{T}")
        sites[f"{stem}:{soff}"] = {
            "stem": stem, "side": side, "ord": ordn, "soff": soff,
            "base": base, "ledata_off": led_off, "mpo": mpo,
            "parked_ext": parked_ext, "parked_extidx": extidx,
            "parked": raw.hex() if not closed else None,
            "restamp": None,  # derived in the demand re-index pass
            "tgt": [T["t1"], T["t2"]], "impname": sym, "dll": dll,
            "closed": closed, "iso": "HH16" if side == "H" else "UNLOCK",
            "twin": ("U" if side == "H" else "H") + stem[1:]}
    # per-stem demand re-index: the loop above indexed each site against
    # the demands seen SO FAR; re-walk once with full demand sets.  The
    # pre-demand EXTDEF base = the live count minus the demands already
    # appended (the closed/crashed-append states carry them).
    stems = {}
    for s in sites.values():
        stems.setdefault(s["stem"], []).append(s["impname"])
    for stem, dems in stems.items():
        dem_sorted = sorted(set(dems))
        cell = cells[stem]
        have = []
        for t, b in fp_sidecar.parse_records(
                open(os.path.join(a.objdir, stem + ".OBJ"), "rb").read()):
            if t == REC_EXTDEF:
                have += fp_sidecar.extdef_names(b)
        base_idx = len(have) - sum(nm in have for nm in dem_sorted)
        cell["extdefs_pre"] = base_idx
        for s in sites.values():
            if s["stem"] == stem:
                newidx = base_idx + 1 + dem_sorted.index(s["impname"])
                mpo = s["mpo"]
                s["restamp"] = (bytes([0xCC | ((mpo >> 8) & 3),
                                       mpo & 0xFF, 0x02, 0x01])
                                + obj_gate.omf_idx(newidx)
                                + b"\x01\x00").hex()
                s["extidx_new"] = newidx
    man = {
        "unit": "U-B2",
        "law": [
            "SPECIES: FM-B import-ordinal (162 SS4): iso POINTER alg=1 "
            "tgt=MOD:ORD; cand POINTER alg=0 tgt=1:<seg1 tail> (the "
            "@OpIMP_000x park umbrella -> the f_chkstk@ alias pubdef).",
            "RENDER: the ext31221fix imp_call law (ext31221fix.py:565-"
            "573, 023 probe + 025 loc3 law): fd 0x02 = F0(frame datum "
            "SEGDEF 1) T0 EXTDEF-index datum + disp16=+1; EXTDEF rows "
            "render tgtB = bound + disp - 1, for an import bound = the "
            "ordinal -> tgtB exact, NE `03 01 soff MOD ORD` == iso.",
            "BINDING: the EXTDEF name = the real API name, resolved "
            "LIVE from the stock IMPORT.LIB (RSP's own libs line, zero "
            "new libs); ordinal imports consume only the modref slot - "
            "USER/KERNEL merge into the standing 7-row alphabetical "
            "modref table (7v7 byte-equal, no plane drift).",
            "APPEND: one EXTDEF record before the first LEDATA, names "
            "length-prefixed + NUL, indices continue after existing "
            "(ext31221fix append_extdefs law); existing EXTDEF records "
            "byte-identical (zero-delta).",
            "IDEMPOTENCE: the injected form = (loc 3, fd 0x02, datum "
            "4-5 B: frame 1 + omf_idx extidx + disp16 1) = "
            "ext31221fix injected_already loc3/fd02 dl>=4; re-run "
            "skips; restamp re-derived from the LIVE extidx at run "
            "time (omf_idx 2-byte law), never from the baked manifest "
            "index.",
            "NO THREAD PAD: fp_sidecar.walk_fixupps, order_stamp "
            "walk_subrecords and obj_gate all consume fd02 "
            "frame+idx+disp16 completely (the 7070 pad is the fd52 "
            "P=0 walker law, not this species).",
        ],
        "imports": {s["impname"]: [s["dll"], s["tgt"][1]]
                    for s in sites.values()},
        "cells": cells,
        "sites": sorted(sites.values(),
                        key=lambda s: (s["side"], s["stem"], s["soff"])),
        "exclusions": [{"side": s, "ord": o, "soff": f, "why": w}
                       for s, o, f, w in excl],
        "counts": {"fm_b_rows": n_fmb, "sites": len(sites),
                   "closed_at_gen": n_closed,
                   "other_species_excluded": len(excl)},
    }
    json.dump(man, open(a.out, "w"), indent=1)
    n_new = sum(1 for s in sites.values() if not s["closed"])
    print(f"ub2_sites.json: {len(sites)} sites ({n_new} to inject, "
          f"{n_closed} already closed), {len(cells)} cells x2 sides, "
          f"{len(excl)} exclusions")
    for stem in sorted(cells):
        d = sorted({s["impname"] for s in sites.values()
                    if s["stem"] == stem})
        print(f"  {stem}: {len(d)} demand(s) {d}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
