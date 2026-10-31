#!/usr/bin/env python3
"""ext40disp.py - the ord-40 dropped-disp EXTDEF restorer (unit U-B).

Restores the dropped disp16 on the 6 parked loc3 fd-0x56 EXTDEF rows
(ord 40, FM-D group D-b, 162-fmcensus-300 SS4/SS6 unit 4: 3 H + 3 U
stems, seats 0x63/0x1a8/0x2ae/0x390/0xd66/0x306a).  The parked
subrecords bind the CORRECT EXTDEF (@Op1_48a6$qnv / @Op1_15d2$qnv /
@Op1_328d$qnv) but carry NO displacement datum, so the NE row renders
tgt = pubaddr exactly where the vendor row is pubaddr + offset
(0x9c/0x650/0x6f0).  The vendor targets are NOT publics - the offset
must ride the fixup's disp16.

REWRITE LAW (re-derived from ext35fix.py's proven V1/V2 subrecord
assembly, ext35fix.py:134-141):
  - parked form: b0 = 0xCC | ((mpo>>8)&3) (M=1, loc=3, :135,43),
    fd 0x56 = F0 frame5 T0 P1 targ2 -> target method 6 = EXTDEF
    index datum, P=1 = NO displacement (span 3 + omf_idx(extidx);
    021-ord1-addbit5 SS2 matrix row 1).  frame5 = "target's frame"
    is REQUIRED here: the demander cells live in seg 40 but the
    EXTDEF publics live in seg 1 (no frame datum, tgtA = 1 == iso).
  - restamped form: fd' = (0x56 & 0xF8) | 0x02 = 0x52 - the F8 mask
    drops the P bit (a disp datum now follows the index), |0x02
    keeps target method 2 = EXTDEF index + disp16.  This is V1's
    target half (bytes([b0, mpo&0xFF, fd]) + omf_idx(extidx) +
    struct.pack("<H", disp)) with frame5 kept instead of V1's
    frame0+segidx datum (V1 was same-seg; ours is cross-seg - a
    frame0 datum would need a SEG40C-owned SEGDEF for seg 1, which
    the cells do not carry, and would render tgtA = 40 != iso).
  - RENDER LAW (boot-49b LIVE re-probe): loc3 T2-EXTDEF disp16 rows
    render tgtB = pubaddr + disp EXACT - the 6 U-B seats measured
    cand = pubaddr + 0x9d = iso + 1 under the +1 manifest.  The
    ext35fix.py:25-27 "-1 fold, +1 compensates" law is probe-
    specific to ITS species (loc5/V1 forms); the live 7.1.30.1
    chain for these seats has NO fold.  Therefore disp = T -
    pubaddr: 0x9c x4, 0x650, 0x6f0 (162 SS6 unit 4, manifest
    RE-PINNED 2026-10-30).  The P=1 parked form renders pubaddr
    EXACT (the pre-U-B C rows) - consistent: parked = pubaddr,
    restamped = pubaddr + disp.
  - index datum: obj_gate.omf_idx (obj_gate.py:147-151), the 2-byte
    OMF index law (2 bytes iff >= 0x80).  The 12 seats measured
    1-byte (extidx 2/3/6), encoded via omf_idx at run time.
  - WALK LAW: fp_sidecar.walk_fixupps consumes the disp16 for fd
    0x52 (:120) - idempotence reads the full 6-B form; the 2-B legal
    THREAD tail [0x70,0x70] (bit6=1, no datum) rides AFTER it per
    the 021 SS3.1 obj_gate walker law (the gate's walker never
    consumes a P=0 displacement; dlo 0x9d/0xf1 carry bit 7; the pad
    is render-neutral, X2 rig-proven).

Per manifest row: locate the owning LEDATA chunk (soff - cell base =
dataoff + mpo), walk the owning FIXUPP record, require EXACTLY the
parked form at mpo (F-SEAT / X-FIX otherwise), splice the restamped
form in-record at the walked span (order-preserving; LEDATA and every
other subrecord byte untouched), recompute record lengths + checksums
(fp_sidecar.emit_records), and self-check via obj_gate.parse_obj.
Idempotent: the restamped form at the seat -> skip; injected twice ==
no-op.  H and U twins share one manifest (rows verified identical,
ground probe; the canonical fm rows are IDENTICAL H vs U per 162 SS3).

Usage:
  python3 decomp/skel43/ext40disp.py --work .vm/work/SKEL43/OBJ [--dry]
      [--sites decomp/skel43/ext40_sites.json] [--verbose]
"""
import argparse
import json
import os
import struct
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_HERE, "..", "skel27"))
sys.path.insert(0, _HERE)
import obj_gate    # omf_idx/_rd_idx (2-byte index law) + parse_obj gate
import fp_sidecar  # parse_records/emit_records/extdef_names/walk_fixupps

REC_FIXUPP = fp_sidecar.REC_FIXUPP   # 0x9C
REC_EXTDEF = fp_sidecar.REC_EXTDEF   # 0x8C
REC_LEDATA = fp_sidecar.REC_LEDATA   # 0xA0
PARKED_FD = 0x56                     # F5 T2 P1: EXTDEF, no disp
DISP_FD = (PARKED_FD & 0xF8) | 0x02  # 0x52: F5 T2 P0: EXTDEF + disp16
THREAD_PAD = b"\x70\x70"             # 021 SS3.1 walk-law pad


def led_spans(recs):
    """[(dataoff, dlen)] per LEDATA record (segidx via the index law)."""
    spans = []
    for t, body in recs:
        if t == REC_LEDATA:
            _si, q = obj_gate._rd_idx(body, 0)
            off = struct.unpack_from("<H", body, q)[0]
            spans.append((off, len(body) - (q + 2)))
    return spans


def owning_fixupps(recs, k):
    """[fixupp_index, ...]: EVERY FIXUPP record annotating LEDATA #k
    (TASM emits MULTIPLE FIXUPP records per LEDATA chunk - measured:
    H000006A chunk 0 carries recs 13/14/15, the parked seat riding the
    last; the seat search must sweep them all)."""
    lis = [i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA]
    li = lis[k]
    hi = lis[k + 1] if k + 1 < len(lis) else len(recs)
    return [j for j in range(li + 1, hi) if recs[j][0] == REC_FIXUPP]


def expect_form(row, extidx):
    """The restamped 6-B subrecord, re-derived from geometry:
    [b0|mpo9:8][mpo7:0][0x52][omf_idx extidx][disp16]  (X-FIX guard:
    the manifest b0/disp/extidx must equal this derivation)."""
    mpo = row["mpo"]
    if mpo > 0x3FF:
        raise SystemExit(f"X-FIX: {row['stem']} mpo 0x{mpo:x} overflows "
                         "the 10-bit field")
    form = (bytes([0xCC | ((mpo >> 8) & 3), mpo & 0xFF, DISP_FD])
            + obj_gate.omf_idx(extidx) + struct.pack("<H", row["disp"]))
    if form.hex() != row["restamp"]:
        raise SystemExit(
            f"X-FIX: {row['stem']} mpo 0x{mpo:x}: computed restamp "
            f"{form.hex()} != manifest {row['restamp']} (manifest "
            "drift?)")
    return form


def process_stem(path, stem, rows, cell, do_write, verbose):
    """One OBJ.  Returns (n_new, n_skip)."""
    data = open(path, "rb").read()
    recs = fp_sidecar.parse_records(data)
    base = cell["base"]
    have = []
    for t, body in recs:
        if t == REC_EXTDEF:
            have += fp_sidecar.extdef_names(body)
    n_new = n_skip = 0
    for row in rows:
        rel = row["soff"] - base
        spans = led_spans(recs)
        ks = [k for k, (lo, d) in enumerate(spans) if lo <= rel < lo + d]
        if len(ks) != 1 or rel - spans[ks[0]][0] != row["mpo"]:
            raise SystemExit(
                f"F-SEAT: {stem} seat 0x{row['soff']:x} does not route "
                f"to mpo 0x{row['mpo']:#x} via chunk {ks} (cell-base "
                "drift?)")
        if row["extdef"] not in have:
            raise SystemExit(
                f"X-EXTDEF: {stem}: EXTDEF {row['extdef']} absent")
        live = have.index(row["extdef"]) + 1
        if live != row["extidx"]:
            raise SystemExit(
                f"X-EXTDEF: {stem}: live idx {live} != manifest "
                f"{row['extidx']} (module EXTDEF drift?)")
        form = expect_form(row, live)
        fjs = owning_fixupps(recs, ks[0])
        if not fjs:
            raise SystemExit(
                f"F-SEAT: {stem}: no FIXUPP record annotates chunk "
                f"{ks[0]} (parked seat missing)")
        hits = []
        for fj in fjs:
            for sub in fp_sidecar.walk_fixupps(recs[fj][1]):
                if sub[4] == row["mpo"]:
                    hits.append((fj,) + sub)
        if len(hits) != 1:
            raise SystemExit(
                f"F-SEAT: {stem} mpo 0x{row['mpo']:x}: {len(hits)} "
                "subrecord hit(s) across "
                f"{len(fjs)} FIXUPP record(s) - parked seat missing")
        fj, p0, loc, fd, end, _m = hits[0]
        if loc != 3:
            raise SystemExit(
                f"X-FIX: {stem} mpo 0x{row['mpo']:x}: loc {loc} != 3")
        cur = recs[fj][1][p0:end]
        if cur == form:
            n_skip += 1
            if verbose:
                print(f"  {stem} mpo 0x{row['mpo']:x}: already "
                      "restamped (idempotent skip)")
            continue
        if fd == DISP_FD:
            raise SystemExit(
                f"X-FIX: {stem} mpo 0x{row['mpo']:x}: disp-bearing "
                f"{cur.hex()} != manifest {form.hex()} (disp drift?)")
        if fd != PARKED_FD:
            raise SystemExit(
                f"X-FIX: {stem} mpo 0x{row['mpo']:x}: foreign "
                f"subrecord fd {fd:#x} {cur.hex()} at a manifest seat")
        if cur.hex() != row["parked"]:
            raise SystemExit(
                f"X-FIX: {stem} mpo 0x{row['mpo']:x}: parked "
                f"{cur.hex()} != manifest {row['parked']}")
        # INJECT: order-preserving in-record splice (+2 disp bytes +
        # the 2-B walk pad); LEDATA untouched, all other subrecord
        # bytes preserved verbatim
        body = recs[fj][1]
        recs[fj] = [REC_FIXUPP,
                    body[:p0] + form + THREAD_PAD + body[end:]]
        n_new += 1
        if verbose:
            print(f"  {stem} chunk{ks[0]} mpo 0x{row['mpo']:x}: "
                  f"{cur.hex()} -> {form.hex()}+7070 (disp "
                  f"0x{row['disp']:x})")
    # LEDATA never touched (the DB-verbatim image law) - assert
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
                    raise SystemExit(f"{stem}: obj_gate ext index out "
                                     "of range after restamp")
        # readback: every seat walks the exact restamped form
        recs2 = fp_sidecar.parse_records(open(path, "rb").read())
        for row in rows:
            spans = led_spans(recs2)
            rel = row["soff"] - base
            k = [i for i, (lo, d) in enumerate(spans)
                 if lo <= rel < lo + d][0]
            got = None
            for fj2 in owning_fixupps(recs2, k):
                for p0, loc, fd, end, m in \
                        fp_sidecar.walk_fixupps(recs2[fj2][1]):
                    if m == row["mpo"]:
                        if got is not None:
                            raise SystemExit(
                                f"X-FIX: {stem}: readback mpo dup")
                        got = (fj2, p0, loc, fd, end)
            if got is None:
                raise SystemExit(f"X-FIX: {stem}: readback mpo missing")
            fj2, p0, loc, fd, end = got
            cur = recs2[fj2][1][p0:end]
            form = expect_form(row, row["extidx"])
            if loc != 3 or fd != DISP_FD or cur != form:
                raise SystemExit(
                    f"X-FIX: {stem}: readback {cur.hex()} != "
                    f"{form.hex()}")
            if recs2[fj2][1][end:end + 2] != THREAD_PAD:
                raise SystemExit(f"X-FIX: {stem}: readback pad missing")
    return n_new, n_skip


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", required=True)
    ap.add_argument("--sites",
                    default=os.path.join(_HERE, "ext40_sites.json"))
    ap.add_argument("--dry", "--dry-run", action="store_true",
                    dest="dry")
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()
    man = json.load(open(a.sites))
    by_stem = {}
    for row in man["sites"]:
        by_stem.setdefault(row["stem"], []).append(row)
    total = skipped = 0
    for stem in sorted(by_stem):
        path = os.path.join(a.work, stem + ".OBJ")
        if not os.path.exists(path):
            raise SystemExit(f"X-FIX: {path} absent from --work tree")
        rows = by_stem[stem]
        if a.dry:
            for row in rows:
                form = expect_form(row, row["extidx"])
                print(f"  would restamp {stem} mpo 0x{row['mpo']:x} "
                      f"soff 0x{row['soff']:x} extdef "
                      f"{row['extdef_map']} disp 0x{row['disp']:x} "
                      f"{row['parked']} -> {form.hex()}+7070")
            total += len(rows)
            continue
        n, s = process_stem(path, stem, rows, man["cells"][stem],
                            True, a.verbose)
        total += n
        skipped += s
        print(f"  {stem}: {n} restamped, {s} idempotent skip "
              f"({len(rows)} manifest rows)")
    if a.dry:
        print(f"ext40disp (dry): {total} site(s) across "
              f"{len(by_stem)} stem(s)")
    else:
        print(f"ext40disp: {total} restamp(s), {skipped} idempotent "
              "skip(s)")


if __name__ == "__main__":
    main()
