#!/usr/bin/env python3
"""x_sidecar.py - the XLane1628 (02 04) additive-OFFSET FIXUPP injector.

The iso segs 2-42 carry `f2=0x04` (alg0+additive) 16-bit records whose
image word stays 00 00 (readout 087: the loader adds tgtB; the value
rides the record).  No TASM data-row form renders that class
(`DW OFFSET` folds same-module and bakes cross-module; measured on the
boot-7 link), so the records ride a host-side FIXUPP sidecar - the
054/079 fp_sidecar pathway, with the BCC BASE16 flavor:

    FIXUPP subrecord = [0x88 | (mpo >> 8), mpo & 0xFF, 0x56, extdef_idx]

(loc=2 BASE16, fixdata 0x56 = frame-method 5 "target's frame" + target
method EXTDEF).  Evidence: (a) the same flavor with an import EXTDEF
boot-rendered `02 01 modref ord` on the skel43 boot-7 link (the
__FPMATH SEG-half canary); (b) the skel27 O53T25A-class BCC OBJs carry
exactly this flavor at the vt rows that boot-rendered the iso-exact
`02 04 seg off` tuples (12/12 tuple matches on MAIN16 boot-15).

The EXTDEF name is the cell-row provider name `@OpN_off$qnv` - the
public that xauthor.py minted at the target offset.  Cell image bytes
are NEVER touched (the injector appends EXTDEF + FIXUPP records only),
so the class carries zero image risk: worst case at a boot is a wrong
record tuple (fixdiff form rows), never byte drift.

Plain-class seats (readout 002 closure, ord 24, 2 sites/side): iso
wants the TARGET-plain row `02 00 <seg> <off>` with the add bit CLEAR
(readout 021).  These seats PRE-carry their provider fd54
additive-render subrecord `[89|hi, lo, 54, 01]` (boot-63 rendered NE
`02 04 seg <group base>`), so the plain path SPLICES that 4-B
subrecord in-record to the boot-40-proven form
    `[C4|hi, lo, 50, 01, dlo, dhi, 70 70]` - loc=1, fixdata 0x50 = F5/
T0 SEGDEF P=0 + disp16, the `70 70` THREAD pad being the 021 walk law
(obj_gate and TLINK both resync on it, 021 sec 3.1).  Render
arithmetic (185 seat-ledword law; 021 sec 2's "-1" is its word=0xFFFF
case): t2 = word + cell_start + disp16 with the word read LIVE from
the LEDATA, so disp16 = (tgt - word - cell_start) & 0xFFFF.  A
`plain: true` site in x_sites.json
carries NO sym/EXTDEF: the target is the cell's own SEGDEF (the NE
ordinal rides the SEGDEF link - boot-63 rendered these very segidx-01
datums as t1=24).  Per-site pred==iso assert (read-only
fixdiff.load_ne, the comp_fix/ua2_fix verify style): the iso row at
(side, ord, soff) must be exactly (f1 02, f2 00, t1, t2).  Only the
spliced FIXUPP body grows (+4 B per seat); LEDATA and EXTDEF planes
are untouched, so no LEDATA geometry changes.

Manifest: decomp/skel43/x_sites.json (xauthor.py) - sites in ISO record
order; the injector preserves that order (the 080 order law) by
emitting one FIXUPP record per hosting LEDATA with subrecords in
manifest order.

Usage (CEO wiring, the RUN43.SH host window, AFTER fp_sidecar.py):
    python3 decomp/skel43/x_sidecar.py --work $WORK/SKEL43/OBJ
"""
import argparse
import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fp_sidecar  # parse_records/emit_records/name_rec/extdef_names
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
import obj_gate  # parse_obj self-check


def inject(path, stem, man, iso_dir=None, plain_only=False,
           include_plain=False):
    stem_ent = man["stems"][stem]
    sites = sorted(stem_ent["sites"], key=lambda s: s["idx"])
    cell_start = stem_ent["cell_start"]
    plain_sites = [s for s in sites if s.get("plain")]
    add_sites = [s for s in sites if not s.get("plain")]
    if plain_only:
        # boot-64 law (CEO): the plain seat's provider fd54 record is
        # authored by a LATE window injector (the live fresh tree has
        # no record at the seat - boot-64 X-INJ fatal "matched 0
        # FIXUPP records"; the 005 sim ran on the post-stamp tree
        # where it exists). The plain splice therefore runs as its OWN
        # late pass (RUN43.SH, post-injectors, pre-vintage gate);
        # plain_only skips the additive pass entirely.
        add_sites = []
    elif not include_plain:
        # boot-64 window law (CEO): the default window pass is
        # ADDITIVE-ONLY - the plain seats' provider fd54 records do
        # not exist on the fresh tree (boot-64 X-INJ fatal); the
        # plain class rides the dedicated late --plain-only pass.
        # include_plain (--all) = the 005 sim full standalone pass.
        plain_sites = []
    data = open(path, "rb").read()
    recs = fp_sidecar.parse_records(data)

    old_exts = []
    for t, body in recs:
        if t == fp_sidecar.REC_EXTDEF:
            old_exts += fp_sidecar.extdef_names(body)
    idx = {nm: i + 1 for i, nm in enumerate(old_exts)}
    want = [s["sym"] for s in add_sites]
    need = [nm for nm in want if nm not in idx]
    for nm in need:
        idx[nm] = len(old_exts) + 1 + need.index(nm)

    # refuse double injection: any existing fixup at a site offset.
    # SKIP the stem (idempotent no-op) - do NOT abort the run (the fp
    # Sidecar law, 110: a whole-run exit here kills the window and
    # leaves later steps unrun).
    # The guard is ADDITIVE-scoped: a plain-class seat lawfully
    # pre-carries its provider fd54 fixup (the splice target), so it
    # must never trip the refusal; splice_plain owns plain idempotence.
    m = obj_gate.parse_obj(path)
    site_rels = {s["soff"] - cell_start for s in add_sites}
    for seg_i, fxs in m.fixups.items():
        for fx in fxs:
            if fx[0] in site_rels:
                print(f"{os.path.basename(path)}: fixup already at "
                      f"{fx[0]:#x} - stem already injected, skipped")
                return 0

    ledatas = [k for k, (t, _) in enumerate(recs) if t == fp_sidecar.REC_LEDATA]
    assert ledatas, f"{path}: no LEDATA"

    # plain-class splice first (in-buffer, in-record; LEDATA and EXTDEF
    # planes untouched - the 021 boot-40 law, see splice_plain)
    spliced = skipped = 0
    if plain_sites:
        recs, spliced, skipped = splice_plain(recs, path, stem_ent,
                                              plain_sites, cell_start,
                                              iso_dir)

    by_rec = {}
    for s in add_sites:
        cellrel = s["soff"] - cell_start
        placed = False
        for k in ledatas:
            body = recs[k][1]
            segidx = body[0]
            off = struct.unpack("<H", body[1:3])[0]
            dat = body[3:]
            if off <= cellrel < off + len(dat):
                mpo = cellrel - off
                assert mpo < 0x400, f"{path}: mpo {mpo:#x} >= 0x400"
                assert dat[mpo:mpo + 2] == b"\x00\x00", (
                    f"{path}: LEDATA bytes at {cellrel:#x} != 00 00 "
                    f"(iso additive-image law)")
                by_rec.setdefault(k, []).append((mpo, s))
                placed = True
                break
        assert placed, (f"{path}: site {s['soff']:#06x} outside every "
                        f"LEDATA")

    # FIXUPP records right after their LEDATA (walk backwards so the
    # insertion offsets stay valid; subrecords in manifest = iso order)
    # b0 = 0xC8: M=1 SEGMENT-RELATIVE (was 0x88 = M=0 self-relative,
    # which only computes for same-segment targets; every cross-segment
    # row died in "Fixup overflow" once its target resolved - 110).
    # fd 0x56 = frame method 5 (target's frame) + EXTDEF target, so the
    # rendered NE tuple = seg-relative 16-bit offset to the row - the
    # fp_sidecar hint law (0xC4/0x46) with the x loc.
    for k in sorted(by_rec, reverse=True):
        subs = bytearray()
        for mpo, s in sorted(by_rec[k], key=lambda x: x[0]):
            subs += (bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF, 0x56])
                     + fp_sidecar.omf_idx(idx[s["sym"]]))
        if subs:
            recs[k + 1:k + 1] = [[fp_sidecar.REC_FIXUPP, bytes(subs)]]

    # EXTDEF record before the first LEDATA (read-time ordinal law)
    if need:
        insert_pos = min(ledatas)
        recs[insert_pos:insert_pos] = [fp_sidecar.name_rec(need)]

    if not (by_rec or need or spliced):
        # idempotent no-op: nothing to append/insert/splice - never
        # rewrite the OBJ (byte-identity discipline)
        print(f"{os.path.basename(path)}: plain {skipped}/"
              f"{len(plain_sites)} already spliced, 0 (02 04) appends "
              f"- no-op")
        return skipped
    out = fp_sidecar.emit_records(recs)
    open(path, "wb").write(out)

    # self-check via the repo parser
    m2 = obj_gate.parse_obj(path)
    got = {}
    for seg_i, fxs in m2.fixups.items():
        for fx in fxs:
            got[fx[0]] = fx
    ok = 0
    for s in add_sites:
        cellrel = s["soff"] - cell_start
        fx = got.get(cellrel)
        assert fx is not None, (f"{path}: self-check miss at {cellrel:#x}")
        assert fx[1] == 2 and fx[2] == "ext" and \
            m2.extdefs[fx[3] - 1] == s["sym"], (
            f"{path}: self-check tuple {fx} at {cellrel:#x}")
        ok += 1
    for s in plain_sites:
        cellrel = s["soff"] - cell_start
        fx = got.get(cellrel)
        assert fx is not None, (f"{path}: plain self-check miss at "
                                f"{cellrel:#x}")
        assert fx[1] == 2 and fx[2] == "seg" and fx[3] == 1, (
            f"{path}: plain self-check tuple {fx} at {cellrel:#x} "
            f"(want span 2, SEGDEF idx 1)")
        ok += 1
    print(f"{os.path.basename(path)}: injected {ok}/{len(sites)} "
          f"sidecars ({ok - len(plain_sites)} additive (02 04), "
          f"plain {spliced} spliced + {skipped} already), "
          f"EXTDEF +{len(need)}, {len(out)} B (was {len(data)})")
    return ok


def _iso_row(side, ordn, soff, iso_dir):
    """Read-only iso-row read via the repo NE loader (the comp_fix/
    ua2_fix verify style: decomp/tools is imported, never edited)."""
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(
        os.path.dirname(os.path.abspath(__file__)))), "src2", "tools"))
    import fixdiff
    exe = os.path.join(iso_dir, "HH16.EXE" if side == "H"
                       else "UNLOCK.EXE")
    T = fixdiff.load_ne(exe, ordn)
    rows = [r for r in T["recs"] if r["soff"] == soff]
    assert len(rows) <= 1, (f"iso {exe} ord {ordn}: duplicate NE row "
                            f"at {soff:#x}")
    return rows[0] if rows else None


def splice_plain(recs, path, stem_ent, sites, cell_start, iso_dir):
    """The 24:2 plain-class seats, SELF-RELATIVE ADD no-op law
    (readout 007 §2 falsified the TARGET-plain C4/50/disp16 splice at
    boot-64b: the row vanished (target-only x2) AND the seg-24 image
    gained 00 00 at the seats where iso keeps ff ff - the TARGET form
    writes t2 absolute; iso's row (02 00 24 0000, img ff ff) writes
    NOTHING).  The iso rows render from the self-relative no-op: the
    seat's provider fd54 subrecord [89|hi, lo, 54, 01] is spliced
    in-record to [89|hi, lo, 00, 01, 01] - fd 0x00 = F0 frame SEGDEF
    idx 01, T0 target SEGDEF idx 01 (the cell's own segment, the
    walk_fixupps law), NO disp; b0/loc VERBATIM (loc 2 = the mpo
    offset datum, self-relative ADD, t2 = 0, add 0).  Render: value =
    word + base(self) - base(self) = word -> image write restores the
    word (UNCHANGED, img ff ff); NE row = (02 00 <self seg> 0000) =
    iso.  Per-site pred==iso assert + self-check.  Returns
    (recs, spliced, skipped); LEDATA/EXTDEF planes untouched."""
    if iso_dir is None:
        iso_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                               "..", "..", "iso_extract")
    side, ordn = stem_ent["side"], stem_ent["ordinal"]
    fix_recs = []
    last = None
    for ri, (t, body) in enumerate(recs):
        if t == fp_sidecar.REC_LEDATA:
            last = (body[0], struct.unpack_from("<H", body, 1)[0])
        elif t == fp_sidecar.REC_FIXUPP:
            fix_recs.append(
                (ri, last, list(fp_sidecar.walk_fixupps(body))))
    patch_at = {}
    spliced = skipped = 0
    for s in sorted(sites, key=lambda s: s["soff"]):
        cellrel = s["soff"] - cell_start
        # pred==iso (render law): the emitted form must render the iso
        # row exactly - assert the row exists and is the plain tuple.
        row = _iso_row(side, ordn, s["soff"], iso_dir)
        assert row is not None, (f"{path}: no iso ord-{ordn} row at "
                                 f"{s['soff']:#06x}")
        assert (row["f1"], row["f2"], row["t1"], row["t2"]) == \
            (2, 0, s["t1"], s["t2"]), (
            f"{path}: iso row {row['f1']:02x} {row['f2']:02x} "
            f"t1={row['t1']} t2={row['t2']:#06x} at {s['soff']:#06x} is "
            f"not the plain TARGET tuple (02 00 {s['t1']} "
            f"{s['t2']:#06x})")
        # locate the seat's LEDATA and its unique hosting FIXUPP
        # record; the seat word rides the render (185 seat-ledword
        # law), so read it LIVE - no stale-manifest-word class
        placed = None
        for k, (t, body) in enumerate(recs):
            if t != fp_sidecar.REC_LEDATA:
                continue
            off = struct.unpack_from("<H", body, 1)[0]
            dat = body[3:]
            if off <= cellrel < off + len(dat):
                word = struct.unpack_from(
                    "<H", dat, cellrel - off)[0]
                placed = (body[0], off, cellrel - off, word)
                break
        assert placed is not None, (f"{path}: plain site "
                                    f"{s['soff']:#06x} outside every "
                                    f"LEDATA")
        seg_i, ledata_off, mpo, word = placed
        assert mpo < 0x400, f"{path}: mpo {mpo:#x} >= 0x400"
        ctx = (seg_i, ledata_off)
        cands = [fr for fr in fix_recs
                 if fr[1] == ctx
                 and any(mm == mpo for _a, _loc, _fd, _e, mm in fr[2])]
        assert len(cands) == 1, (f"{path}: seat {s['soff']:#06x} mpo "
                                 f"{mpo:#x} matched {len(cands)} FIXUPP "
                                 f"records")
        ri, _ctx, spans = cands[0]
        p0, _loc, _fd, _end, _m = next(sp for sp in spans
                                       if sp[4] == mpo)
        # M-BIT LAW (boots 66-76, boot-71 = THE LANDING): fd54
        # chain-head TARGET rendered SEGMENT-relative = M (b0 bit6)
        # 1, IN-PLACE 2 bytes (88->C8), 4 B -> 4 B. boot-71 =
        # f1/f2/img/geometry ALL iso: 43/43 SEGMENTS BOTH BINARIES
        # (full segment tie), 163 rows iso-equal, comp thread
        # intact, 0 fixup overflow; residual = t2 = mpo vs iso 0
        # (2 form-mismatch rows x 2 B = the last ord-24 debt,
        # parked: the target methods that render t2 = 0 all
        # FALSIFIED - fd50 SEGIDX+D M=1 = boot-76 TLINK "General
        # error" (T0+M1 = TLINK 5.0 fatal), fd50 M=0 = boot-64b row
        # drop + img 00 00, fd00/b0-loc1 = boot-75 TASM fatal, fd14
        # = boot-73 TASM fatal, fd55 = boot-74 walk desync (T=5 has
        # no disp), fd54+disp = boot-72 walk desync, L=1 =
        # boot-69/70 row-drop, odd growth = boot-66/68 chain
        # desync). The record-length grow-patch (the boot-72/74
        # law) is SHIPPED for future geometry passes.
        body = recs[ri][1]
        old = bytes([0x88 | ((mpo >> 8) & 3), mpo & 0xFF, 0x54, 0x01])
        new = bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF, 0x54, 0x01])
        grow = len(new) - len(old)
        if body[p0:p0 + len(new)] == new:
            skipped += 1        # idempotent re-run: already spliced
            continue
        if body[p0:p0 + len(old)] != old:
            raise AssertionError(
                f"{path}: seat {s['soff']:#06x} mpo {mpo:#x}: bytes "
                f"{bytes(body[p0:p0 + 8]).hex(' ')} match neither the "
                f"provider fd54 form {old.hex(' ')} nor the spliced "
                f"plain form {new.hex(' ')}")
        patch_at.setdefault(ri, []).append((p0, p0 + len(old), new, s,
                                            grow))
    out = list(recs)
    for ri, repl in sorted(patch_at.items()):
        b = bytearray(out[ri][1])
        grow_total = sum(v[4] for v in repl)
        for p0, end, new, s, _g in sorted(repl, key=lambda v: -v[0]):
            b[p0:end] = new
            spliced += 1
            print(f"  {stem_ent['side']}{ordn} seat {s['soff']:#06x} "
                  f"plain splice -> {new.hex(' ')}")
        if grow_total:
            # the OMF 16-bit BE record length at body[1:3] counts the
            # bytes after the 3 B header: every byte of data growth
            # MUST land here (boot-72: a stale length = obj_gate
            # "truncated FIXUPP" = TLINK walks off the record end).
            ln = int.from_bytes(b[1:3], "big") + grow_total
            b[1:3] = ln.to_bytes(2, "big")
        out[ri] = (out[ri][0], bytes(b))
    return out, spliced, skipped


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ",
                    help="staged OBJ dir (READ-WRITE at CEO-call time)")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "x_sites.json"))
    ap.add_argument("--stem", action="append", default=[],
                    help="stem name(s) to process (default: all in "
                         "the manifest)")
    ap.add_argument("--iso", default=None,
                    help="iso dir for window solving (default: "
                         "<repo>/iso_extract)")
    ap.add_argument("--no-mint", action="store_true",
                    help="skip the @Op row-public mint pass")
    ap.add_argument("--plain-only", action="store_true",
                    help="late pass (boot-64 law): splice ONLY the "
                         "plain-class seats on the post-injector tree "
                         "(the provider fd54 records exist only after "
                         "the late injectors); no additive, no mint")
    ap.add_argument("--all", action="store_true",
                    help="full standalone pass: additive + plain in one "
                         "call (the 005 sim idiom); the window default "
                         "is additive-only, the plain class rides the "
                         "late --plain-only pass (boot-64 law)")
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    stems = a.stem or sorted(man["stems"])
    iso_dir = a.iso or os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "..",
        "iso_extract")
    if a.plain_only:
        stems = [k for k in stems
                 if any(s.get("plain") for s in man["stems"][k]["sites"])]
    total = 0
    for stem in stems:
        p = os.path.join(a.work, f"{stem}.OBJ")
        if not os.path.exists(p):
            sys.exit(f"missing staged OBJ: {p} (TASM the stems first)")
        total += inject(p, stem, man, iso_dir, plain_only=a.plain_only,
                        include_plain=a.all)
    print(f"total: {total} sidecar seats across {len(stems)} OBJs "
          f"({'plain (02 00) late pass' if a.plain_only else 'additive (02 04) splices'})")
    if not a.no_mint and not a.plain_only:
        mint_rows(a.work, a.iso)


# ------------------------------------------------------------ row mints
# The @Op<seg>_<off>$qnv row-public debt (110): the s2b/st3 transforms
# declared cross-cell row references as EXTRN demands, and the provider
# half (xauthor's mints) never landed - 53/54 fixup-referenced demands
# per side stay undefined and TLINK refuses the EXE.  The mint is the
# fp inject_abs_pubdef law in its seg-relative flavor: one PUBDEF
# record into the OWNER cell - the same-side OBJ whose segment window
# covers <off> - at offset <off> - window_lo.  Symbol-table only: a
# PUBDEF carries zero image bytes.
#
# Windows come from the manifest union (x_sites stems, order_sites,
# st5_sites, fp_sites stems - all carry side/ordinal/lo/hi) and are
# VALIDATED, not trusted: within each (side, ordinal) the cells must
# tile [0, iso_seglen) contiguously in RSP link order, every covered
# window landing exactly at the running cursor and every cell length
# matching its window.  A segment whose tiling fails mints nothing.

_MINT_RE = re.compile(r"^@Op(\d+)_([0-9a-f]+)\$qnv$")


def _side(fn):
    """Link universe of a staged OBJ: DGH* = H band, DGU* = U band;
    bare H*/U* stems are their own side; everything else (EXT43, C0W,
    DGD*/DGMAIN-class scaffolds) links into BOTH binaries = shared 'D'.
    (110 addendum: fn[0] alone mis-keyed the DGH/DGU band cells into a
    phantom 'D' side and EXT43 into a phantom 'E' side.)"""
    if fn.startswith("DGH"):
        return "H"
    if fn.startswith("DGU"):
        return "U"
    return fn[0] if fn[0] in ("H", "U") else "D"


def _ordinal(segname):
    mo = re.fullmatch(r"SEG(\d+)C", segname or "")
    return int(mo.group(1)) if mo else None


def _load_windows():
    here = os.path.dirname(os.path.abspath(__file__))
    win = {}
    x = json.load(open(os.path.join(here, "x_sites.json")))["stems"]
    for k, v in x.items():
        win[(v["side"], k)] = (v["ordinal"], v["cell_start"],
                               v["cell_end"])
    for jf, keyf in (("order_sites.json", True), ("st5_sites.json",
                                                  True)):
        j = json.load(open(os.path.join(here, jf)))
        for k, v in j.items():
            if not k.endswith(".ASM"):
                continue
            ent = (v["seg"], v.get("lo"), v.get("hi"))
            win.setdefault((v["side"], k[:-4]), ent)
    f = json.load(open(os.path.join(here, "fp_sites.json")))["stems"]
    for k, v in f.items():
        win[(v["side"], k)] = (v["ordinal"], v["cell_start"],
                               v["cell_end"])
    return win


def _rsp_order():
    """Per-side module order from the wired RSPs (read-only)."""
    base = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        "..", "..", ".vm", "work", "SKEL43")
    out = {}
    for side, rsp in (("H", "S43H16.RSP"), ("U", "S43UNL.RSP")):
        p = os.path.join(base, rsp)
        txt = open(p).read().replace("\n", " ").replace("+", " ") \
            if os.path.exists(p) else ""
        out[side] = re.findall(
            r"[A-Za-z]:\\[A-Za-z0-9_\\]+\\([A-Za-z0-9_]+)\.OBJ", txt)
    return out


def mint_rows(work, iso_dir=None):
    iso_dir = iso_dir or os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "..",
        "iso_extract")
    win = _load_windows()
    rsp = _rsp_order()

    cells, demands, defined = [], set(), set()
    for fn in sorted(os.listdir(work)):
        if not fn.endswith(".OBJ"):
            continue
        path = os.path.join(work, fn)
        m = obj_gate.parse_obj(path)
        for _sn, _off, nm in m.pubs:
            defined.add((_side(fn), nm))  # per-side: an H pub never
                                          # satisfies a U demand (110)
        for si, fxs in m.fixups.items():
            for fx in fxs:
                if fx[2] == "ext" and 0 < fx[3] <= len(m.extdefs):
                    mo = _MINT_RE.match(m.extdefs[fx[3] - 1])
                    if mo:
                        demands.add((_side(fn), int(mo.group(1)),
                                     int(mo.group(2), 16),
                                     m.extdefs[fx[3] - 1]))
        if len(m.segdefs) != 1:
            continue
        segname = next(iter(m.segdefs.values()))["name"]
        seglen = next(iter(m.segdefs.values()))["len"]
        stem, side = fn[:-4], _side(fn)
        ordn = _ordinal(segname)
        if ordn is None and (side, stem) in win:
            ordn = win[(side, stem)][0]     # _TEXT-class fp/head cells
        if ordn is None:
            continue
        cells.append({"path": path, "side": side, "ord": ordn,
                      "stem": stem, "len": seglen, "segname": segname})

    # Mint offsets are SEGMENT-RELATIVE per the OMF PUBDEF law: TLINK
    # places a public at segment_base + record offset, so the offset is
    # the row's logical address = the name hex itself (@OpN_off encodes
    # the iso row offset).  The owner cell is cosmetic (any same-side
    # cell of that segment resolves identically); prefer the cell whose
    # manifest window covers the row, else the seg's first RSP cell.
    byseg = {}
    for c in cells:
        byseg.setdefault((c["side"], c["ord"]), []).append(c)
    by_owner, unresolved = {}, []
    first_cell = {}
    for (side, ordn), cs in byseg.items():
        seq = [c for c in cs if c["stem"] in set(rsp.get(side, []))]
        seq.sort(key=lambda c: rsp[side].index(c["stem"]))
        if seq:
            first_cell[(side, ordn)] = seq[0]["path"]
    def _satisfied(side, nm):
        if ('D', nm) in defined:
            return True              # shared pub (EXT43/C0W-class)
        if side == 'D':
            return ('H', nm) in defined or ('U', nm) in defined
        return (side, nm) in defined

    missing = sorted(d for d in demands
                     if not _satisfied(d[0], d[3]))
    by_owner, unresolved = {}, []

    def resolve(side, ordn, off, nm):
        hit = None
        for c in byseg.get((side, ordn), []):
            w = win.get((side, c["stem"]))
            if w and w[1] is not None and w[1] <= off < \
                    (w[2] if w[2] is not None else w[1] + c["len"]):
                return c["path"]
        return first_cell.get((side, ordn))

    for side, ordn, off, nm in missing:
        for sd in (('H', 'U') if side == 'D' else (side,)):
            hit = resolve(sd, ordn, off, nm)
            if hit is None:
                unresolved.append((sd, ordn, hex(off), nm))
                continue
            by_owner.setdefault(hit, []).append((off, nm))

    minted = 0
    for path, rows in sorted(by_owner.items()):
        recs = fp_sidecar.parse_records(open(path, "rb").read())
        segname = next(iter(obj_gate.parse_obj(path).segdefs.values()))[
            "name"]
        ledatas = [k for k, (t, _) in enumerate(recs)
                   if t == fp_sidecar.REC_LEDATA]
        # one PUBDEF record per public (the TASM/BCC convention - every
        # native PUBDEF in the staged set is single-name)
        ins = min(ledatas)
        for off_rel, nm in sorted(rows, reverse=True):
            nb = nm.encode()
            body = b"\x00\x01" + bytes([len(nb)]) + nb \
                + struct.pack("<H", off_rel)   # group 0, segidx 1
            recs[ins:ins] = [[0x90, body]]
            minted += 1
        open(path, "wb").write(fp_sidecar.emit_records(recs))
        m2 = obj_gate.parse_obj(path)
        got = {nm: (sn, off) for sn, off, nm in m2.pubs}
        for off_rel, nm in sorted(rows):
            sn, off = got[nm]
            assert sn == segname and off == off_rel, \
                f"{path}: mint self-check {nm} -> ({sn}, {off})"
    print(f"mints: {minted} row publics across {len(by_owner)} owner "
          f"cells, {len(unresolved)} demands unresolved"
          + (f": {unresolved[:6]}" if unresolved else ""))


if __name__ == "__main__":
    main()
