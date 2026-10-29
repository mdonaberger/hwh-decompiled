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

Manifest: src2/skel43/x_sites.json (xauthor.py) - sites in ISO record
order; the injector preserves that order (the 080 order law) by
emitting one FIXUPP record per hosting LEDATA with subrecords in
manifest order.

Usage (CEO wiring, the RUN43.SH host window, AFTER fp_sidecar.py):
    python3 src2/skel43/x_sidecar.py --work $WORK/SKEL43/OBJ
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


def inject(path, stem, man):
    sites = sorted(man["stems"][stem]["sites"], key=lambda s: s["idx"])
    cell_start = man["stems"][stem]["cell_start"]
    data = open(path, "rb").read()
    recs = fp_sidecar.parse_records(data)

    old_exts = []
    for t, body in recs:
        if t == fp_sidecar.REC_EXTDEF:
            old_exts += fp_sidecar.extdef_names(body)
    idx = {nm: i + 1 for i, nm in enumerate(old_exts)}
    want = [s["sym"] for s in sites]
    need = [nm for nm in want if nm not in idx]
    for nm in need:
        idx[nm] = len(old_exts) + 1 + need.index(nm)

    # refuse double injection: any existing fixup at a site offset.
    # SKIP the stem (idempotent no-op) - do NOT abort the run (the fp
    # Sidecar law, 110: a whole-run exit here kills the window and
    # leaves later steps unrun).
    m = obj_gate.parse_obj(path)
    site_rels = {s["soff"] - cell_start for s in sites}
    for seg_i, fxs in m.fixups.items():
        for fx in fxs:
            if fx[0] in site_rels:
                print(f"{os.path.basename(path)}: fixup already at "
                      f"{fx[0]:#x} - stem already injected, skipped")
                return 0

    ledatas = [k for k, (t, _) in enumerate(recs) if t == fp_sidecar.REC_LEDATA]
    assert ledatas, f"{path}: no LEDATA"
    by_rec = {}
    for s in sites:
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
            subs += bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF,
                           0x56, idx[s["sym"]]])
        if subs:
            recs[k + 1:k + 1] = [[fp_sidecar.REC_FIXUPP, bytes(subs)]]

    # EXTDEF record before the first LEDATA (read-time ordinal law)
    if need:
        insert_pos = min(ledatas)
        recs[insert_pos:insert_pos] = [fp_sidecar.name_rec(need)]

    out = fp_sidecar.emit_records(recs)
    open(path, "wb").write(out)

    # self-check via the repo parser
    m2 = obj_gate.parse_obj(path)
    got = {}
    for seg_i, fxs in m2.fixups.items():
        for fx in fxs:
            got[fx[0]] = fx
    ok = 0
    for s in sites:
        cellrel = s["soff"] - cell_start
        fx = got.get(cellrel)
        assert fx is not None, (f"{path}: self-check miss at {cellrel:#x}")
        assert fx[1] == 2 and fx[2] == "ext" and \
            m2.extdefs[fx[3] - 1] == s["sym"], (
            f"{path}: self-check tuple {fx} at {cellrel:#x}")
        ok += 1
    print(f"{os.path.basename(path)}: injected {ok}/{len(sites)} "
          f"(02 04) sidecars, EXTDEF +{len(need)}, {len(out)} B "
          f"(was {len(data)})")
    return ok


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
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    stems = a.stem or sorted(man["stems"])
    total = 0
    for stem in stems:
        p = os.path.join(a.work, f"{stem}.OBJ")
        if not os.path.exists(p):
            sys.exit(f"missing staged OBJ: {p} (TASM the stems first)")
        total += inject(p, stem, man)
    print(f"total: {total} (02 04) sidecar FIXUPPs across "
          f"{len(stems)} OBJs")
    if not a.no_mint:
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
