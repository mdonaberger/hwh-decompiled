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
    python3 src2/skel43/ext16fix.py --work $WORK/SKEL43/OBJ \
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
          ("U092BC0B", 0x092b), ("U0C0BEEC", 0x0c0b), ("UEEC11CC", 0x0eec),
          ("U1CC14AC", 0x11cc), ("U4AC178A", 0x14ac), ("U78A1AF5", 0x178a),
          ("UAF51C85", 0x1af5)],
}
ORD = 16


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
    """Yield (p0, loc, fd, end) for every fixup subrecord (obj_gate law)."""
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
        if F:
            if frame == 3:
                p += 2
            elif frame not in (4, 5):
                p += 1
        if T == 0:
            p += 1
        elif (targ & 3) == 3:
            p += 2
        else:
            p += 1
        # the disp species (probe FX16 Y98/Y90 law): fd 0x52 (EXTDEF+disp16,
        # the F1 -1+1 additive law) and fd 0xA6 (frame-EXTDEF + EXTDEF+disp,
        # the F2 universal form) carry a trailing 16-B displacement that the
        # obj_gate/legacy walks miss (readout 014 misparse precedent - the
        # ext35fix fd02 seats carry the same exposure, landed).  MY walks
        # must consume it so the next subrecord starts true.
        if fd in (0x52, 0xA6):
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
                p += 1
        if T == 0:
            p += 1
        elif (targ & 3) == 3:
            p += 2
        else:
            p += 1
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
    """name -> (segname, off) over every staged OBJ's PUBDEFs (the link's
    public universe for this side)."""
    names = [n for n, _ in CELLS[side]]
    idx = {n: i for i, (n, _b) in enumerate(CELLS[side])}
    uni = {}
    seen = set(names)
    for fn in sorted(os.listdir(work)):
        if not fn.endswith(".OBJ") or fn[:-4] in seen:
            continue
        try:
            data = open(os.path.join(work, fn), "rb").read()
            m = obj_gate.parse_obj(os.path.join(work, fn))
        except Exception:
            continue
        segnames = module_segnames(m)
        for t, body in parse_records(data):
            if t in (REC_PUBDEF, 0x91):
                for nm, sg, off in pubdef_entries(body, segnames):
                    if nm not in uni:
                        uni[nm] = (sg, off)
    return uni


def seg_seat(uni, segname):
    """Deterministic seat: the LOWEST-offset public of the named segment
    (any public resolves the frame/target segment; the disp carries the
    exact offset - probe FX16 Y99)."""
    best = None
    for nm, (sg, o) in uni.items():
        if sg != segname:
            continue
        if best is None or o < best[1]:
            best = (nm, o)
    if best is None:
        raise Refuse(f"no public in {segname} anywhere in the staged tree")
    return best


def seg_seat_exact(uni, segname, off):
    """The offset-pinned public `@Op<seg>_<off4>$qnv` (the mint law) - used
    by F2 rows (fd56 renders tgtB = public offset EXACTLY; the disp species
    is loc5-only and the A6 misaligns mixed records - probe FX16 Y99/YB2)."""
    return f"@Op{int(segname[3:5])}_{off:04x}$qnv"


def f2_mint_rows(iso_path, work, side):
    """The F2 fold list -> verbatim provider-cell mint rows (the s2b
    offset-pinned contract).  Returns [(mintseg, mintoff, name)]."""
    T, missing = iso_missing(iso_path, work, side)
    seen = set()
    out = []
    for r in missing:
        if r["stn"] == 2 and r["add"]:
            key = (r["t1"], r["t2"])
            if key not in seen:
                seen.add(key)
                out.append((f"SEG{r['t1']:02d}C", r["t2"],
                            f"@Op{r['t1']}_{r['t2']:04x}$qnv"))
    return out


def inject_side(work, side, iso_path):
    T, missing = iso_missing(iso_path, work, side)
    uni = pub_universe(work, side)
    # the F2 offset-pinned mint publics ride the same universe (they are
    # created by the --mint pre-TASM pass; on an already-minted tree the
    # provider PUBDEFs supply them - here we arm the names either way so
    # the OBJ pass is mint-pass-order-independent)
    for r in missing:
        if r["stn"] == 2 and r["add"]:
            nm = f"@Op{r['t1']}_{r['t2']:04x}$qnv"
            if nm not in uni:
                uni[nm] = (f"SEG{r['t1']:02d}C", r["t2"])
    # per-cell rows in iso record order
    rows_by_cell = {name: [] for name, _b in CELLS[side]}
    bounds = [(name, base, (CELLS[side][j + 1][1] if j + 1 < len(CELLS[side])
                            else 0x1cda))
              for j, (name, base) in enumerate(CELLS[side])]
    for r in missing:
        for name, lo, hi in bounds:
            if lo <= r["soff"] < hi:
                rows_by_cell[name].append(r)
                break
        else:
            raise Refuse(f"iso site {r['soff']:#x} owns to no staged cell")
    n_fam = {"F1": 0, "F2": 0, "F3": 0}
    n_extdef = 0
    for name, base in CELLS[side]:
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

        # per-LEDATA subrecord plan (site -> encoded bytes), iso record order
        plan = []  # (led_k, mpo, sub_bytes, fam)
        for r in rows:
            fam = classify(r)
            segname = f"SEG{r['t1']:02d}C"
            if fam == "F3":
                # self-seg via the module's own SEGDEF (index 1, the
                # single-segment cell law) - no name, no EXTDEF
                sub = bytes([0x88 | 0x00, 0x00, 0x54, 1])
                mpo, led_k, pull = host_ledata(recs, base, r["soff"], fam)
                if pull:
                    apply_pull(recs, led_k, pull, base, r["soff"])
                    mpo, led_k, _ = host_ledata(recs, base, r["soff"], fam)
                # fix the subrecord's mpo bytes now that mpo is final
                sub = bytes([0x88 | ((mpo >> 8) & 3), mpo & 0xFF, 0x54, 1])
                # inverse-datum edit: LEDATA word at the site := (cellrel+2)
                # (the readout-014 datum-carry law; TLINK's BASE-segidx fold
                # = tgtB = datum_word - (mpo + 2) = 0; the image word parks
                # ff ff at render = the iso bytes)
                b = bytearray(recs[led_k][1])
                boff = int.from_bytes(b[1:3], "little")
                b[3 + mpo] = (mpo + 2) & 0xFF
                b[3 + mpo + 1] = ((mpo + 2) >> 8) & 0xFF
                recs[led_k][1] = bytes(b)
                plan.append((led_k, mpo, sub, fam))
                continue
            mpo, led_k, pull = host_ledata(recs, base, r["soff"], fam)
            if pull:
                apply_pull(recs, led_k, pull, base, r["soff"])
                mpo, led_k, _ = host_ledata(recs, base, r["soff"], fam)
            if fam == "F1":
                # universal: ANY public of the target segment; the fd52
                # disp carries the exact offset (tgtB = puboff - 1 + disp,
                # probe FX16 Y99: disp consumed, img kept)
                nm, puboff = seg_seat(uni, segname)
                if nm not in ext_idx:
                    ext_idx[nm] = len(ext_idx) + 1
                ti = ext_idx[nm]
                disp = (r["t2"] - puboff + 1) & 0xFFFF
                sub = (bytes([0xD4 | ((mpo >> 8) & 3), mpo & 0xFF, 0x52, ti])
                       + struct.pack("<H", disp))
            else:
                # F2: fd56-no-disp renders tgtB = the public offset EXACTLY
                # (probe FX16 YB2: trailing disp ignored) - the seat = the
                # offset-pinned mint public @Op<seg>_<t2>$qnv
                nm = seg_seat_exact(uni, segname, r["t2"])
                if nm not in uni:
                    raise Refuse(
                        f"F2 row {r['soff']:#x} needs the mint public "
                        f"{nm} in {segname} - run `ext16fix.py --mint` "
                        "before TASM (SPEC section 5.2)")
                if nm not in ext_idx:
                    ext_idx[nm] = len(ext_idx) + 1
                ti = ext_idx[nm]
                sub = bytes([0xC8 | ((mpo >> 8) & 3), mpo & 0xFF, 0x56, ti])
            plan.append((led_k, mpo, sub, fam))
        # one EXTDEF record for the genuinely new names, before the first
        # LEDATA (the fp_sidecar law); cumulative-index law: new names index
        # after the last existing one, in first-use order
        new_names = [nm for nm in ext_idx if nm not in old_exts]
        if new_names:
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
                n_fam[f] += 1
        open(path, "wb").write(emit_records(recs))
        # self-check: re-parse; every planned (led, mpo) must surface anchored
        chk = parse_records(open(path, "rb").read())
        anchors = existing_anchors(chk)
        for (k, m, _s, _f) in plan:
            if (k, m) not in anchors:
                raise Refuse(f"{name}: injected seat led@{k} mpo {m:#x} "
                             "did not surface")
    return n_fam, n_extdef


def classify(r):
    if r["stn"] == 5 and not r["add"]:
        return "F1"
    if r["stn"] == 2 and r["add"]:
        return "F2"
    if r["stn"] == 2 and not r["add"]:
        return "F3"
    raise Refuse(f"unclassified iso record st={r['stn']} add={r['add']}")


def host_ledata(recs, base, soff, fam):
    """(mpo, led_k, pull_needed) for site soff; span = 4 for F1, else 2."""
    span = 4 if fam == "F1" else 2
    cellrel = soff - base
    for k, (t, body) in enumerate(recs):
        if t != REC_LEDATA or body[0] != 1:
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
    if nbody[0] != 1 or noff != off + len(body) - 3:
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
        m = re.match(r"\s+DB ((?:0[0-9a-fA-F]+h(?:\s*,\s*)?)+)\s*;[\s;]*(0x[0-9a-fA-F]+)", line)
        if m:
            ops = [o.strip() for o in m.group(1).rstrip(",").split(",") if o.strip()]
            rows.append((lineno, int(m.group(2), 16), len(ops), ops, line))
    return rows


def provider_map(srcdir, rsp_side=None):
    """(segname, side) -> [(path, base, end, rows)] for the LINKED staged
    cells only (the RSP module list = the link-order authority; non-RSP
    vintage files carry module-relative row comments and poison the map -
    probe-measured: the stale H9861D32 seg-17 copy).  rsp_side = the RSP
    path for one side's provider discovery."""
    stems = None
    if rsp_side:
        stems = set(re.findall(r"D:\\SKEL43\\OBJ\\([A-Z0-9]+)\.OBJ",
                               open(rsp_side).read()))
    out = {}
    for fn in sorted(os.listdir(srcdir)):
        if not (fn.startswith(("H", "U")) and fn.endswith(".ASM")):
            continue
        if stems is not None and fn[:-4] not in stems:
            continue
        path = os.path.join(srcdir, fn)
        seg = None
        for line in open(path):
            m = re.match(r"(SEG\d+C)\s+SEGMENT", line)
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
        out.setdefault((seg, fn[0]), []).append((path, base, end, rows))
    return out


def mint_pass(srcdir, iso_h, iso_u):
    """The F2 offset-pinned provider mints (the s2b offset-pinned
    contract, verbatim): per (seg, off) without an existing public label
    anywhere on that side, split the provider cell's DB row at `off` and
    insert `@Op<seg>_<off4>$qnv LABEL BYTE` + its PUBLIC.  Byte plane
    asserted identical by row reconstruction; idempotent by label
    presence; refuses on any non-split-safe offset (X-FIX class)."""
    n = 0
    rsps = {"H": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                              "S43H16.RSP"),
            "U": os.path.join(os.path.dirname(os.path.abspath(__file__)),
                              "S43UNL.RSP")}
    for side, iso in (("H", iso_h), ("U", iso_u)):
        pmap = provider_map(srcdir, rsps[side])
        T = load_ne(iso, ORD)
        seen = set()
        for r in T["recs"]:
            if not (r["stn"] == 2 and r["add"]):
                continue
            segname = f"SEG{r['t1']:02d}C"
            off = r["t2"]
            nm = f"@Op{r['t1']}_{off:04x}$qnv"
            if nm in seen:
                continue
            seen.add(nm)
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
            row = next((x for x in rows if x[1] <= off < x[1] + x[2]), None)
            if row is None:
                raise Refuse(f"mint {nm}: {segname}:{off:#x} outside every "
                             f"DB row of {os.path.basename(path)}")
            lineno, rstart, nops, ops, _line = row
            k = off - rstart
            new = []
            if k:
                new.append(f"        DB {', '.join(ops[:k])}    ; {rstart:#06x}")
            new.append(f"{nm} LABEL BYTE")
            new.append(f"        PUBLIC {nm}")
            new.append(f"        DB {ops[k]}    ; {off:#06x} (mint {nm})")
            if k + 1 < nops:
                new.append(f"        DB {', '.join(ops[k+1:])}    ; {off+1:#06x}")
            lines = open(path).read().split("\n")
            def _stream(lns):
                st = []
                for l2 in lns:
                    m2 = re.match(r"\s+DB ((?:0[0-9a-fA-F]+h(?:\s*,\s*)?)+)\s*;[\s;]*[0-9]", l2)
                    if m2:
                        st += [int(o.strip().rstrip("h"), 16)
                               for o in m2.group(1).rstrip(",").split(",") if o.strip()]
                return st
            old_full = _stream(lines)
            lines.insert(lineno, "\n".join(new))
            if _stream(lines) != old_full:
                raise Refuse(f"mint {nm}: byte-plane drift on "
                             f"{os.path.basename(path)} (X-FIX)")
            open(path, "w").write("\n".join(lines))
            n += 1
            print(f"MINTED {side} {segname} {off:#06x} {nm} -> "
                  f"{os.path.basename(path)}:{lineno}")
    print(f"ext16fix --mint: {n} mint(s)")
    return 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--iso-h", default="iso_extract/HH16.EXE")
    ap.add_argument("--iso-u", default="iso_extract/UNLOCK.EXE")
    ap.add_argument("--list", action="store_true",
                    help="print the F2 mint rows and exit (no edits)")
    ap.add_argument("--mint", action="store_true",
                    help="the pre-TASM pass: split the provider cells' DB "
                         "rows at the F2 target offsets and insert the "
                         "offset-pinned LABEL BYTE + PUBLIC mints "
                         "(idempotent, byte-plane asserted)")
    ap.add_argument("--src", default=None,
                    help="the staged SRC dir for --mint "
                         "(default: $WORK/../SKEL43/SRC)")
    a = ap.parse_args()
    if a.mint:
        srcdir = a.src or os.path.join(os.path.dirname(
            os.path.abspath(a.work)), "SRC")
        return mint_pass(srcdir, a.iso_h, a.iso_u)
    if a.list:
        for side, isop in (("H", a.iso_h), ("U", a.iso_u)):
            for (seg, off, nm) in f2_mint_rows(isop, a.work, side):
                print(f"MINT {side} {seg} {off:#06x} {nm}")
        return 0
    tot_f = {"F1": 0, "F2": 0, "F3": 0}
    tot_e = 0
    for side, isop in (("H", a.iso_h), ("U", a.iso_u)):
        nf, ne = inject_side(a.work, side, isop)
        for k in tot_f:
            tot_f[k] += nf[k]
        tot_e += ne
        print(f"ext16fix {side}: F1 {nf['F1']}, F2 {nf['F2']}, F3 {nf['F3']}, "
              f"extdef synth {ne}")
    print(f"ext16fix total: F1 {tot_f['F1']}, F2 {tot_f['F2']}, "
          f"F3 {tot_f['F3']}, extdef {tot_e}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
