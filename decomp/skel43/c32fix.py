#!/usr/bin/env python3
"""c32fix.py - the U-C32 PTR32 species rewriter (session 47, 162 SS6
unit #2; CEO redesign 2026-10-29).  Host-side ONLY, add-on to the
RUN43.SH host window.

The 58 manifest rows (decomp/skel43/c32_sites.json, per-binary seat lists
per 162 SS3: 29 H + 29 U = ords 31:6 32:6 35:2 38:2 40:13 each) are the
FM-C seats where the skeleton wanted a PTR32 (huge/far-pointer) fixup
but TASM's emitted fixup is its loc2 BASE fd-0x54 SEGDEF own-segment
form (the "TASM cannot be coaxed into loc5" wall, st5_sidecar.py:7):
NE renders (2,0,0,seg,lit0+base) where the iso demands
(5,0,0,seg,seat-0x22/-0x2C).

THE REWRITE (CEO redesign law: own-segment target, ZERO EXTDEF, zero
budget): per seat, REPLACE the TASM subrecord in place with the
fd50-self PTR32 form (163 SS5 route-A law; st2a0/166 emission; boot-47
live on the ext2fix st5 rows):

    OLD (TASM): [0xC8|(mpo>>8)&3][mpo&0xFF][0x54][segidx]           (4 B)
    NEW:        [0xD4|(mpo>>8)&3][mpo&0xFF][0x50][segidx][disp16]   (6 B)

  - b0 bit6 stays SET (M=1 segment-relative), loc 2 -> 5 (PTR32);
  - fd 0x50 = frame-of-target SEGDEF datum + disp16 (the obj_gate
    band-7 Borland law; fd 0x52 would EXTDEF-resolve the datum - the
    ext16fix F1 rig law - so the own-segment zero-EXTDEF target rides
    fd 0x50; frame method 5 = frame-of-target = the own segment);
  - disp = (iso_t2 - word_seat - cell_base) & 0xFFFF: TLINK renders
    t2 = (word_seat + cell_base + disp) & 0xFFFF (the 185 additive
    seat-ledword law, no -1; word_seat = the LEDATA image word at the
    seat, 0x0000 on all 58 rows -> the shipped disp is byte-stable)
    -> t2 = iso_t2 EXACT, NE (5,0,0,seg,t2) == the iso row on all 58
    seats.  The manifest word is asserted against the live OBJ every
    run (the stale-word falsifier).
  - segidx datum via obj_gate.omf_idx (the 2-byte index law); the
    cells are single-SEGDEF (idx 1, asserted by the generator).

The FIXUPP record re-emits with correct length + checksum
((-sum(body)) & 0xFF, fp_sidecar.emit_records).  LEDATA records are
NEVER touched (the DB-verbatim image law, asserted in memory).
Subrecords keep their in-record position (splice, ascending-mpo order
preserved - TASM convention).  The 12 seats whose new PTR32 span
overlaps a +3 neighbour POINTER row are the vendor's own overlap (the
iso NE tables carry the same pair; the generator allows a neighbour
ONLY when the iso itself has a row at that soff).

Idempotence: site-keyed (stem, mpo) - a second run rewrites 0.  A seat
whose walked bytes equal neither the manifest old nor new form X-FIXes
(foreign fixup = never silently replaced; the all-or-nothing per-seat
law).  A seat ABSENT from every owning FIXUPP record X-FIXes too -
except rows the manifest marks optional (per-binary drift, 162 SS3),
reported as absent-optional, rc 0.  Geometry is base-frozen: disp is
re-derived from the manifest cell base every run and X-FIXed against
the manifest bytes.  EXTDEF counts are asserted UNCHANGED per stem
(the zero-delta law; the 156 SS5 budget law is vacuous-true with no
append).  OBJ stems absent from --work are counted and reported (the
injector processes whatever the tree contains).

Usage:
  python3 decomp/skel43/c32fix.py --work $WORK/SKEL43/OBJ [--dry-run]
      [--sites decomp/skel43/c32_sites.json] [--verbose]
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
import fp_sidecar  # parse_records/emit_records/walk_fixupps

REC_FIXUPP = fp_sidecar.REC_FIXUPP   # 0x9C
REC_EXTDEF = fp_sidecar.REC_EXTDEF   # 0x8C
REC_LEDATA = fp_sidecar.REC_LEDATA   # 0xA0


def led_spans(recs):
    """[(dataoff, dlen, data_start)] per LEDATA record."""
    spans = []
    for t, body in recs:
        if t == REC_LEDATA:
            _si, q = obj_gate._rd_idx(body, 0)
            off = struct.unpack_from("<H", body, q)[0]
            spans.append((off, len(body) - (q + 2), q + 2))
    return spans


def owning_fixupps(recs, li):
    """Indices of EVERY FIXUPP record between LEDATA #li and the next
    LEDATA (TASM emits several per data record - the FM-C seats live in
    the batch record, not necessarily the first)."""
    out = []
    for j in range(li + 1, len(recs)):
        if recs[j][0] == REC_LEDATA:
            break
        if recs[j][0] == REC_FIXUPP:
            out.append(j)
    return out


def seat_hits(recs, li, mpo):
    """[(rec_idx, p0, end, bytes, loc, fd)] for every subrecord anchored
    at mpo across the owning FIXUPP records."""
    hits = []
    for fj in owning_fixupps(recs, li):
        body = recs[fj][1]
        for p0, loc, _fd, end, mp in fp_sidecar.walk_fixupps(body):
            if mp == mpo:
                hits.append((fj, p0, end, body[p0:end], loc, _fd))
    return hits


def expect_forms(row, cells):
    """Re-derive (old, new) from geometry; X-FIX vs the manifest bytes
    (the base-frozen falsifier guard: any drift fails LOUD here).
    185 additive ledword law (no -1): the loc5 fd50-self PTR32 render
    is t2 = (word_seat + base + disp) & 0xFFFF (word_seat = the LEDATA
    image word at the seat, carried per manifest row and asserted
    against the live OBJ in process_stem; 0x0000 on all 58 rows ->
    disp = (t2 - base) & 0xFFFF reproduces the shipped bytes)."""
    mpo = row["mpo"]
    if mpo > 0x3FF:
        raise SystemExit(f"X-FIX: {row['stem']} mpo 0x{mpo:x} overflows "
                         "the 10-bit field")
    if "word" not in row:
        raise SystemExit(f"X-FIX: {row['stem']} mpo 0x{mpo:x}: manifest "
                         "row lacks the 185 'word' field - re-run "
                         "gen_c32_sites.py")
    word = row["word"]
    segidx = cells[row["stem"]]["segidx"]
    old = bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF, 0x54]) \
        + obj_gate.omf_idx(segidx)
    disp = (row["t2"] - word - row["base"]) & 0xFFFF
    if not (0 <= disp <= 0xFFFF):
        raise SystemExit(f"X-FIX: {row['stem']} mpo 0x{mpo:x}: disp "
                         f"0x{disp:x} out of range")
    new = bytes([0xD4 | ((mpo >> 8) & 3), mpo & 0xFF, 0x50]) \
        + obj_gate.omf_idx(segidx) + struct.pack("<H", disp)
    if old.hex() != row["old"] or new.hex() != row["new"]:
        raise SystemExit(
            f"X-FIX: {row['stem']} mpo 0x{mpo:x}: computed old/new "
            f"{old.hex()}/{new.hex()} != manifest {row['old']}/"
            f"{row['new']} (cell-base drift?)")
    return old, new


def process_stem(path, stem, rows, cells, do_write, verbose):
    """One OBJ.  Returns (n_new, n_skip, n_opt_absent)."""
    data = open(path, "rb").read()
    recs = fp_sidecar.parse_records(data)
    n_extdef_pre = sum(len(fp_sidecar.extdef_names(b)) for t, b in recs
                       if t == REC_EXTDEF)
    n_new = n_skip = n_opt = 0
    for row in rows:
        old, new = expect_forms(row, cells)
        spans = led_spans(recs)
        ks = [k for k, (lo, d, _s) in enumerate(spans)
              if lo <= row["soff"] - row["base"] < lo + d]
        if len(ks) != 1:
            raise SystemExit(f"X-FIX: {stem} soff {row['soff']:#x} not in "
                             f"exactly one LEDATA chunk ({ks})")
        k = ks[0]
        li = [i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA][k]
        mpo = row["soff"] - row["base"] - spans[k][0]
        if mpo != row["mpo"]:
            raise SystemExit(
                f"X-FIX: {stem} soff {row['soff']:#x} routes to chunk {k} "
                f"dataoff {spans[k][0]:#x} but manifest mpo is "
                f"0x{row['mpo']:x}")
        # 185 word law: the live LEDATA image word at the seat must
        # equal the manifest row word (TLINK renders it additively)
        lbody = recs[li][1]
        ds = spans[k][2]
        if ds + mpo + 2 > len(lbody):
            raise SystemExit(f"X-FIX: {stem} mpo 0x{mpo:x}: seat word "
                             "runs past the LEDATA record end")
        word_live = struct.unpack_from("<H", lbody, ds + mpo)[0]
        if word_live != row["word"]:
            raise SystemExit(
                f"X-FIX: {stem} mpo 0x{mpo:x}: live LEDATA word "
                f"{word_live:#06x} != manifest word {row['word']:#06x} "
                "(stale manifest? re-run gen_c32_sites.py)")
        hits = seat_hits(recs, li, mpo)
        if len(hits) > 1:
            raise SystemExit(f"X-FIX: {stem} mpo 0x{mpo:x}: {len(hits)} "
                             "subrecords anchor the seat")
        if not hits:
            if row["optional"]:
                n_opt += 1
                print(f"  {stem} mpo 0x{mpo:x}: absent-optional (manifest "
                      "flag)")
                continue
            raise SystemExit(f"X-FIX: {stem} mpo 0x{mpo:x}: no subrecord "
                             "at a manifest seat (never silent-skip)")
        fj, p0, end, cur, loc, fd = hits[0]
        if cur == new:
            n_skip += 1
            if verbose:
                print(f"  {stem} mpo 0x{mpo:x}: already rewritten "
                      "(idempotent skip)")
            continue
        if cur != old or loc != 2 or fd != 0x54:
            raise SystemExit(
                f"X-FIX: {stem} mpo 0x{mpo:x}: foreign subrecord "
                f"{cur.hex()} (loc{loc} fd {fd:#04x}) at a manifest seat")
        body = recs[fj][1]
        recs[fj] = [REC_FIXUPP, body[:p0] + new + body[end:]]
        n_new += 1
        if verbose:
            print(f"  {stem} mpo 0x{mpo:x}: {cur.hex()} -> {new.hex()} "
                  "in place")
    # EXTDEF zero-delta law (156 SS5 budget vacuous-true: no append)
    n_extdef_post = sum(len(fp_sidecar.extdef_names(b)) for t, b in recs
                        if t == REC_EXTDEF)
    if n_extdef_post != n_extdef_pre or \
            n_extdef_pre != cells[stem]["extdefs"]:
        raise SystemExit(
            f"X-FIX: {stem}: EXTDEF count {n_extdef_pre} -> "
            f"{n_extdef_post} (manifest {cells[stem]['extdefs']}) - the "
            "zero-delta law forbids appends here")
    # LEDATA never touched (the DB-verbatim image law) - assert in-memory
    pre_leds = [b for t, b in fp_sidecar.parse_records(data)
                if t == REC_LEDATA]
    post_leds = [b for t, b in recs if t == REC_LEDATA]
    if pre_leds != post_leds:
        raise SystemExit(f"X-FIX: {stem}: LEDATA records changed")
    if do_write and n_new:
        out = fp_sidecar.emit_records(recs)
        open(path, "wb").write(out)
        # rc gate: obj_gate re-parse; every seat must surface as
        # (rel, span 4, seg, segidx) - the loc5 PTR32 readback law
        o = obj_gate.parse_obj(path)
        segidx = cells[stem]["segidx"]
        fxs = {(rel, span, tk, ti) for _seg, lst in o.fixups.items()
               for rel, span, tk, ti in lst}
        for row in rows:
            rel = row["soff"] - row["base"]
            if (rel, 4, "seg", segidx) not in fxs:
                raise SystemExit(f"X-FIX: {stem} rel {rel:#x}: no loc5 "
                                 "span-4 SEGDEF fixup after rewrite")
    return n_new, n_skip, n_opt


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", required=True)
    ap.add_argument("--sites",
                    default=os.path.join(_HERE, "c32_sites.json"))
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()
    man = json.load(open(a.sites))
    cells = man["cells"]
    by_stem = {}
    for row in man["sites"]:
        by_stem.setdefault(row["stem"], []).append(row)
    total = skipped = opt_absent = absent_stems = 0
    for stem in sorted(by_stem):
        path = os.path.join(a.work, stem + ".OBJ")
        rows = by_stem[stem]
        if not os.path.exists(path):
            absent_stems += len(rows)
            print(f"  {stem}: {len(rows)} manifest row(s) - OBJ absent "
                  "from --work tree (reported, skipped)")
            continue
        if a.dry_run:
            for row in rows:
                _old, new = expect_forms(row, cells)
                print(f"  would rewrite {stem} mpo 0x{row['mpo']:x} "
                      f"soff {row['soff']:#x} {row['old']} -> {new.hex()}")
            total += len(rows)
            continue
        n, s, o = process_stem(path, stem, rows, cells, True, a.verbose)
        total += n
        skipped += s
        opt_absent += o
        print(f"  {stem}: {n} rewritten, {s} idempotent skip"
              + (f", {o} absent-optional" if o else "")
              + f" ({len(rows)} manifest rows)")
    if a.dry_run:
        print(f"c32fix (dry-run): {total} site(s) across "
              f"{len(by_stem)} stem(s)")
    else:
        print(f"c32fix: {total} rewrite(s), {skipped} idempotent skip(s)"
              + (f", {opt_absent} absent-optional" if opt_absent else "")
              + (f", {absent_stems} row(s) on absent stems"
                 if absent_stems else ""))


if __name__ == "__main__":
    main()
