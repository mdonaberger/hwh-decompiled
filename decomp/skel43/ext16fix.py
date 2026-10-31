#!/usr/bin/env python3
"""ext16fix.py - the ord-16 (SEG16C) FIXUPP-record deficit injector (host-side).

Ticket 024 / Fixtab16 (org 20261029-1700).  The 1996 link emits 422 (HH16) /
411 (UNLOCK) more ord-16 fixup records than our link; the site BYTES already
render in the DB-verbatim cells - only the FIXUPP intent is missing.  This
tool injects the missing records into the staged SEG16C cell OBJs, the
fp_sidecar/x_sidecar way (EXTDEF synth + FIXUPP record insertion; cell image
bytes are NEVER touched).

Families (fixdiff --ord 16, boot-40 baseline, iso minus cand):
  F1  st=PTR32 add=0 span4  (img `ff ff c4 5e` x352 + `ff ff 83 46` +
      `ff ff 1f 5d`; the FP-emu hint/vtable far-pointer sites)  x354 H / 349 U
  F2  st=OFFSET add=1 span2 (img `00 00`; the (02 04) additive-OFFSET class)
      x48 H / 42 U
  F3  st=OFFSET add=0 span2 (img `ff ff`, tgt self-seg 16:0000)  x20 / x20

Encodings (rig/boot-measured laws):
  F2: x_sidecar boot-proven BASE16 flavor
        [0x88 | (mpo >> 8), mpo & 0xFF, 0x56, extdef_idx]          (exact mint)
        [0x88 | (mpo >> 8), mpo & 0xFF, 0x52, extdef_idx, d lo, d hi]
                                            (disp fold to nearest public)
  F3: probe117 class-a law (st2_sidecar enc_for('a'))
        [0xC8 | (mpo >> 8), mpo & 0xFF, 0x56, extdef_idx]          (exact mint)
  F1: probe FX16 (rig /tmp/fx16, dosbox TLINK 7.1.30.1 census) - ENC_F1 below.

Placement: one FIXUPP record right after each hosting LEDATA's own FIXUPP
(x_sidecar placement law), subrecords in the ISO RECORD ORDER of that cell's
missing rows (the 080 order law).  A 4-B F1 site can straddle a TASM ~1 KB
LEDATA split: the fp_sidecar pull/rebase walk re-hosts the straddled bytes
and re-bases every later subrecord of the pulled record (rebase law,
readout 010).

EXTDEF reuse: an existing module EXTDEF of the same name keeps its index
(the 111 law); new names append one EXTDEF record before the first LEDATA
(the fp_sidecar law).  Target names = the minted provider publics
`@Op<seg>_<off4>$qnv`; where no exact public exists, the nearest public
BELOW in the same named segment carries the row with a disp fold.

Idempotence: a site already anchored by any existing FIXUPP subrecord is
skipped (fp_sidecar law); a complete tree passes through as a no-op, exit 0.
Refusals (exit 4, the X-FIX class): iso site with no owning staged cell;
span disagreement iso-vs-existing at an anchored site; site outside every
LEDATA after re-chunk; PUBDEF universe missing a seat for a fold.

Usage (CEO wiring, the RUN43.SH host window, AFTER x_sidecar.py):
    python3 decomp/skel43/ext16fix.py --work $WORK/SKEL43/OBJ \
        [--iso-h iso_extract/HH16.EXE --iso-u iso_extract/UNLOCK.EXE]
"""
import argparse
import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "tools"))
import obj_gate  # parse_obj, unmodified
from fixdiff import load_ne
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fp_sidecar  # omf_idx / rd_idx - the shared 2-byte OMF index law

REC_FIXUPP, REC_EXTDEF, REC_LEDATA, REC_PUBDEF = 0x9C, 0x8C, 0xA0, 0x90

# Rig-measured encodings (probe FX16, /tmp/fx16, TLINK 7.1.30.1 = C:\BORLAND\BIN
# copy; the F:\ tasm5 CMD16 copy dies silently in dosbox-x 2026.10.01):
#   F1: b0 = 0xD4 | ((mpo >> 8) & 3)   # loc5, 111 bit-6 SET, + fd 0x52
#       datum = 1-B EXTDEF idx, disp16 = +1 (the 111 additive law: TLINK's
#       loc5 EXTDEF render = public-1; +1 lands the public offset EXACTLY;
#       NE `05 00 soff <seg> <off>`, site word AND site+2 bytes KEPT -
#       readout-111 law re-measured here; the fd56/no-disp shape renders
#       garbage targets, re-falsified).
#   F2: b0 = 0xC8 | ((mpo >> 8) & 3)   # loc2 BASE16, bit-6 SET, + fd 0x56
#       datum = 1-B EXTDEF idx, NO disp -> NE `02 04 soff <seg> <off>` exact.
#       (bit-6 CLEAR renders the segment-relative fold: tgtB = puboff -
#       sitebase - garbage; the campaign x_sidecar 0x88 bytes work in the
#       campaign cross-seg context, but bit-6 SET is the rig-exact form.)
#   F3: b0 = 0x88 | ((mpo >> 8) & 3)   # loc2 BASE16, bit-6 CLEAR, + fd 0x54
#       datum = 1-B SEGDEF idx (own segment), NO disp, LEDATA word at the
#       site := (cellrel + 2) LE16 BEFORE the link (the band-2/3
#       inverse-datum law: TLINK's BASE-segidx fold = tgtB = datum_word -
#       (mpo + 2), byte-exact readout-014 datum-carry; the image word parks
#       ff ff at render = the iso bytes). NE `02 00 soff <selfseg> 0000`.
ENC_F1 = (0xD4, 0x52, True)
ENC_F2_MINT = (0xC8, 0x56, False)
ENC_F2_FOLD = (0xC8, 0x52, True)
ENC_F3_MINT = (0x88, 0x54, False)

# the SEG16C chains (RSP order = link order = address order; per-side cells)
CELLS = {
    "H": [("H000036D", 0x0000), ("H036D656", 0x036d), ("H0656940", 0x0656),
          ("H0940C28", 0x0940), ("H0C28F14", 0x0c28), ("HF1411FF", 0x0f14),
          ("H1FF14EA", 0x11ff), ("H4EA17D5", 0x14ea), ("H7D51B4A", 0x17d5),
          ("HB4A1CDA", 0x1b4a)],
    "U": [("U000036D", 0x0000), ("U036D64C", 0x036d), ("U064C92B", 0x064c),
          ("U092BC0B", 0x092b), ("U0C0BEEC", 0x0c0b), ("UEEC11CC", 0x0eed),
          ("U1CC14AC", 0x11cc), ("U4AC178A", 0x14ac), ("U78A1AF5", 0x178a),
          ("UAF51C85", 0x1af5)],
}
ORD = 16
# the tail-synth units (141 §7 #2/#6/#7/#10 on the boot-43 generation):
# ords 17-28+41 = Fixtab17-28/Fixtab41 (unit #2), 11 = Fixtab11 (#6),
# 4 = Fixtab4 (#7, R2 already closed per 143 §3.2), 10/34/38 = the
# F1-class singletons (#10).  The ord-31 trio = no owner, SKIPPED (010 §3).
TAIL_ORDS = (4, 10, 11, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 34,
             38, 41)
# target segments needing @Op<seg>_0000 cell-start mints (amendment A
# seats + the 140-A patch seats), per segment NAME in the cells:
SEAT_SEGNAME = {1: "_TEXT", 42: "SEG42D"}          # N -> SEG{N:02d}C else


def _segname_for(t1):
    return SEAT_SEGNAME.get(t1, f"SEG{t1:02d}C")


def _rsp_stems(rsp_path):
    return re.findall(r"D:\\SKEL43\\OBJ\\([A-Z0-9]+)\.OBJ",
                      open(rsp_path).read())


def build_chain(work, side, segname):
    """[(cell, base, end)] = the link-order cell chain for one segment,
    accumulated with TLINK placement (each contribution at the previous
    end rounded up to the INCOMING piece's own SEGDEF alignment - the
    143 model law).  Validated against the hard-coded SEG16C CELLS and
    the iso segment lengths by the caller."""
    rsps = {"H": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                              "S43H16.RSP"),
            "U": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                              "S43UNL.RSP")}
    stems = _rsp_stems(rsps[side])
    chain = []
    pos = 0
    for stem in stems:
        path = os.path.join(work, stem + ".OBJ")
        if not os.path.exists(path):
            continue
        try:
            m = obj_gate.parse_obj(path)
        except Exception:
            continue
        sd = next((v for v in m.segdefs.values()
                   if v.get("name", "") == segname), None)
        if sd is None:
            continue
        ln = int(sd.get("len", 0))
        align = sd.get("align", 1)
        step = align if align in (1, 2) else 1   # 1=BYTE 2=WORD (TLINK law)
        base = (pos + step - 1) // step * step if ln else pos
        chain.append((stem, base, base + ln))
        pos = base + ln
        if ln == 0:
            chain.pop()
    return chain


def seg_chains(work, side):
    """{segname: [(cell, base, end)]} for every segment the tool's rows
    live in or target (all ords 1..43 - the amendment-A first-cell law
    needs the target seg's chain even when it is not an injected ord)."""
    names = {_segname_for(t) for t in range(1, 44)}
    out = {}
    for nm in sorted(names):
        ch = build_chain(work, side, nm)
        if ch:
            out[nm] = ch
    # the 143 law: the hard-coded SEG16C chain must reproduce exactly
    for (stem, base, _end), (stem0, base0) in zip(out.get("SEG16C", []),
                                                  CELLS[side]):
        if stem != stem0 or base != base0:
            raise Refuse(f"chain(SEG16C,{side}) {stem}@{base:#x} != the "
                         f"CELLS law {stem0}@{base0:#x}")
    return out


class Refuse(Exception):
    pass


def parse_records(data):
    """[(type, body)] with the checksum byte stripped (fp_sidecar law:
    emit_records recomputes; untouched records round-trip byte-exact)."""
    recs, i = [], 0
    while i < len(data):
        t = data[i]
        ln = int.from_bytes(data[i + 1:i + 3], "little")
        recs.append([t, data[i + 3:i + 3 + ln - 1]])
        i += ln + 3
    return recs


def emit_records(recs):
    out = bytearray()
    for t, body in recs:
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body
        out.append((-sum(body)) & 0xFF)
    return bytes(out)


def extdef_names(body):
    names, p = [], 0
    while p < len(body):
        ln = body[p]; p += 1
        names.append(body[p:p + ln].decode("latin1")); p += ln
        b = body[p]
        p += 2 if (b & 0x80) else 1
    return names


def pubdef_entries(body, segnames):
    """[(name, segname, off)] from one PUBDEF record (segidx 0 = absolute)."""
    out, p = [], 0
    grp, seg = body[p], body[p + 1]
    p += 2
    segname = None if seg == 0 else segnames.get(seg, f"?seg{seg}")
    while p < len(body):
        ln = body[p]; p += 1
        nm = body[p:p + ln].decode("latin1"); p += ln
        off = int.from_bytes(body[p:p + 2], "little"); p += 2
        out.append((nm, segname, off))
        if seg == 0:
            p += 2  # absolute: frame word follows each offset
    return out


def module_segnames(m):
    """segidx -> segment name for one parsed module (obj_gate segdefs law)."""
    return {idx: sd.get("name", "") for idx, sd in m.segdefs.items()}


def subrec_walk(body):
    """Yield (p0, loc, fd, end) for every fixup subrecord.

    THE MEASURED FORM TABLE (probe /tmp/ext16tail146, TLINK 7.1.30.1 under
    the production flags /Tw /c /m /f /P-; production boots for 0x52/0x56/
    0x54-thread): subrecord length = 3 + frame datum + target datum + disp.

    frame datum: 1 byte iff frame method in (0,1,2) (any F - the 0xA6
    frame-EXTDEF form carries it with F=1), 2 bytes iff F=0 and frame==3,
    else 0.  Target datum: 1 byte iff T=0 (methods 0/1/2 = seg/grp/ext
    idx; 4/5/6 = thread-indexed 1-byte datum; method 3 = none).  disp16
    rides exactly these fds: 0x02/0x04/0x10/0x12/0x50/0x52/0xA6 (and the
    legacy 0x14 no-disp law stays).

    THE 2-BYTE INDEX LAW (fix wave 2.5): every 1-byte index datum above
    is the 2-byte [0x80|hi, lo] form iff idx >= 0x80 (the OMF law; the
    iso vendor tables + the 152 trio's 8-byte fd02 rows are 2-byte-form
    and boot-proven).  rd_idx consumes the continuation; a bare 1-byte
    0x80 shifts the parse (the boot-44c/45d "Fixup overflow" anatomy).
    """
    p = 0
    while p < len(body):
        b0 = body[p]
        if not (b0 & 0x80):
            p += 1
            continue
        p0 = p
        loc = (b0 >> 2) & 0xF
        mpo = ((b0 & 3) << 8) | body[p + 1]
        fd = body[p + 2]
        F, frame = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        p += 3
        if frame in (0, 1, 2):
            _d, p = fp_sidecar.rd_idx(body, p)
        elif F == 0 and frame == 3:
            p += 2
        if T == 0:
            _d, p = fp_sidecar.rd_idx(body, p)
        elif (targ & 3) == 3:
            p += 2
        if fd in (0x02, 0x04, 0x10, 0x12, 0x50, 0x52, 0xA6):
            p += 2
        yield p0, loc, fd, p, mpo


def existing_anchors(recs):
    """{(ledata_recs_index, mpo)} -> (loc, fd) for every existing subrecord;
    keys use the RECORD-LIST index of the hosting LEDATA."""
    out = {}
    for k, (t, body) in enumerate(recs):
        if t != REC_FIXUPP:
            continue
        # hosting LEDATA = the last LEDATA at or before k
        li = max(j for j in range(k) if recs[j][0] == REC_LEDATA)
        for p0, loc, fd, pend, mpo in subrec_walk(body):
            out[(li, mpo)] = (loc, fd)
    return out


def fix_data_path(recs, led_k, delta_from, delta_to, start_j):
    """The fp_sidecar rebase walk: after LEDATA at index led_k grows by
    `delta_to - delta_from` head bytes, re-base every FIXUPP subrecord
    mpo anchored to it that follows (records after led_k until the next
    LEDATA - they are TASM's own or earlier-injected sidecars)."""
    b = bytearray(recs[start_j][1])
    p = 0
    n = 0
    while p < len(b):
        b0 = b[p]
        if not (b0 & 0x80):
            p += 1
            continue
        mpo = ((b0 & 3) << 8) | b[p + 1]
        new = mpo - (delta_to - delta_from)
        if new < 0:
            raise Refuse(f"rebase walk: mpo {mpo:#x} underflows")
        b[p] = (b[p] & 0xFC) | ((new >> 8) & 3)
        b[p + 1] = new & 0xFF
        # advance past this subrecord (incl. the disp species)
        fd = b[p + 2]
        F, frame = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        p += 3
        if F:
            if frame == 3:
                p += 2
            elif frame not in (4, 5):
                _d, p = fp_sidecar.rd_idx(b, p)
        if T == 0:
            _d, p = fp_sidecar.rd_idx(b, p)
        elif (targ & 3) == 3:
            p += 2
        else:
            _d, p = fp_sidecar.rd_idx(b, p)
        if fd in (0x52, 0xA6):
            p += 2
        n += 1
    recs[start_j][1] = bytes(b)
    return n


def iso_missing(iso_path, work, side):
    """The iso ord-16 records minus the sites the staged cell OBJs already
    anchor, as [iso record dicts] in iso record order."""
    T = load_ne(iso_path, ORD)
    anchored = set()
    for name, base in CELLS[side]:
        recs = parse_records(open(os.path.join(work, name + ".OBJ"), "rb").read())
        # (recs index, off, dlen) per LEDATA
        leds = [(k, int.from_bytes(b[1:3], "little"), len(b) - 3)
                for k, (t, b) in enumerate(recs) if t == REC_LEDATA]
        for k, (t, body) in enumerate(recs):
            if t != REC_FIXUPP:
                continue
            li = max(j for j in range(k) if recs[j][0] == REC_LEDATA)
            _lk, off, _dlen = leds[[x[0] for x in leds].index(li)]
            for _p0, _loc, _fd, _pend, mpo in subrec_walk(body):
                anchored.add(base + off + mpo)
    out = [r for r in T["recs"] if r["soff"] not in anchored]
    return T, out


def pub_universe(work, side):
    """name -> (segname, off, cell) over every staged OBJ's PUBDEFs (the
    link's public universe for this side; cell = the owning module stem,
    the amendment-A base-0 law needs it)."""
    names = {n for n, _b in CELLS[side]}
    uni = {}
    for fn in sorted(os.listdir(work)):
        if not fn.endswith(".OBJ") or fn[:-4] in names:
            continue
        if fn[0] != side:
            continue                     # the 110 law: an H pub never
                                         # satisfies a U demand, per side
        path = os.path.join(work, fn)
        try:
            data = open(path, "rb").read()
            m = obj_gate.parse_obj(path)
        except Exception:
            continue
        segnames = module_segnames(m)
        for t, body in parse_records(data):
            if t in (REC_PUBDEF, 0x91):
                for nm, sg, off in pubdef_entries(body, segnames):
                    if nm not in uni:
                        uni[nm] = (sg, off, fn[:-4])
    return uni


def seg_seat_base0(uni, t1, chains, side):
    """THE AMENDMENT-A SEAT LAW (140 §5A): the seat public MUST live in a
    cell whose segment base = 0 (the target segment's FIRST contributing
    cell) and MUST be the base-0 cell-start mint `@Op<t1>_0000$qnv` - the
    exact form the 297 tied F1 rows already use.  X-FIX (Refuse) on any
    pick whose cellbase != 0.  Growth-immune: base 0 and raw 0 cannot
    shift.  disp law unchanged (iso_t2 - raw + 1 = iso_t2 + 1)."""
    nm = f"@Op{t1}_0000$qnv"
    ent = uni.get(nm)
    if ent is None:
        raise Refuse(
            f"amendment A: no base-0 cell-start mint {nm} - run "
            "`ext16fix.py --mint` before TASM (140 §5A seat law)")
    sg, off, cell = ent
    segname = _segname_for(t1)
    ch = chains.get(segname) or []
    first = ch[0][0] if ch else None
    if sg != segname or off != 0 or first is None or cell != first:
        raise Refuse(
            f"amendment A: seat {nm} = ({sg}, {off:#x}, {cell}) violates "
            f"the base-0 law (want ({segname}, 0x0, first cell {first}) "
            f"of the {side} chain)")
    return nm, 0, cell


def seg_seat_exact(uni, t1, off):
    """The offset-pinned public `@Op<t1>_<off4>$qnv` (the mint law) - used
    by F2 rows (fd56 renders tgtB = public offset EXACTLY)."""
    return f"@Op{t1}_{off:04x}$qnv"


def _imp_name(modref, ordinal):
    """The import API name for (modref, ordinal) - the imp312_names.json
    map (the stock IMPORT.LIB member parse; the RSP's own IMPORT.LIB line
    binds the EXTDEF, probe /tmp/ext16tail146 T10: (05 01 soff modref ord)
    exact, modref merge per ext31221fix's 7v7 law)."""
    global _IMP_NAMES
    if _IMP_NAMES is None:
        _IMP_NAMES = json.load(open(os.path.join(
            os.path.dirname(os.path.abspath(__file__)),
            "imp312_names.json")))
    dll = _MODREF_NAMES[modref]
    nm, mod, od = _IMP_NAMES[f"{modref}:{ordinal:04x}"]
    if mod != dll:
        raise Refuse(f"imp map mod {mod} != modref {modref} dll {dll}")
    return nm


_MODREF_NAMES = {1: "COMMDLG", 2: "DDEML", 3: "GDI", 4: "KERNEL",
                 5: "MMSYSTEM", 6: "USER", 7: "WIN87EM"}
_IMP_NAMES = None


def iso_missing(iso_path, work, side, ordn, chains):
    """The iso ord-N records minus the sites the staged cell OBJs already
    anchor, as [iso record dicts] in iso record order."""
    segname = f"SEG{ordn:02d}C"
    T = load_ne(iso_path, ordn)
    anchored = set()
    for name, base, _end in chains.get(segname, []):
        recs = parse_records(open(os.path.join(work, name + ".OBJ"),
                                  "rb").read())
        leds = [(k, int.from_bytes(b[1:3], "little"))
                for k, (t, b) in enumerate(recs) if t == REC_LEDATA]
        for k, (t, body) in enumerate(recs):
            if t != REC_FIXUPP:
                continue
            li = max(j for j in range(k) if recs[j][0] == REC_LEDATA)
            off = dict(leds)[li]
            for _p0, _loc, _fd, _pend, mpo in subrec_walk(body):
                anchored.add(base + off + mpo)
    out = [r for r in T["recs"] if r["soff"] not in anchored]
    return T, out, segname


def _reuse_ext(ext_idx, uni, chains, want_seg, want_off):
    """THE 157 REUSE LAW: an existing module EXTDEF whose public renders at
    the wanted address absorbs the demand with ZERO table growth
    (want_off None = anywhere in want_seg - the fd52 disp fold lands the
    row exact per the F1/T01 probe law).  Returns (idx, rendered_off,
    name) or None.  Never renumbers: the live 1-byte datum window
    (indices <= 0x7F) stays untouched."""
    ch = chains.get(want_seg) or []
    bmap = {c: b for c, b, _e in ch}
    for nm, idx in ext_idx.items():
        ent = uni.get(nm)
        if not ent:
            continue
        sg, po, pc = ent
        if sg != want_seg:
            continue
        rendered = bmap.get(pc, 0) + po
        if want_off is None or rendered == want_off:
            return idx, rendered, nm
    return None


def inject_side(work, side, iso_path, chains, uni):
    counts = {"F1": 0, "F1b": 0, "F2": 0, "F3": 0, "F3b": 0, "F3x": 0,
              "FI": 0}
    n_extdef = 0
    for ordn in (ORD,) + TAIL_ORDS:
        T, missing, segname = iso_missing(iso_path, work, side, ordn,
                                          chains)
        # the offset-pinned mint publics + the amendment-A base-0 cell
        # -start seats ride the same universe (they are created by the
        # --mint pre-TASM pass; on an already-minted tree the provider
        # PUBDEFs supply them - here we arm the names either way so the
        # OBJ pass is mint-pass-order-independent)
        for r in T["recs"]:
            if r["stn"] == 2 and r["add"]:
                nm = f"@Op{r['t1']}_{r['t2']:04x}$qnv"
                if nm not in uni:
                    uni[nm] = (_segname_for(r["t1"]), r["t2"], None)
            if r["stn"] in (3, 5) and not r["alg"] and not r["add"]:
                nm = f"@Op{r['t1']}_0000$qnv"
                if nm not in uni:
                    ch = chains.get(_segname_for(r["t1"])) or []
                    uni[nm] = (_segname_for(r["t1"]), 0,
                               ch[0][0] if ch else None)
            if r["stn"] == 2 and not r["alg"] and not r["add"] \
                    and r["t1"] != ordn:
                # THE F3x SEAT ARMING (the boot-45 falsifier: the
                # cross-seg fd52 POINTER law demands the target's base-0
                # public, incl. cross-seg stn2-noadd targets - the mint
                # pass lands it; uni armed either way)
                nm = f"@Op{r['t1']}_0000$qnv"
                if nm not in uni:
                    ch = chains.get(_segname_for(r["t1"])) or []
                    uni[nm] = (_segname_for(r["t1"]), 0,
                               ch[0][0] if ch else None)
        # per-cell rows in iso record order
        rows_by_cell = {name: [] for name, _b, _e in chains.get(segname, [])}
        for r in missing:
            for name, lo, hi in chains.get(segname, []):
                if lo <= r["soff"] < hi:
                    rows_by_cell[name].append(r)
                    break
            else:
                raise Refuse(f"iso site {r['soff']:#x} owns to no staged "
                             "cell")
        for name, base, _end in chains.get(segname, []):
            rows = rows_by_cell.get(name, [])
            if not rows:
                continue
            path = os.path.join(work, name + ".OBJ")
            data = open(path, "rb").read()
            recs = parse_records(data)
            old_exts = []
            for t, body in recs:
                if t == REC_EXTDEF:
                    old_exts += extdef_names(body)
            ext_idx = {nm: i + 1 for i, nm in enumerate(old_exts)}

            # per-LEDATA subrecord plan (site -> encoded bytes), iso record
            # order.  Family laws (probe /tmp/ext16tail146 under the
            # production flags /Tw /c /m /f /P-, + the boot-proven 024
            # battery): F1/F1b = fd52 loc5/loc3 + base-0 seat + disp16
            # (tgtB = puboff - 1 + disp; image word KEPT); F2 = fd56 loc2
            # no-disp (tgtB = mint offset EXACT); F3 = the standing
            # thread-form datum law (tgtB = 0, img ff ff kept); F3b =
            # explicit fd54 + LEDATA datum := t2 (probe V6/V7: tgtB =
            # datum EXACT, img kept); F3x = fd50 + stub SEGDEF for the
            # foreign target segment + disp = t2 + 1 (probe U1/U2: tgtB =
            # disp - 1, add=0); FI = fd52 + the import-bound EXTDEF +
            # disp 1 (probe T10: (05 01 soff modref ordinal), the IMPORT.
            # LIB bind + modref-merge law).
            plan = []  # (led_k, mpo, sub_bytes, fam)
            for r in rows:
                fam = classify(r, ordn)
                if fam in ("F1", "F1b", "F2", "FI"):
                    span = 4
                else:
                    span = 2
                mpo, led_k, pull = host_ledata(recs, base, r["soff"], span)
                if pull:
                    apply_pull(recs, led_k, pull, base, r["soff"])
                    mpo, led_k, _ = host_ledata(recs, base, r["soff"], span)
                if fam == "F3":
                    # self-seg via the module's own SEGDEF (index 1, the
                    # single-segment cell law) - no name, no EXTDEF
                    sub = bytes([0x88 | ((mpo >> 8) & 3), mpo & 0xFF,
                                 0x54, 1])
                    # inverse-datum edit: LEDATA word at the site :=
                    # (mpo + 2) (the readout-014 datum-carry law; TLINK's
                    # BASE-segidx fold = tgtB = datum_word - (mpo + 2) =
                    # 0; the image word parks ff ff at render = iso)
                    b = bytearray(recs[led_k][1])
                    b[3 + mpo] = (mpo + 2) & 0xFF
                    b[3 + mpo + 1] = ((mpo + 2) >> 8) & 0xFF
                    recs[led_k][1] = bytes(b)
                elif fam == "F3b":
                    # explicit fd54 + LEDATA datum := t2 (probe V6/V7 law:
                    # tgtB = the datum word EXACTLY under /f; img kept)
                    sub = bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF,
                                 0x54, 1])
                    b = bytearray(recs[led_k][1])
                    b[3 + mpo] = r["t2"] & 0xFF
                    b[3 + mpo + 1] = (r["t2"] >> 8) & 0xFF
                    recs[led_k][1] = bytes(b)
                elif fam == "F3x":
                    # cross-seg stn2-noadd: THE CROSS-SEG FD52 POINTER LAW
                    # (the 152 trio law + the 147 seat law).  The 147
                    # stub-SEGDEF law is RETIRED (the boot-44c falsifier:
                    # the stub resolves near in rigs, collides with the
                    # resident export in the campaign link = "Fixup
                    # overflow at SEG12C:0256 target = Op1_41cb").  The
                    # fd12 DGROUP-frame law is RETIRED TOO (the boot-45c
                    # falsifier: the GRPDEF joins every host CODE cell to
                    # DGROUP = "Group DGROUP exceeds 64K", both binaries).
                    # fd52 = frame method 5 (TARGET's frame - no group
                    # join, no GRPDEF) + the seat EXTDEF + disp16,
                    # L3+loc2 tag (0xC8, the F3b site form): tgtB =
                    # puboff - 1 + disp = t2 (the U4-measured tuple
                    # (02,00,soff,target-seg,t2), add=0) - the 147-proven
                    # F1/F1b seat+disp fold at the POINTER tag.
                    seat_nm = f"@Op{r['t1']}_0000$qnv"
                    reuse = _reuse_ext(ext_idx, uni, chains,
                                       _segname_for(r["t1"]), 0)
                    if reuse is not None:
                        ti = reuse[0]          # 157: zero-growth reuse
                    else:
                        if seat_nm not in uni:
                            raise Refuse(
                                f"F3x row {r['soff']:#x} needs the "
                                f"base-0 mint {seat_nm} - run "
                                "`ext16fix.py --mint` before TASM")
                        if seat_nm not in ext_idx:
                            ext_idx[seat_nm] = len(ext_idx) + 1
                        ti = ext_idx[seat_nm]
                    _nm, puboff, _cell = seg_seat_base0(uni, r["t1"],
                                                        chains, side)
                    disp = (r["t2"] - puboff + 1) & 0xFFFF
                    sub = (bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF,
                                  0x52]) + fp_sidecar.omf_idx(ti)
                           + struct.pack("<H", disp))
                elif fam == "FI":
                    nm = _imp_name(r["t1"], r["t2"])
                    if nm not in ext_idx:
                        ext_idx[nm] = len(ext_idx) + 1
                    ti = ext_idx[nm]
                    sub = (bytes([0xD4 | ((mpo >> 8) & 3), mpo & 0xFF,
                                  0x52]) + fp_sidecar.omf_idx(ti)
                           + struct.pack("<H", 1))
                else:
                    # F1/F1b: the amendment-A base-0 seat law + the fd52
                    # disp fold; F2: fd56-no-disp on the offset-pinned
                    # mint public (tgtB = the mint offset EXACTLY)
                    if fam in ("F1", "F1b") and r["t1"] == ordn:
                        # THE SELF-SEG FD50 LAW (probe /tmp/ext16tail146
                        # W1/W2/W3 + the 023 boot-40 fd50 law): the
                        # module's OWN SEGDEF targets its own segment -
                        # ZERO EXTDEF, zero table growth (the 157 budget
                        # law); render (st,00,soff,own,disp-1), t2 exact,
                        # img kept (P=0 non-additive, the F1 img class).
                        disp = (r["t2"] + 1) & 0xFFFF
                        loctag = 0xD4 if fam == "F1" else 0xCC
                        sub = (bytes([loctag | ((mpo >> 8) & 3),
                                      mpo & 0xFF, 0x50, 1])
                               + struct.pack("<H", disp))
                    elif fam in ("F1", "F1b"):
                        nm, puboff, _cell = seg_seat_base0(uni, r["t1"],
                                                           chains, side)
                        loctag = 0xD4 if fam == "F1" else 0xCC
                        reuse = _reuse_ext(ext_idx, uni, chains,
                                           _segname_for(r["t1"]), None)
                        if reuse is not None:
                            ti, puboff, nm = reuse   # 157: zero table growth
                        elif nm not in ext_idx:
                            ext_idx[nm] = len(ext_idx) + 1
                        ti = ext_idx[nm]
                        disp = (r["t2"] - puboff + 1) & 0xFFFF
                        sub = (bytes([loctag | ((mpo >> 8) & 3),
                                      mpo & 0xFF, 0x52])
                               + fp_sidecar.omf_idx(ti)
                               + struct.pack("<H", disp))
                    else:
                        nm = seg_seat_exact(uni, r["t1"], r["t2"])
                        reuse = _reuse_ext(ext_idx, uni, chains,
                                           _segname_for(r["t1"]), r["t2"])
                        if reuse is not None:
                            ti = reuse[0]        # 157: zero table growth
                        else:
                            if nm not in uni:
                                raise Refuse(
                                    f"F2 row {r['soff']:#x} needs the mint "
                                    f"public {nm} - run "
                                    "`ext16fix.py --mint` before TASM "
                                    "(SPEC section 5.2)")
                            if nm not in ext_idx:
                                ext_idx[nm] = len(ext_idx) + 1
                            ti = ext_idx[nm]
                        sub = (bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF,
                                      0x56]) + fp_sidecar.omf_idx(ti))
                plan.append((led_k, mpo, sub, fam))
            # one EXTDEF record for the genuinely new names, before the
            # first LEDATA (the fp_sidecar law); cumulative-index law:
            # new names index after the last existing one, first-use order
            new_names = [nm for nm in ext_idx if nm not in old_exts]
            if new_names:
                # THE AMENDMENT-E REFUSAL (140 §5E, relaxed by fix wave
                # 2.5): the OMF 2-byte index form IS emitted now (the
                # omf_idx law in every builder), so the cumulative table
                # may cross 0x80; the 14-bit ceiling is the real limit
                if len(old_exts) + len(new_names) >= 0x4000:
                    raise Refuse(
                        f"{name}: cumulative EXTDEF count "
                        f"{len(old_exts) + len(new_names)} exceeds the "
                        "14-bit index (the amendment-E refusal, 140 §5E, "
                        "2.5-relaxed)")
                nb = bytearray()
                for nm in new_names:
                    nb += bytes([len(nm)]) + nm.encode("latin1") + b"\x00"
                first_led = next(k for k, (t, _b) in enumerate(recs)
                                 if t == REC_LEDATA)
                recs[first_led:first_led] = [[REC_EXTDEF, bytes(nb)]]
                n_extdef += len(new_names)
                plan = [(k + 1, m, s, f) for (k, m, s, f) in plan]
            by_led = {}
            for (k, m, s, f) in plan:
                by_led.setdefault(k, []).append((m, s, f))
            for k in sorted(by_led, reverse=True):
                subs = b"".join(s for _m, s, _f in by_led[k])
                j = k + 1
                while j < len(recs) and recs[j][0] == REC_FIXUPP:
                    j += 1
                recs[j:j] = [[REC_FIXUPP, subs]]
                for _m, _s, f in by_led[k]:
                    counts[f] += 1
            open(path, "wb").write(emit_records(recs))
            # self-check: re-parse; every planned (led, mpo) must surface
            # anchored.  The FIXUPP inserts run in DESCENDING led order so
            # each insert never shifts a lower plan index, but a plan led
            # index IS shifted by every insert below it - add one per
            # DISTINCT lower plan led (the multi-LEDATA tail cells).
            chk = parse_records(open(path, "rb").read())
            anchors = existing_anchors(chk)
            dist = sorted({k for (k, _m, _s, _f) in plan})
            for (k, m, _s, _f) in plan:
                ks = k + dist.index(k)
                if (ks, m) not in anchors:
                    raise Refuse(f"{name}: injected seat led@{k} (post "
                                 f"insert {ks}) mpo {m:#x} did not "
                                 "surface")
    return counts, n_extdef


def classify(r, ordn):
    if r["stn"] == 5 and r["alg"] == 1 and not r["add"]:
        return "FI"
    if r["stn"] == 5 and not r["alg"] and not r["add"]:
        return "F1"
    if r["stn"] == 3 and not r["alg"] and not r["add"]:
        return "F1b"
    if r["stn"] == 2 and r["add"]:
        return "F2"
    if r["stn"] == 2 and not r["alg"] and not r["add"]:
        if r["t1"] != ordn:
            return "F3x"          # cross-seg (incl. t2==0: fd50 disp 1)
        return "F3" if r["t2"] == 0 else "F3b"
    raise Refuse(f"unclassified iso record st={r['stn']} alg={r['alg']} "
                 f"add={r['add']}")


def _lnames_all(recs):
    """The module's LNAMES names, 1-based idx -> name."""
    out, idx = [], 1
    for t, body in recs:
        if t == 0x96:
            p = 0
            while p < len(body):
                ln = body[p]
                out.append((idx, body[p + 1:p + 1 + ln].decode("latin1")))
                idx += 1
                p += 1 + ln
    return out


def ensure_stub_segdef(recs, work, side, t1, chains):
    """The stub-SEGDEF law (probe /tmp/ext16tail146 U1/U2): append the
    module's LNAMES + a zero-length SEGDEF naming the FOREIGN target
    segment; TLINK merges it with the link's segment by name (align and
    combine replicated verbatim from the target segment's first cell's
    own SEGDEF ACBP byte) and fd50 renders
    (02 00 soff <seg ordinal> disp - 1), add=0 - the cross-seg stn2-noadd
    law.  Returns (module seg idx, records inserted).  Idempotent: an
    existing module SEGDEF of the same name wins."""
    segname = _segname_for(t1)
    names = _lnames_all(recs)
    segks = [k for k, (t, _b) in enumerate(recs) if t in (0x98, 0x99)]
    for si, k in enumerate(segks, start=1):
        body = recs[k][1]
        acbp = body[0]
        o = 1
        if (acbp >> 5) == 0:
            o += 1
        o += 2
        ni = body[o]
        for idx, nm in names:
            if idx == ni and nm == segname:
                return si, 0
    ch = chains.get(segname) or []
    if not ch:
        raise Refuse(f"stub SEGDEF: no provider chain for {segname}")
    trecs = parse_records(open(os.path.join(work, ch[0][0] + ".OBJ"),
                               "rb").read())
    tacbp = next(b[0] for t, b in trecs if t in (0x98, 0x99))
    add = [segname] if all(nm != segname for _i, nm in names) else []
    # class name = the target cell's SEGDEF class idx -> its LNAMES name
    tnames = dict(_lnames_all(trecs))
    tbody = next(b for t, b in trecs if t in (0x98, 0x99))
    to = 1 + (1 if (tbody[0] >> 5) == 0 else 0) + 2
    tni, tci = tbody[to], tbody[to + 1]
    cls = tnames.get(tci, "CODE")
    cls_idx = next((i for i, nm in names if nm == cls), None)
    if cls_idx is None:
        add.append(cls)
    n_ins = 0
    if add:
        nb = bytearray()
        for nm in add:
            nb += bytes([len(nm)]) + nm.encode("latin1")
        lk = max(k for k, (t, _b) in enumerate(recs) if t == 0x96)
        recs[lk + 1:lk + 1] = [[0x96, bytes(nb)]]
        names = names + [(len(names) + 1 + j, nm)
                         for j, nm in enumerate(add)]
        n_ins += 1
    name_idx = next(i for i, nm in names if nm == segname)
    cls_idx = next(i for i, nm in names if nm == cls)
    sk = max(k for k, (t, _b) in enumerate(recs) if t in (0x98, 0x99))
    body = bytes([tacbp, 0, 0, name_idx, cls_idx, 1])
    # sk is post-LNAMES-insert (already shifted); insert right after it
    recs[sk + 1:sk + 1] = [[0x98, body]]
    return len(segks) + 1, n_ins + 1


def patch_f1_seats(work, side, iso_path, chains, uni):
    """THE AMENDMENT-A LANDING (140 §5A) on the already-injected ord-16
    plane: every fd52 loc5 subrecord whose rendered tuple (puboff - 1 +
    disp, pub seg) != the iso tuple at its seat is REWRITTEN IN PLACE to
    the base-0 cell-start seat (EXTDEF idx -> @Op<t1>_0000, disp =
    iso_t2 + 1) - a 6-byte length-stable subrecord patch, no re-chunk.
    Tied rows are untouched; re-runs are a no-op (the projected ord-16
    F1 fm 57 -> 0, self-contained)."""
    T = load_ne(iso_path, 16)
    iso_by_soff = {r["soff"]: r for r in T["recs"]}
    segname = "SEG16C"
    n_patch = 0
    n_new_ext = 0
    # the patch universe = same-side cells INCLUDING the tool's own
    # SEG16C cells (their TASM-compiled mint publics carry the landed
    # F1 rows' targets - the inject-side exclusion law does not apply
    # here; the 110 per-side law still does)
    uni = pub_universe(work, side)
    for cell, base, _end in chains.get(segname, []):
        path = os.path.join(work, cell + ".OBJ")
        m = obj_gate.parse_obj(path)
        sgs = module_segnames(m)
        for t, body in parse_records(open(path, "rb").read()):
            if t in (REC_PUBDEF, 0x91):
                for nm, sg, off in pubdef_entries(body, sgs):
                    if nm not in uni:
                        uni[nm] = (sg, off, cell)
        recs = parse_records(open(path, "rb").read())
        # module EXTDEF universe (all EXTDEF records, cumulative idx law)
        exts, ext_at = [], []
        for k, (t, body) in enumerate(recs):
            if t == REC_EXTDEF:
                for nm in extdef_names(body):
                    exts.append(nm)
                    ext_at.append((len(exts), k))
        ext_idx = {nm: i + 1 for i, nm in enumerate(exts)}
        iso_by_idx = {i + 1: nm for i, nm in enumerate(exts)}
        want = {}  # seat name -> [ (fix_k, p0, iso_row) ]
        for k, (t, body) in enumerate(recs):
            if t != REC_FIXUPP:
                continue
            li = max(j for j in range(k) if recs[j][0] == REC_LEDATA)
            off = int.from_bytes(recs[li][1][1:3], "little")
            for (p0, loc, fd, pend, mpo) in subrec_walk(body):
                if loc != 5 or fd != 0x52:
                    continue
                extidx = body[p0 + 3]
                disp = body[p0 + 4] | (body[p0 + 5] << 8)
                nm = iso_by_idx.get(extidx)
                ent = uni.get(nm) if nm else None
                if ent is None:
                    continue
                sg, puboff, pc = ent
                soff = base + off + mpo
                isr = iso_by_soff.get(soff)
                if isr is None:
                    continue
                # TLINK renders a PUBDEF at its contribution base + record
                # offset - the cellbase term IS the 140 §2 bug class, so
                # the tie check models it
                tb = chains.get(sg) or []
                cellbase = next((b for c, b, _e in tb if c == pc), None)
                if cellbase is None:
                    continue
                if sg == _segname_for(isr["t1"]) and \
                        (cellbase + puboff - 1 + disp) & 0xFFFF == isr["t2"]:
                    continue          # tied - amendment-A-consistent
                seat_nm = f"@Op{isr['t1']}_0000$qnv"
                want.setdefault(seat_nm, []).append((k, p0, isr))
        if not want:
            continue
        # synth EXTDEFs for unknown seats (the fp_sidecar law), then patch
        new_names = [nm for nm in want if nm not in ext_idx]
        all_names = list(dict.fromkeys(exts + new_names))
        if len(all_names) >= 0x4000:
            raise Refuse(f"{cell}: cumulative EXTDEF count "
                         f"{len(all_names)} exceeds 14 bits (amendment E, "
                         "2.5-relaxed)")
        if new_names:
            nb = bytearray()
            for nm in new_names:
                nb += bytes([len(nm)]) + nm.encode("latin1") + b"\x00"
            first_led = next(k for k, (t, _b) in enumerate(recs)
                             if t == REC_LEDATA)
            recs[first_led:first_led] = [[REC_EXTDEF, bytes(nb)]]
            n_new_ext += len(new_names)
            # fixup record list indices after the insert point shift by 1
            want = {nm: [(k + 1, p0, r) for (k, p0, r) in v]
                    for nm, v in want.items()}
            ext_idx = {nm: i + 1 for i, nm in enumerate(all_names)}
        for nm, hits in want.items():
            ti = ext_idx[nm]
            for (k, p0, isr) in hits:
                b = bytearray(recs[k][1])
                # the 1-byte datum slot widens to the 2-byte form iff
                # ti >= 0x80 (fix wave 2.5): splice, keep the disp16 tail
                enc = fp_sidecar.omf_idx(ti)
                disp = (isr["t2"] + 1) & 0xFFFF
                tail = bytes(b[p0 + 4:])
                b[p0 + 3:] = enc + disp.to_bytes(2, "little") + tail
                recs[k][1] = bytes(b)
                n_patch += 1
        open(path, "wb").write(emit_records(recs))
    return n_patch, n_new_ext


def host_ledata(recs, base, soff, span):
    """(mpo, led_k, pull_needed) for site soff; span = 4 (F1/F1b/FI/F2
    probe-measured 4-byte sites) or 2 (the stn2 families).  LEDATA ver 1
    AND ver 2 records host (the tail cells carry TASM ver-2 LEDATA with
    the same [ver][dataoff:2][data] geometry - measured H0000E8-class)."""
    cellrel = soff - base
    for k, (t, body) in enumerate(recs):
        if t != REC_LEDATA or body[0] not in (1, 2):
            continue
        off = int.from_bytes(body[1:3], "little")
        dlen = len(body) - 3
        if off <= cellrel < off + dlen:
            if cellrel + span <= off + dlen:
                return cellrel - off, k, 0
            return cellrel - off, k, (cellrel + span) - (off + dlen)
    raise Refuse(f"site {soff:#x} outside every LEDATA")


def apply_pull(recs, led_k, pull, base, soff):
    """fp_sidecar re-chunk: pull the head bytes of the NEXT LEDATA across
    the split, then re-base the following FIXUPP's subrecords (the rebase
    law, readout 010)."""
    body = recs[led_k][1]
    off = int.from_bytes(body[1:3], "little")
    nk = led_k + 1
    while nk < len(recs) and recs[nk][0] != REC_LEDATA:
        nk += 1
    if nk >= len(recs):
        raise Refuse(f"site {soff:#x} crosses the last LEDATA")
    nbody = recs[nk][1]
    noff = int.from_bytes(nbody[1:3], "little")
    if nbody[0] not in (1, 2) or noff != off + len(body) - 3:
        raise Refuse(f"LEDATA gap before site {soff:#x}")
    recs[led_k][1] = body[:3] + body[3:] + nbody[3:3 + pull]
    rest = nbody[3 + pull:]
    old_base, new_base = noff, noff + pull
    if rest:
        recs[nk][1] = bytes([nbody[0]]) + struct.pack("<H", noff + pull) + rest
    else:
        del recs[nk]
        old_base, new_base = noff, off
    # re-base the FIXUPP record(s) following the pulled LEDATA
    j = led_k + 1
    n = 0
    while j < len(recs) and recs[j][0] == REC_FIXUPP:
        n += fix_data_path(recs, led_k, old_base, new_base, j)
        j += 1
    return n



# ------------------------------------------------------------ --mint pass

def _db_rows(path):
    """[(lineno, start, nops, ops[list of str], comment)] for every DB data
    row of one staged cell - the row-start offsets ride the row comments
    (the 0xNNNN law, every cell's own coordinate system)."""
    rows = []
    for lineno, line in enumerate(open(path), start=1):
        m = re.match(r"\s+DB\s+((?:0[0-9a-fA-F]+h(?:\s*,\s*)?)+)\s*;[\s;]*(0x[0-9a-fA-F]+)", line)
        if m:
            ops = [o.strip() for o in m.group(1).rstrip(",").split(",") if o.strip()]
            rows.append((lineno, int(m.group(2), 16), len(ops), ops, line))
    return rows


def provider_map(srcdir, rsp_side=None, objdir=None):
    """(segname, side) -> [(path, base, end, rows)] for the LINKED staged
    cells only (the RSP module list = the link-order authority; non-RSP
    vintage files carry module-relative row comments and poison the map -
    probe-measured: the stale H9861D32 seg-17 copy).  rsp_side = the RSP
    path for one side's provider discovery."""
    stems = None
    side_hint = None
    if rsp_side:
        stems_l = re.findall(r"D:\\SKEL43\\OBJ\\([A-Z0-9]+)\.OBJ",
                             open(rsp_side).read())
        stems = set(stems_l)
        _base = os.path.basename(rsp_side).upper()
        side_hint = "H" if "H16" in _base else ("U" if "UNL" in _base
                                                else None)
        rsp_idx = {st: i for i, st in enumerate(stems_l)}
    out = {}
    stem_entries = {}
    for fn in sorted(os.listdir(srcdir)):
        if not (fn.startswith(("H", "U", "C")) and fn.endswith(".ASM")):
            continue
        if stems is not None:
            # the RSP module list = the link-order authority; it admits
            # the C-prefixed twin cells (CGPADH/U, C0WH/U) as providers
            if fn[:-4] not in stems:
                continue
        elif not fn.startswith(("H", "U")):
            continue
        path = os.path.join(srcdir, fn)
        seg = None
        for line in open(path):
            m = re.match(r"([A-Za-z_][A-Za-z0-9_]*)\s+SEGMENT\b", line)
            if m:
                seg = m.group(1)
                break
        if seg is None:
            continue
        rows = _db_rows(path)
        if not rows:
            continue
        base = None
        hdr = open(path).read(8192)
        mb = re.search(r"SEGDEF at the (0x[0-9a-fA-F]+) start", hdr)
        if mb:
            base = int(mb.group(1), 16)          # the SEGDEF-start law
        if base is None or base < rows[0][1]:
            base = rows[0][1]                    # rows authoritative floor
        end = rows[-1][1] + rows[-1][2]
        if end < base:
            base = rows[0][1]                    # vintage-marker guard
        entry = (path, base, end, rows)
        stem_entries[fn[:-4]] = (seg, entry)
        out.setdefault((seg, side_hint or fn[0]),
                       []).append(entry)
    if objdir and os.path.isdir(objdir):
        # the OBJ-segdef alias pass: the wiring lanes renamed some cells'
        # OBJ SEGDEFs away from their ASM directive name (measured: the
        # SEG41C physical owns the _DATA-directive H0000E8-class cells -
        # the staged OBJ tree = the prior boot's, the SEGDEF names are
        # stable).  A renamed cell lands under BOTH keys; the mint
        # splits the ASM rows either way.
        for fn in sorted(os.listdir(srcdir)):
            _stem = fn[:-4]
            if not fn.endswith(".ASM") or _stem not in stem_entries:
                continue
            stem = _stem
            op = os.path.join(objdir, stem + ".OBJ")
            if not os.path.exists(op):
                continue
            try:
                om = obj_gate.parse_obj(op)
            except Exception:
                continue
            seg_asm, asm_entry = stem_entries.get(stem, (None, None))
            for osd in om.segdefs.values():
                oname = osd.get("name", "")
                if not oname or asm_entry is None:
                    continue
                lst = out.setdefault((oname, side_hint), [])
                if not any(os.path.basename(e[0]) == fn for e in lst):
                    lst.append(asm_entry)
    for k in out:
        out[k].sort(key=lambda c: rsp_idx.get(os.path.basename(c[0])[:-4],
                                              1 << 30))
    return out


def mint_demands(srcdir, iso_h, iso_u, work=None):
    """[(side, segname, off, name)] = every public the inject + patch
    passes need that may not exist yet, enumerated statically from the
    iso tables (the mint pass lands them as true splits; idempotence by
    label presence):
      (a) the F2 offset-pinned mints (stn2 add1 rows, ord 16 + the tail
          ords) - the SPEC 5.2 law;
      (b) the amendment-A base-0 cell-start seats @Op<t1>_0000 (stn3/stn5
          noadd target segs across the tail units + the ord-16 F1 seat
          segs still lacking the mint - the 140-A patch seats)."""
    out = []
    for side, iso in (("H", iso_h), ("U", iso_u)):
        rsps = {"H": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                  "S43H16.RSP"),
                "U": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                  "S43UNL.RSP")}
        pmap = provider_map(srcdir, rsps[side], objdir=work)
        seen = set()
        for ordn in (ORD,) + TAIL_ORDS:
            T = load_ne(iso, ordn)
            for r in T["recs"]:
                if r["stn"] == 2 and r["add"]:
                    nm = f"@Op{r['t1']}_{r['t2']:04x}$qnv"
                    if nm in seen:
                        continue
                    segname = _segname_for(r["t1"])
                    cands = pmap.get((segname, side))
                    if cands and any(nm in open(c[0]).read()
                                     for c in cands):
                        seen.add(nm)
                        continue     # the label exists (the landed
                                     # (02 04)-plane mints)
                    seen.add(nm)
                    out.append((side, segname, r["t2"], nm))
        for t1 in sorted({r["t1"] for ordn in (ORD,) + TAIL_ORDS
                          for r in load_ne(iso, ordn)["recs"]
                          if r["stn"] in (3, 5) and not r["alg"]
                          and not r["add"]}
                         | {r["t1"] for r in load_ne(iso, ORD)["recs"]
                            if r["stn"] == 5 and not r["alg"]
                            and not r["add"]}
                         | {r["t1"] for ordn in (ORD,) + TAIL_ORDS
                            for r in load_ne(iso, ordn)["recs"]
                            if r["stn"] == 2 and not r["alg"]
                            and not r["add"] and r["t1"] != ordn}):
            nm = f"@Op{t1}_0000$qnv"
            segname = _segname_for(t1)
            if nm in seen:
                continue
            cands = pmap.get((segname, side))
            have = bool(cands) and any(
                nm in open(c[0]).read() for c in cands)
            if not have:
                seen.add(nm)
                out.append((side, segname, 0, nm))
    return out


def _abs_rows(path, rows, base):
    """THE EVAL_ASM LAW: the cell's byte image (obj_gate.eval_asm - the
    complete mnemonic-width engine, the 143 cellaudit primitive) is the
    byte truth; each DB row's op bytes are located in the image in file
    order (cursor = the previous row's end), giving every DB row's
    absolute module-relative start with NO mnemonic width table.  X-FIX
    if a row's ops are not found in order (the map must stay monotone).
    Returns [(lineno, img_pos, nops, ops, line)]; img_pos = relative to
    the cell contribution (add the provider base for segment-absolute)."""
    try:
        img = obj_gate.eval_asm(path)[0]
    except Exception as e:
        raise Refuse(f"{os.path.basename(path)}: eval_asm cannot host a "
                     f"mint ({repr(e)[:80]})")
    out = []
    cursor = 0
    for (lineno, comment, nops, ops, line) in rows:
        opb = bytes(int(o.strip().rstrip("h"), 16) for o in ops)
        pos = img.find(opb, cursor)
        if pos < 0:
            raise Refuse(f"{os.path.basename(path)}: DB row at line "
                         f"{lineno} ({nops} B) not found in the "
                         f"eval_asm image at cursor {cursor:#x} - the "
                         "mint row-window map is not monotone")
        out.append((lineno, pos, nops, ops, line))
        cursor = pos + nops
    return out


def _mnemo_boundary(path, base, off):
    """The mnemonic-row boundary finder (the DD X-plane law): the line of
    the `CALL FAR`/`DD FAR` row whose CLEAN comment offset == off (the
    X-plane comments are segment-absolute, measured H0B4DFAB); None if
    no such row or the coordinate walk is inconsistent (X-FIX safe)."""
    running = base
    try:
        for lineno, line in enumerate(open(path), start=1):
            mc = re.match(r"\s+(CALL|DD)\s+FAR\b", line)
            if mc:
                if running == off:
                    return lineno
                running += 5 if mc.group(1) == "CALL" else 4
                continue
            m = re.match(r"\s+DB\s+((?:0[0-9a-fA-F]+h(?:\s*,\s*)?)+)"
                         r"\s*;[\s;]*(0x[0-9a-fA-F]+)", line)
            if m:
                running += len(m.group(1).rstrip(",").split(","))
    except Exception:
        return None
    return None


def mint_pass(srcdir, iso_h, iso_u, work=None):
    """The provider mints (the s2b offset-pinned contract + the 140 §5A
    base-0 cell-start seats): per (seg, off) without an existing public
    label on that side, REPLACE the provider cell's DB row at `off` with
    its TRUE byte-preserving split ([DB ops[:k]] [LABEL] [PUBLIC] [DB
    ops[k] ; off (mint)] [DB ops[k+1:]]) - the 143 §2.1 landed shape; the
    split block is spliced as separate lines so the byte-plane assert
    sees every piece (the pre-143 insert-after-row duplication law is
    retired here).  Byte plane asserted identical by full-file row
    reconstruction; idempotent by label presence; refuses on any
    non-split-safe offset (X-FIX class)."""
    n = 0
    for (side, segname, off, nm) in mint_demands(srcdir, iso_h, iso_u):
        rsps = {"H": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                  "S43H16.RSP"),
                "U": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                  "S43UNL.RSP")}
        pmap = provider_map(srcdir, rsps[side], objdir=work)
        cands = pmap.get((segname, side))
        if not cands:
            raise Refuse(f"mint {nm}: no {side}-side provider cell "
                         f"for {segname}")
        hit = next((c for c in cands if c[1] <= off < c[2]), None)
        if hit is None:
            raise Refuse(f"mint {nm}: no {side}-side provider cell "
                         f"covers {segname}:{off:#x}")
        path, base, end, rows = hit
        txt = open(path).read()
        if nm in txt:
            continue                      # idempotent: already minted
        rows = _abs_rows(path, rows, base)
        off_img = off - base
        row = next((x for x in rows if x[1] <= off_img < x[1] + x[2]),
                   None)
        mline = None if row is not None else \
            _mnemo_boundary(path, base, off)
        if row is None and mline is None:
            raise Refuse(f"mint {nm}: {segname}:{off:#x} outside every "
                         f"DB row of {os.path.basename(path)}")
        if row is None:
            # the seat sits exactly on a mnemonic-row boundary (the DD
            # X-plane law): the LABEL + PUBLIC insert before the row is
            # byte-preserving by construction
            lines = txt.split("\n")

            def _stream(lns):
                st = []
                for l2 in lns:
                    m2 = re.match(r"\s+DB\s+((?:0[0-9a-fA-F]+h(?:\s*,\s*)?)+)"
                                  r"\s*;[\s;]*[0-9]", l2)
                    if m2:
                        st += [int(o.strip().rstrip("h"), 16)
                               for o in m2.group(1).rstrip(",").split(",")
                               if o.strip()]
                return st

            old_full = _stream(lines)
            lines[mline - 1:mline - 1] = [f"{nm} LABEL BYTE",
                                              f"        PUBLIC {nm}"]
            if _stream(lines) != old_full:
                raise Refuse(f"mint {nm}: byte-plane drift on "
                             f"{os.path.basename(path)} (X-FIX)")
            open(path, "w").write("\n".join(lines))
            n += 1
            print(f"MINTED {side} {segname} {off:#06x} {nm} -> "
                  f"{os.path.basename(path)}:{mline} (boundary)")
            continue
        lineno, rstart, nops, ops, _line = row
        rstart += base                   # img_pos -> segment-absolute
        k = off_img - (rstart - base)
        # carry any debt/comment tail of the original row onto the last
        # split piece (comments are inert to TASM/obj_gate/mint)
        orig = open(path).read().split("\n")[lineno - 1]
        tail = ""
        m = re.match(r"\s+DB [^;]*;[\s;]*0x[0-9a-fA-F]+(.*)$", orig)
        if m and m.group(1).strip():
            tail = " " + m.group(1).strip()
        new = []
        if k:
            new.append(f"        DB {', '.join(ops[:k])}    ; {rstart:#06x}")
        new.append(f"{nm} LABEL BYTE")
        new.append(f"        PUBLIC {nm}")
        new.append(f"        DB {ops[k]}    ; {off:#06x} (mint {nm})")
        if k + 1 < nops:
            new.append(f"        DB {', '.join(ops[k+1:])}    ; "
                       f"{off+1:#06x}{tail}")
        elif tail:
            new[-1] = new[-1] + tail
        lines = open(path).read().split("\n")

        def _stream(lns):
            st = []
            for l2 in lns:
                m2 = re.match(r"\s+DB\s+((?:0[0-9a-fA-F]+h(?:\s*,\s*)?)+)"
                              r"\s*;[\s;]*[0-9]", l2)
                if m2:
                    st += [int(o.strip().rstrip("h"), 16)
                           for o in m2.group(1).rstrip(",").split(",")
                           if o.strip()]
            return st

        old_full = _stream(lines)
        lines[lineno - 1:lineno] = new      # the TRUE split: replace
        if _stream(lines) != old_full:
            raise Refuse(f"mint {nm}: byte-plane drift on "
                         f"{os.path.basename(path)} (X-FIX)")
        open(path, "w").write("\n".join(lines))
        n += 1
        print(f"MINTED {side} {segname} {off:#06x} {nm} -> "
              f"{os.path.basename(path)}:{lineno} (true split)")
    print(f"ext16fix --mint: {n} mint(s)")
    return 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--iso-h", default="iso_extract/HH16.EXE")
    ap.add_argument("--iso-u", default="iso_extract/UNLOCK.EXE")
    ap.add_argument("--list", action="store_true",
                    help="print every mint demand and exit (no edits)")
    ap.add_argument("--mint", action="store_true",
                    help="the pre-TASM pass: split the provider cells' DB "
                         "rows at the F2 target offsets and the base-0 "
                         "cell-start seats, inserting the offset-pinned "
                         "LABEL BYTE + PUBLIC mints (idempotent, "
                         "byte-plane asserted true splits)")
    ap.add_argument("--src", default=None,
                    help="the staged SRC dir for --mint "
                         "(default: $WORK/../SKEL43/SRC)")
    a = ap.parse_args()
    try:
        return _run(a)
    except Refuse as e:
        print(f"X-FIX: {e}")
        return 4


def _run(a):
        if a.mint:
            srcdir = a.src or os.path.join(os.path.dirname(
                os.path.abspath(a.work)), "SRC")
            return mint_pass(srcdir, a.iso_h, a.iso_u, work=a.work)
        if a.list:
            for (side, seg, off, nm) in mint_demands(
                    os.path.join(os.path.dirname(os.path.abspath(a.work)),
                                 "SRC"), a.iso_h, a.iso_u):
                print(f"MINT {side} {seg} {off:#06x} {nm}")
            return 0
        tot_f = {"F1": 0, "F1b": 0, "F2": 0, "F3": 0, "F3b": 0, "F3x": 0,
                 "FI": 0}
        tot_e = 0
        tot_p = 0
        for side, isop in (("H", a.iso_h), ("U", a.iso_u)):
            chains = seg_chains(a.work, side)
            uni = pub_universe(a.work, side)
            np_, _ne = patch_f1_seats(a.work, side, isop, chains, uni)
            nf, ne = inject_side(a.work, side, isop, chains, uni)
            for k in tot_f:
                tot_f[k] += nf[k]
            tot_e += ne
            tot_p += np_
            print(f"ext16fix {side}: patch F1 seats {np_}, "
                  + ", ".join(f"{k} {nf[k]}" for k in nf)
                  + f", extdef synth {ne}")
        print("ext16fix total: patch " + str(tot_p) + ", "
              + ", ".join(f"{k} {tot_f[k]}" for k in tot_f)
              + f", extdef {tot_e}")
        return 0


if __name__ == "__main__":
    sys.exit(main())
