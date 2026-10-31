#!/usr/bin/env python3
"""ext2fix.py - the ord-2 FIXUPP injector: closes the campaign's LAST 35
target-only rows (ticket 166; manifest = readout 163 SS5 verbatim, file
ext2_sites.json).  Host-side ONLY, add-on to the RUN43.SH host window.

The 35 rows are the W-10a seg-2 relay cells' authored PARKED RAW seats:
34x fd50-self (zero EXTDEF; disp = t2 - cell_base + 1, the 021 SS2 T0
arithmetic t2 = cell_base + disp - 1) + 1x fd56 (row soff 0x448: NE add=1,
t2 = pub offset EXACT per the 021 SS2 matrix) backed by
  - one EXTDEF append in H00004CC (025 SS1 append law: one record before
    the first LEDATA; index computed = existing count + 1; 156 SS5 budget
    law asserts 113 <= 0x7F; the 2-byte OMF index law (wave 2.5) makes
    113 = 0x71 a 1-byte datum, verified through obj_gate.omf_idx), and
  - one relative PUBDEF mint '@Op2_0914$qnv' in H04CCADB (the ext31221fix
    mint_pubdef 152 law: [grp 0][segidx 1][len name][off16 rel][type 0],
    rel = iso_off - cell base, after the last EXTDEF record; idempotent on
    obj_gate pub names).

Injection plane: per manifest row, APPEND the subrecord to the owning
LEDATA chunk's FIXUPP record (create it right after the LEDATA if the
chunk carries none - OMF order = LEDATA then FIXUPP); re-emit every
touched record's length + checksum via the emit law (chk = (-sum(body)) &
0xFF, fp_sidecar.emit_records).  LEDATA records are NEVER touched (the
DB-verbatim image law: the seat placeholder bytes already ride the
image).  Subrecords go at the FIXUPP record END; TLINK is a FIXUPP
pass-through (080 SS2), so in-record position only rides the NE table
SEQUENCE plane - the already-adjudicated honest-close residual (163 SS4,
3 cross-tile descents).

Idempotence: site-keyed (stem, mpo) guard - a second run injects 0.  A
seat whose existing subrecord bytes differ from the manifest form X-FIXes
(foreign fixup at a manifest seat = never silently doubled; the
all-or-nothing per-seat law).  Geometry is base-frozen: every row's disp
and the mint's rel_off are re-derived from the manifest cell base and
asserted against the manifest bytes (X-FIX on drift - any RSP reorder
moves the cell bases and silently stales them, 163 SS6 falsifier).

Usage:
  python3 decomp/skel43/ext2fix.py --work $WORK/SKEL43/OBJ [--dry-run]
      [--sites decomp/skel43/ext2_sites.json] [--verbose]
"""
import argparse
import json
import os
import struct
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_HERE, "..", "skel27"))
sys.path.insert(0, _HERE)
import obj_gate    # omf_idx/_rd_idx (2-byte index law) + parse_obj rc gate
import fp_sidecar  # parse_records/emit_records/extdef_names/walk_fixupps

REC_FIXUPP = fp_sidecar.REC_FIXUPP   # 0x9C
REC_EXTDEF = fp_sidecar.REC_EXTDEF   # 0x8C
REC_LEDATA = fp_sidecar.REC_LEDATA   # 0xA0
REC_PUBDEF = 0x90
LOC_B0 = {3: 0xCC, 5: 0xD4, 2: 0xC8}  # M=1 (bit6 set) + loc, mpo9:8 or'd


def led_spans(recs):
    """[(dataoff, dlen)] per LEDATA record (segidx via the index law)."""
    spans = []
    for t, body in recs:
        if t == REC_LEDATA:
            _si, q = obj_gate._rd_idx(body, 0)
            off = struct.unpack_from("<H", body, q)[0]
            spans.append((off, len(body) - (q + 2)))
    return spans


def owning_fixupp(recs, k):
    """(ledata_index, fixupp_index_or_None): the FIXUPP record annotating
    LEDATA #k = the first FIXUPP between it and the next LEDATA
    (TASM emits FIXUPP after its LEDATA - the fp_sidecar law)."""
    lis = [i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA]
    li = lis[k]
    for j in range(li + 1, len(recs)):
        if recs[j][0] == REC_LEDATA:
            break
        if recs[j][0] == REC_FIXUPP:
            return li, j
    return li, None


def expect_sub(row, base, extidx):
    """Re-derive the subrecord from geometry; X-FIX vs the manifest bytes
    (the base-frozen falsifier guard: any drift fails LOUD here)."""
    mpo = row["mpo"]
    if mpo > 0x3FF:
        raise SystemExit(f"X-FIX: {row['stem']} mpo 0x{mpo:x} overflows "
                         "the 10-bit field")
    if row["route"] == "A":
        disp = (row["t2"] - base + 1) & 0xFFFF
        sub = (bytes([LOC_B0[row["st"]] | ((mpo >> 8) & 3), mpo & 0xFF,
                      0x50, 0x01]) + struct.pack("<H", disp)
               + b"\x70\x70")
    else:
        sub = (bytes([LOC_B0[row["st"]] | ((mpo >> 8) & 3), mpo & 0xFF,
                      0x56]) + obj_gate.omf_idx(extidx))
    if sub.hex() != row["sub"]:
        raise SystemExit(
            f"X-FIX: {row['stem']} mpo 0x{mpo:x}: computed subrecord "
            f"{sub.hex()} != manifest {row['sub']} (cell-base drift?)")
    return sub


def append_extdef(recs, name, expect_index, budget_max):
    """025 SS1 append law: one EXTDEF record before the first LEDATA.
    Returns the 1-based index (computed = count + 1) and whether the
    record was appended.  156 SS5 budget law: count + 1 <= budget_max.
    The 2-byte index law: the datum must be the omf_idx form (113 -> 1
    byte 0x71, asserted)."""
    have = []
    for t, body in recs:
        if t == REC_EXTDEF:
            have += fp_sidecar.extdef_names(body)
    if name in have:
        idx = have.index(name) + 1
        if idx != expect_index:
            raise SystemExit(
                f"X-FIX: EXTDEF {name} exists at index {idx}, manifest "
                f"expects {expect_index}")
        return idx, False
    if len(have) + 1 > budget_max:
        raise SystemExit(
            f"X-FIX: EXTDEF budget law: {len(have)} + 1 > {budget_max}")
    idx = len(have) + 1
    if idx != expect_index:
        raise SystemExit(
            f"X-FIX: computed EXTDEF index {idx} != manifest "
            f"{expect_index} (module EXTDEF drift?)")
    datum = obj_gate.omf_idx(idx)
    if len(datum) != 1:
        raise SystemExit(
            f"X-FIX: extidx {idx} encodes {datum.hex()} - not the "
            "1-byte datum the manifest subrecords were built for")
    nb = name.encode("latin1")
    body = bytes([len(nb)]) + nb + b"\x00"
    li0 = next(i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA)
    recs.insert(li0, [REC_EXTDEF, body])
    return idx, True


def mint_pubdef(recs, path, mint, base):
    """The ext31221fix mint_pubdef law (152 flavor): one relative PUBDEF
    record after the last EXTDEF; body [grp 0][segidx][len name][off16
    rel][type 0] with rel = iso_off - base (asserted vs the manifest
    rel_off - the base-frozen falsifier).  Idempotent on obj_gate pub
    names read from DISK (pre- or post-write state both fine: a landed
    mint is detected, never doubled)."""
    m = obj_gate.parse_obj(path)
    if mint["name"] in {nm for _sn, _off, nm in m.pubs}:
        return False
    rel = mint["iso_off"] - base
    if rel != mint["rel_off"]:
        raise SystemExit(
            f"X-FIX: mint rel 0x{rel:x} != manifest 0x{mint['rel_off']:x} "
            f"(cell-base drift for {mint['stem']})")
    if len(m.segdefs) != 1 or \
            next(iter(m.segdefs.values()))["name"] != mint["segname"]:
        raise SystemExit(f"X-FIX: {mint['stem']} segdefs != single "
                         f"{mint['segname']}")
    nb = mint["name"].encode("latin1")
    body = (bytes([mint["group"], mint["segidx"]]) + bytes([len(nb)]) + nb
            + struct.pack("<H", rel) + b"\x00")
    lei = max(i for i, (t, _b) in enumerate(recs) if t == REC_EXTDEF)
    recs.insert(lei + 1, [REC_PUBDEF, body])
    return True


def process_stem(path, stem, rows, rb, do_write, verbose):
    """One OBJ.  Returns (n_new, n_skip)."""
    data = open(path, "rb").read()
    recs = fp_sidecar.parse_records(data)
    base = None
    extidx = None
    if rb is not None and rb["extdef"]["stem"] == stem:
        extidx, _app = append_extdef(recs, rb["extdef"]["name"],
                                     rb["extdef"]["expect_index"],
                                     rb["extdef"]["budget_max"])
    n_new = n_skip = 0
    for row in rows:
        if base is None:
            base = BASES[row["stem"]]
        sub = expect_sub(row, base, extidx)
        spans = led_spans(recs)
        ks = [k for k, (lo, d) in enumerate(spans)
              if lo <= row["soff"] < lo + d]
        if len(ks) != 1:
            raise SystemExit(f"X-FIX: {stem} soff 0x{row['soff']:x} not "
                             f"in exactly one LEDATA chunk ({ks})")
        k = ks[0]
        if row["soff"] - spans[k][0] != row["mpo"]:
            raise SystemExit(
                f"X-FIX: {stem} soff 0x{row['soff']:x} routes to chunk "
                f"{k} dataoff 0x{spans[k][0]:x} but manifest mpo is "
                f"0x{row['mpo']:x}")
        li, fj = owning_fixupp(recs, k)
        if fj is not None:
            body = recs[fj][1]
            subs = list(fp_sidecar.walk_fixupps(body))
            mpos = [m for _p0, _l, _f, _e, m in subs]
            if row["mpo"] in mpos:
                p0, _l, _f, end, _m = subs[mpos.index(row["mpo"])]
                # the walk ends the DATA subrecord before the 70 70
                # THREAD pad (each pad byte parses as its own 1-byte
                # thread item) - compare the seat's full manifest span
                # including the pad
                pad = len(sub) - (end - p0)
                if pad >= 0 and body[p0:end + pad] == sub:
                    n_skip += 1
                    if verbose:
                        print(f"  {stem} mpo 0x{row['mpo']:x}: already "
                              "injected (idempotent skip)")
                    continue
                raise SystemExit(
                    f"X-FIX: {stem} mpo 0x{row['mpo']:x}: foreign "
                    f"subrecord {body[p0:end].hex()} at a manifest seat")
            recs[fj] = [REC_FIXUPP, body + sub]  # END append
        else:
            recs.insert(li + 1, [REC_FIXUPP, sub])
        n_new += 1
        if verbose:
            print(f"  {stem} chunk{k} mpo 0x{row['mpo']:x}: +"
                  f"{len(sub)} B {sub.hex()}")
    if rb is not None and rb["mint"]["stem"] == stem:
        if mint_pubdef(recs, path, rb["mint"], BASES[stem]):
            n_new += 1
            if verbose:
                print(f"  {stem}: minted PUBDEF {rb['mint']['name']} "
                      f"rel 0x{rb['mint']['rel_off']:x}")
    # LEDATA never touched (the DB-verbatim image law) - assert in-memory
    pre_leds = [b for t, b in fp_sidecar.parse_records(data)
                if t == REC_LEDATA]
    post_leds = [b for t, b in recs if t == REC_LEDATA]
    if pre_leds != post_leds:
        raise SystemExit(f"X-FIX: {stem}: LEDATA records changed")
    if do_write:
        out = fp_sidecar.emit_records(recs)
        open(path, "wb").write(out)
        # rc gate: obj_gate re-parse; ext index range law (021 SS3.1)
        o = obj_gate.parse_obj(path)
        for _seg, fxs in o.fixups.items():
            for fxr in fxs:
                if fxr[2] == "ext" and not (0 < fxr[3] <= len(o.extdefs)):
                    raise SystemExit(f"{stem}: obj_gate ext index out of "
                                     f"range after injection")
        if extidx is not None:
            if o.extdefs[extidx - 1] != rb["extdef"]["name"]:
                raise SystemExit(f"X-FIX: {stem}: EXTDEF readback "
                                 f"{o.extdefs[extidx - 1]!r}")
            got = {nm: (sn, off) for sn, off, nm in o.pubs}
            if rb["mint"]["stem"] == stem:
                sn, off = got[rb["mint"]["name"]]
                if sn != rb["mint"]["segname"] or \
                        off != rb["mint"]["rel_off"]:
                    raise SystemExit(f"X-FIX: {stem}: mint self-check "
                                     f"{rb['mint']['name']} -> "
                                     f"({sn}, {off:#x})")
    return n_new, n_skip


BASES = {}


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", required=True)
    ap.add_argument("--sites",
                    default=os.path.join(_HERE, "ext2_sites.json"))
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()
    man = json.load(open(a.sites))
    BASES.update({stem: c["base"] for stem, c in man["cells"].items()})
    rb = man.get("route_b")
    by_stem = {}
    for row in man["sites"]:
        by_stem.setdefault(row["stem"], []).append(row)
    total = skipped = 0
    for stem in sorted(by_stem):
        path = os.path.join(a.work, stem + ".OBJ")
        if not os.path.exists(path):
            raise SystemExit(f"X-FIX: {path} absent from --work tree")
        rows = by_stem[stem]
        if a.dry_run:
            base = BASES[stem]
            for row in rows:
                extidx = (rb["extdef"]["expect_index"]
                          if rb and rb["extdef"]["stem"] == stem else None)
                sub = expect_sub(row, base, extidx)
                print(f"  would inject {stem} mpo 0x{row['mpo']:x} "
                      f"soff 0x{row['soff']:x} route {row['route']} "
                      f"{sub.hex()}")
            if rb and rb["extdef"]["stem"] == stem:
                print(f"  would append EXTDEF {rb['extdef']['name']} "
                      f"idx {rb['extdef']['expect_index']} in {stem}")
            if rb and rb["mint"]["stem"] == stem:
                print(f"  would mint PUBDEF {rb['mint']['name']} rel "
                      f"0x{rb['mint']['rel_off']:x} in {stem}")
            total += len(rows)
            continue
        n, s = process_stem(path, stem, rows, rb, True, a.verbose)
        total += n
        skipped += s
        print(f"  {stem}: {n} injected, {s} idempotent skip "
              f"({len(rows)} manifest rows)")
    if a.dry_run:
        print(f"ext2fix (dry-run): {total} site(s) across "
              f"{len(by_stem)} stem(s)")
    else:
        print(f"ext2fix: {total} injection(s), {skipped} idempotent "
              "skip(s)")


if __name__ == "__main__":
    main()
