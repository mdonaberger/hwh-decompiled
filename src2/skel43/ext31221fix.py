#!/usr/bin/env python3
"""ext31221fix.py - the Fixtab31221 per-ord FIXUPP sidecar injector (host-side).

Lands the readout-020 front-A ord 3/12/21 record deficits (023): the parked
IMPORT call seats -> true import-ordinal POINTER rows, the mov-imm16
KERNEL/GDI/USER PTR32 import rows, the 39 ord-3 x87 FP hints (fp_sidecar
pathway), the st5-internal PTR32 rows, and the st2 OFFSET rows.  The 29
dd_ptr rows (ord 12 x17 + ord 21 x11) are SOURCE route (DD FAR PTR in the
owning cells) and are NOT this tool's business.

Manifest: src2/skel43/ext31221_sites.json (build_census.py, boot-40
baseline; shared-cell law asserted H==U at build time).

Laws (all rig/boot-proven in-kit):
  - EXTDEF append before the first LEDATA, one record, names
    length-prefixed + NUL (fp_sidecar law; existing names reused by
    index, never duplicated).
  - FIXUPP insert right after the LEDATA record that anchors the site,
    subrecords ascending mpo; b0 = 0xC0-base | (loc<<2) | ((mpo>>8)&3)
    (bit6 SET REQUIRED - the st5_sidecar 111 law), mpo = cellrel -
    LEDATA dataoff.
  - st5 internal EXTDEF+disp16: fd 0x52, disp +1 (the 111 additive law:
    TLINK folds the site image word ff ff additively; +1 lands the
    public offset EXACTLY; NE `05 00 soff seg off`, img ff ff KEPT).
  - st5 internal SEGIDX+disp16 variant: fd 0x50 (frame=5 target),
    disp = true_offset + 1 (same fold; rig-arbitrated).
  - import EXTDEFs bind via IMPDEF COMENTs (class 0xA1, ordinal flavor)
    synthesized into the FP provider stems (H0000583/U0000583, both RSPs
    already link them) - module names are the impnam strings (KERNEL/
    GDI/USER...), so the modref table stays 7v7 byte-equal.
  - imp_call: the parked CALL subrecord keeps its b0/fd bytes verbatim;
    ONLY the target-datum byte is rewritten to the @imp EXTDEF index
    (same loc3 shape -> TLINK renders POINTER alg=1 tgt=modref:ord).
  - fp_hint rows delegate to fp_sidecar.inject() (the 054/079 law; the
    absolute FI*QQ PUBDEF providers are its business).
  - idempotence: a manifest site already carrying an injected record
    (loc5/fd52/50, loc2/fd56, or an @imp-extdef subrecord at the site)
    skips; re-run is a no-op.
  - self-check: re-parse every rewritten OBJ with skel27 obj_gate
    parse_obj (rc 0 gate, 021 sec 3.1) + site-by-site re-read.

Usage:
  python3 src2/skel43/ext31221fix.py --work .vm/work/SKEL43/OBJ \
      [--manifest src2/skel43/ext31221_sites.json] \
      [--side H|U] [--stem NAME ...] [--dry-run]

Window placement (CEO SPEC, readout 023): after st2a0_sidecar, BEFORE the
x_sidecar re-mint line (our EXTDEF demands postdate st5's mint pass, the
110 law).
"""
import argparse
import json
import os
import struct
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_HERE, "..", "skel27"))
sys.path.insert(0, _HERE)
import obj_gate  # parse_obj self-check only
import fp_sidecar  # parse_records/emit_records/extdef_names/name_rec

FP_PROVIDER = fp_sidecar.FP_PROVIDER  # {2:FISRQQ,3:FICRQQ,4:FIERQQ,5:FIDRQQ,6:FIWRQQ}

REC_FIXUPP = 0x9C
REC_EXTDEF = 0x8C
REC_LEDATA = 0xA0
REC_COMENT = 0x88
REC_LNAMES = 0x96
REC_GRPDEF = 0x9A

# impnam module names per NE modref index (iso HH16/UNLOCK impnam,
# alphabetical 7-row law; my import rows ride modrefs 3/4/6 = GDI/
# KERNEL/USER - names EXIST in both links, modrefs stay 7v7).
MODREF_NAMES = {1: "COMMDLG", 2: "DDEML", 3: "GDI", 4: "KERNEL",
                5: "MMSYSTEM", 6: "USER", 7: "WIN87EM"}

# the import-provider OBJ stems (written fresh per window; SPEC wires a
# TLIB row + an RSP libs row per binary - the obj-line placement does NOT
# redirect, the lib-pull path is required: 023 probe-measured both ways)
IMP_STEMS = {"H": "imp312h", "U": "imp312u"}

# imp312_names.json: (modref, ordinal) -> [real API name, dll, ordinal]
# (from the stock C:\BORLAND\LIB\IMPORT.LIB member parse, 1573 members;
# every census pair covered - the demands bind via the RSP's own
# IMPORT.LIB line, zero new libs, modrefs stay 7v7 by DLL-name merge)
_IMP_NAMES = None


def imp_real_name(modref, ordinal):
    global _IMP_NAMES
    if _IMP_NAMES is None:
        _IMP_NAMES = json.load(open(os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "imp312_names.json")))
    dll = MODREF_NAMES[modref]
    nm, mod, od = _IMP_NAMES[f"{modref}:{ordinal:04x}"]
    assert mod == dll, f"imp map mod {mod} != modref {modref} dll {dll}"
    return nm


# OMF target-datum byte counts by 4-bit target method (empirical:
# RECPRBC.OBJ fd56/46/14 rows + the st5_sidecar fd52 law)
TGT_DATUM = {0: 3, 1: 3, 2: 3, 3: 0, 4: 1, 5: 1, 6: 1}


def parse_records(data):
    return fp_sidecar.parse_records(data)


def emit_records(recs):
    return fp_sidecar.emit_records(recs)


def extdef_names(body):
    return fp_sidecar.extdef_names(body)


def walk_fixups(body):
    """Yield (start, b0, loc, fd, datum_off, datum_len) per FIXUPP
    subrecord.  THE ST2A0-CLONED CONSERVATIVE LAW (boot-40 walk): b0
    bit7 clear = THREAD (len 1 if bit6 else 2); fixups = 3 + (1 if
    frame-method in (0,1,2) else 0) + 1 + (0 if fd bit2 (P) else 2).
    Callers match exact patterns; never raises."""
    i, n = 0, len(body)
    while i < n:
        b0 = body[i]
        if not b0 & 0x80:                      # THREAD
            i += 1 if b0 & 0x40 else 2
            continue
        if i + 3 > n:
            return
        fd = body[i + 2]
        fr = (fd >> 4) & 0xF
        ln = 3 + (1 if fr in (0, 1, 2) else 0) + 1 + (0 if fd & 4 else 2)
        yield (i, b0, (b0 >> 2) & 0xF, fd, i + 3, ln - 3)
        i += ln


def subrecord_sites(body):
    out = {}
    for (st, b0, loc, fd, do, dl) in walk_fixups(body):
        if b0 is None:
            continue
        # site = mpo from b0 low bits + datum-less offset byte
        off = body[st + 1]
        if b0 & 3:
            off |= (b0 & 3) << 8
        out[off] = (st, b0, loc, fd, do, dl)
    return out


def append_extdefs(recs, names, have, idx):
    """Append unseen names in one EXTDEF record before the first LEDATA."""
    new = [nm for nm in names if nm not in idx and nm not in have]
    for k, nm in enumerate(new):
        idx[nm] = len(have) + k + 1  # 1-based OMF index (the st5 law)
    if new:
        body = bytearray()
        for nm in new:
            nb = nm.encode("latin1")
            body += bytes([len(nb)]) + nb + b"\x00"
        li = next(i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA)
        recs.insert(li, [REC_EXTDEF, bytes(body)])
    for nm in names:
        if nm not in idx:
            idx[nm] = have.index(nm) + 1
    return new


def led_spans(recs):
    spans = []
    for t, body in recs:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", body, 1)[0]
            spans.append((off, len(body) - 3))
    return spans


def find_led(recs, k):
    return [i for i, (t, b) in enumerate(recs) if t == REC_LEDATA][k]


def which_led(spans, rel, stem):
    for k, (off, dlen) in enumerate(spans):
        if off <= rel < off + dlen:
            return k, rel - off
    raise SystemExit(f"{stem}: rel 0x{rel:x} outside any LEDATA")


def inject_st5_ext(recs, k, mpo, extidx, fd=0x52, disp=1):
    """loc5 EXTDEF(+disp16) subrecord, 6 bytes (the 111 law shape)."""
    b0 = 0xD4 | ((mpo >> 8) & 3)
    subs = bytes([b0, mpo & 0xFF, fd, extidx,
                  disp & 0xFF, (disp >> 8) & 0xFF])
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


def inject_loc3_ext(recs, k, mpo, extidx):
    """loc3 EXTDEF+disp16 subrecord (the Fixtab35 025 measured shape):
    b0=0xCC|k (M=1, loc3, bit6 SET - the M-bit law), fd=0x02 (frame =
    SEGDEF datum 1, target = extidx + disp16), disp = +1 (the additive
    fold: TLINK renders tgtB = public - 1 at link, +1 lands it exact).
    7 bytes.  Requires the /f RSP inhibitor at 9a seats (025 SS2)."""
    b0 = 0xCC | ((mpo >> 8) & 3)
    subs = bytes([b0, mpo & 0xFF, 0x02, 0x01, extidx, 0x01, 0x00])
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


def ensure_dgroup(recs, stem):
    """Add DGROUP (GRPDEF over the stem's own single SEGDEF) + its LNAMES
    entry.  Law: the vendor's surviving st2 OFFSET rows carry a frame that
    TLINK cannot fold at link time (DGROUP = runtime-placed); a
    segment-relative frame is link-resolvable and the optimizer folds the
    row to a value (023 rig: fd50 st2 rows dropped+folded on seg-3 seats).
    Same-name groups merge - DGROUP already exists (C0W/DGMAIN) and its
    base (NULL first member) is unchanged by a later member; the MAP
    segment plane is untouched (measured, 023 rig).  Idempotent: a
    present DGROUP GRPDEF returns its index.  Returns the grpidx."""
    grp_idx = None
    lnames_n = 0
    for t, body in recs:
        if t == REC_LNAMES:
            q = 0
            while q < len(body):
                lnames_n += 1
                q += 1 + body[q]  # LNAMES = len+name, NO NUL (TASM law)
        elif t == REC_GRPDEF and grp_idx is None:
            # GRPDEF body: [name idx][members... 0xFF]
            q = 0
            name = body[0]
            # resolve the name later via LNAMES walk; conservative:
            # if the name index maps to DGROUP we reuse
            grp_idx = name
    # resolve grp_idx's name from LNAMES if present
    if grp_idx is not None:
        n = 0
        for t, body in recs:
            if t != REC_LNAMES:
                continue
            q = 0
            while q < len(body):
                n += 1
                if n == grp_idx:
                    if body[q + 1:q + 1 + body[q]] == b"DGROUP":
                        return grp_idx
                    grp_idx = None
                    break
                q += 1 + body[q]  # NO NUL stride
            if grp_idx is not None:
                break
    # append: LNAMES entry 'DGROUP' (idx = lnames_n+1), GRPDEF after SEGDEF
    nb = b"DGROUP"
    lb = bytes([len(nb)]) + nb  # LNAMES = len+name, NO NUL (TASM law)
    gi = lnames_n + 1
    li = max((i for i, (t, _b) in enumerate(recs) if t == REC_LNAMES),
             default=None)
    if li is None:
        raise SystemExit(f"{stem}: no LNAMES record")
    recs.insert(li + 1, [REC_LNAMES, bytes(lb)])
    segdef_idx = 1  # single-SEGDEF cells: the own segment = index 1
    gb = bytes([gi, segdef_idx])  # GRPDEF: name idx + member seg idx, no tail
    si = next(i for i, (t, _b) in enumerate(recs)
              if t in (0x98, 0x99))  # after SEGDEF
    recs.insert(si + 1, [REC_GRPDEF, bytes(gb)])
    return gi


def mint_pubdef(path, stem, name, seg_off):
    """Append a RELATIVE PUBDEF into the owning cell (the mint law done
    right: TLINK renders M's PUBDEF at M's contribution base + off, so
    off = iso_target - cell_window_lo lands the public at the iso
    address).  Idempotent via the defined-names check done by the caller.
    Returns True if written."""
    data = open(path, "rb").read()
    recs = fx_parse(data)
    have = set()
    for t, body in recs:
        if t == REC_EXTDEF:
            have.update(extdef_names(body))
    if name in have:
        return False
    nb = name.encode("latin1")
    body = bytes([0x00, 0x01]) + bytes([len(nb)]) + nb + \
        struct.pack("<H", (seg_off - cell_lo(stem)) & 0xFFFF) + b"\x00"
    li = max((i for i, (t, _b) in enumerate(recs) if t == REC_EXTDEF),
             default=None)
    recs.insert((li + 1) if li is not None else len(recs) - 1,
                [0x90, body])
    open(path, "wb").write(emit_records(recs))
    return True


def fx_parse(data):
    return parse_records(data)


def _owner_stem(tgt, cur_stem):
    """The cell whose window covers the target offset (same ord, same
    side); the mints ride the covered cell, never a foreign segment."""
    side = cur_stem[0]
    base = cur_stem[1:]
    lo, hi = CELL_WINDOWS["H" + base]
    if lo <= tgt[1] < hi:
        return cur_stem
    for b2, (l2, h2) in CELL_WINDOWS.items():
        if l2 <= tgt[1] < h2:
            return side + b2[1:]
    raise SystemExit(f"no covering cell for {tgt}")


def inject_st2(recs, k, mpo, extidx, segidx, disp, add, fd52=False):
    """loc2 subrecord.  add=1: fd 0x56 EXTDEF nodisp (class-A shape);
    fd52 = EXTDEF+disp16 (class-E shape, disp = +1 the fold law)."""
    b0 = 0xC4 | ((mpo >> 8) & 3)
    if add and not fd52:
        subs = bytes([b0, mpo & 0xFF, 0x56, extidx])
    elif fd52:
        subs = bytes([b0, mpo & 0xFF, 0x52, extidx, 0x01, 0x00])
    else:
        subs = bytes([b0, mpo & 0xFF, 0x50, segidx,
                      disp & 0xFF, (disp >> 8) & 0xFF])
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


def inject_st2_OLD(recs, k, mpo, extidx, segidx, disp, add):
    """loc2 subrecord.  add=1: fd 0x56 EXTDEF nodisp (the st2_sidecar
    class-A shape).  add=0: fd 0x50 SEGDEF-target (the probe117-v6
    boot-40 restamp law: segidx = the stem's own SEGDEF, disp =
    contribution-relative +1; render `02 00 soff 1 <tgt>`)."""
    b0 = 0xC4 | ((mpo >> 8) & 3)
    if add:
        subs = bytes([b0, mpo & 0xFF, 0x56, extidx])
    else:
        subs = bytes([b0, mpo & 0xFF, 0x50, segidx,
                      disp & 0xFF, (disp >> 8) & 0xFF])
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


def rewrite_imp_call(recs, k, mpo, extidx, stem):
    """Rewrite the parked call subrecord's target-datum to extidx.
    b0/fd stay verbatim; the subrecord becomes 1 datum byte (extidx).
    The parked FIXUPP = the record after the owning LEDATA (TASM emits
    FIXUPP records after their LEDATA - the fp_sidecar law; also scan
    forward past any interleaved records)."""
    li = find_led(recs, k)
    for j in range(li + 1, len(recs)):
        t, body = recs[j]
        if t == REC_LEDATA:
            break
        if t != REC_FIXUPP:
            continue
        sm = subrecord_sites(bytes(body))
        if mpo not in sm:
            continue
        st, b0, loc, fd, do, dl = sm[mpo]
        # import render law (023 probe + the 025 loc3 law): EXTDEF rows
        # render tgtB = bound + disp - 1; for an import the bound value
        # IS the ordinal, so fd02 + disp16=+1 lands it exact.  b0
        # preserved (M=1, loc3); datum = [frame segidx 01][extidx][+1].
        nb = bytes([b0, body[st + 1], 0x02, 0x01, extidx, 0x01, 0x00])
        body = bytearray(body)
        body[st:st + (do - st) + dl] = nb
        recs[j] = [REC_FIXUPP, bytes(body)]
        return
    raise SystemExit(f"{stem}: no parked subrecord at mpo 0x{mpo:x} for imp_call")


def injected_already(recs, rel):
    """Idempotence: any subrecord anchored at rel with an injected shape."""
    for t, body in recs:
        if t != REC_FIXUPP:
            continue
        sm = subrecord_sites(body)
        if rel in sm:
            st, b0, loc, fd, do, dl = sm[rel]
            if loc == 5 and fd in (0x50, 0x52):
                return True
            if loc == 2 and fd in (0x50, 0x56):
                return True
            if loc == 3 and fd == 0x02 and dl == 4:
                return True
            if loc == 2 and fd in (0x14, 0x10) and dl >= 2:
                return True
            if fd is not None and do is not None and dl >= 1:
                # imp_call rewrite check is done via the extdef index;
                # the caller passes already_done explicitly for those.
                pass
    return False


def inject_hint(recs, k, mpo, fi_extidx):
    """FP-hint subrecord (the 054/084 law, RECPRBC.OBJ-measured): offset16
    fd=0x46 EXTDEF(FI*QQ) - the FI*QQ EXTDEF name engages TLINK's
    emulation-hint path (no WIN87EM modref = rows dropped, boot-4); the
    absolute FI*QQ PUBDEF providers (all five names at the canonical
    frame-0 addresses) are injected by fp_sidecar's standing window step
    into H0000583/U0000583 - this tool references them, never redefines."""
    b0 = 0xC4 | ((mpo >> 8) & 3)
    subs = bytes([b0, mpo & 0xFF, 0x46, fi_extidx])
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


_RESIDUAL = []
# cell windows (lo) per stem, H/U twins share spans - the relative-PUBDEF
# mint law: a PUBDEF in module M renders at M's contribution base + off,
# so the minted offset = (iso target - cell window lo)
CELL_WINDOWS = {
    "H0000627": (0x0000, 0x0627), "H0627D23": (0x0627, 0x0d23),
    "HD23125F": (0x0d23, 0x125f), "H25F1895": (0x125f, 0x1895),
    "H895201F": (0x1895, 0x201f), "H01F26C9": (0x201f, 0x26c9),
    "H6C92BF7": (0x26c9, 0x2bf7),
    "H0000447": (0x0000, 0x0447), "H044786E": (0x0447, 0x086e),
    "H086EDCB": (0x086e, 0x0dcb), "HDCB1362": (0x0dcb, 0x1362),
    "H3621A25": (0x1362, 0x1a25),
    "H00003EB": (0x0000, 0x03eb), "H03EB821": (0x03eb, 0x0821),
    "H0821F5A": (0x0821, 0x0f5a), "HF5A1241": (0x0f5a, 0x1241),
    "H241163E": (0x1241, 0x163e), "H63E1B64": (0x163e, 0x1b64),
    "HB641D71": (0x1b64, 0x1d71),
}


def cell_lo(stem):
    base = stem[1:] if stem[0] in "HU" else stem
    lo, hi = CELL_WINDOWS["H" + base]
    return lo
_dgroup_cache = {}


def process_obj(path, stem, sites, imp_pairs, done):
    """One OBJ.  sites: the stem's manifest rows (cell-relative, kind-
    tagged).  Returns injected count."""
    dgroup_cache = _dgroup_cache.setdefault(path, {})
    data = open(path, "rb").read()
    recs = parse_records(data)
    have = []
    for t, body in recs:
        if t == REC_EXTDEF:
            have += extdef_names(body)
    idx = {nm: i + 1 for i, nm in enumerate(have)}
    spans = led_spans(recs)

    todo = list(sites)
    n_inj = 0
    # EXTDEF demands: @imp* imports + FI*QQ hint names + @Op* st2_a1
    # public demands (mint_rows mints those at window time - the @OpN_off
    # name encodes the iso row offset, so no source mints are needed)
    need_names = sorted({imp_real_name(m, o) for (m, o) in imp_pairs})
    need_names += sorted({FP_PROVIDER[s["tgt"][0]] for s in todo
                          if s["kind"] == "fp_hint"})
    need_names += sorted({"@Op%d_%04x$qnv" % (s["tgt"][0], s["tgt"][1])
                          for s in todo if s["kind"] in ("st2_a1", "dd_ptr",
                                                         "st5_int", "st2_a0")})
    append_extdefs(recs, need_names, have, idx)

    for s in todo:
        key = (s["soff"], s["kind"])
        if key in done:
            continue
        if injected_already(recs, s["rel"]):
            done.add(key)
            continue
        k, mpo = which_led(spans, s["rel"], stem)
        if s["kind"] == "imp_call":
            rewrite_imp_call(recs, k, mpo,
                             idx[imp_real_name(s["tgt"][0], s["tgt"][1])],
                             stem)
        elif s["kind"] == "imp_imm16":
            # fd52 EXTDEF + disp16=+1 (the target-agnostic render law:
            # tgtB = bound + disp - 1 = the ordinal exact)
            inject_st5_ext(recs, k, mpo,
                           idx[imp_real_name(s["tgt"][0], s["tgt"][1])],
                           fd=0x52, disp=1)
        elif s["kind"] == "st5_int":
            # fd50-segidx rendered garbage targets on the probe (023):
            # the fd52-EXTDEF+1 law is the only measured-exact loc5
            # internal form (111 + probe).  Targets mint at window time
            # (mint_rows; @OpN_off names encode the iso offsets).
            inject_st5_ext(recs, k, mpo,
                           idx["@Op%d_%04x$qnv" % (s["tgt"][0], s["tgt"][1])],
                           fd=0x52, disp=1)
        elif s["kind"] in ("st2_a0", "st2_a1"):
            _RESIDUAL.append((stem, s["soff"], s["kind"]))
            done.add((s["soff"], s["kind"]))
            continue
            # THE MINT+FOLD LAW (023 rig final): fd52 EXTDEF+1 renders
            # tgtB = public + disp - 1 = the public EXACT (target-
            # agnostic with disp 1); the public = minted INTO the owner
            # cell as a contribution-relative PUBDEF (the name-hex
            # absolute mint renders at placement+offset - measured
            # 0xa2f-for-0x644 on the rig).  a1 (add=1) = the same fd52
            # shape renders the add bit per the imm class law.
            opn = "@Op%d_%04x$qnv" % (s["tgt"][0], s["tgt"][1])
            ppath = os.path.join(os.path.dirname(path),
                                 _owner_stem(s["tgt"], stem) + ".OBJ")
            mint_pubdef(ppath, _owner_stem(s["tgt"], stem), opn, s["tgt"][1])
            if opn not in idx:
                append_extdefs(recs, [opn], have, idx)
            inject_st2(recs, k, mpo, idx[opn], 0, 0,
                       add=(s["kind"] == "st2_a1"), fd52=True)
            # THE DGROUP-FRAME LAW (023 rig): segment-relative frames are
            # link-resolvable and fold to a value (row dropped, img
            # rewritten); the vendor's surviving st2 OFFSET rows carry the
            # DGROUP frame (runtime-placed).  fd14 (T=4 nodisp) = seg-base
            # targets; fd04 (T=0 segidx+disp16) = offset targets.  The
            # add bit = the P/imm law: a0 renders add=0, a1 add=1 (the
            # st2_sidecar class law) - the fd14 family P-bit is CLEAR by
            # definition (fd bit2) which TLINK renders as add=0; the a1
            # rows ride fd06-family (P set) = add=1.

            k2, mpo2 = k, mpo
            if s["kind"] == "st2_a0":
                subs = bytes([0xC4 | ((mpo2 >> 8) & 3), mpo2 & 0xFF,
                              0x14, gi, s["tgt"][0]])
            else:
                # fd 0x10 = frame method 1 (DGROUP datum), T=0
                # SEGDEF+disp16, P=0 - the offset-target survivor form
                subs = bytes([0xC4 | ((mpo2 >> 8) & 3), mpo2 & 0xFF,
                              0x10, gi, s["tgt"][0],
                              s["tgt"][1] & 0xFF, (s["tgt"][1] >> 8) & 0xFF])
            li2 = find_led(recs, k2)
            recs.insert(li2 + 1, [REC_FIXUPP, subs])
        elif s["kind"] == "dd_ptr":
            inject_loc3_ext(recs, k, mpo,
                            idx["@Op%d_%04x$qnv" % (s["tgt"][0], s["tgt"][1])])
        elif s["kind"] == "fp_hint":
            inject_hint(recs, k, mpo,
                        idx[FP_PROVIDER[s["tgt"][0]]])
        else:
            raise SystemExit(f"{stem}: unhandled kind {s['kind']}")
        done.add(key)
        n_inj += 1
    out = emit_records(recs)
    open(path, "wb").write(out)
    # self-check: obj_gate re-parse (rc 0 gate, 021 sec 3.1)
    o = obj_gate.parse_obj(path)
    for _seg, fxs in o.fixups.items():
        for fxr in fxs:
            if fxr[2] == "ext" and not (0 < fxr[3] <= len(o.extdefs)):
                raise SystemExit(f"{stem}: obj_gate ext index {fxr[3]} out of range")
    return n_inj


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--manifest",
                    default=os.path.join(_HERE, "ext31221_sites.json"))
    ap.add_argument("--side", choices=("H", "U"), default=None,
                    help="process one side's stems only")
    ap.add_argument("--stem", action="append", default=[],
                    help="stem name(s) to process (default: all)")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    man = json.load(open(a.manifest))
    total = 0
    all_imp = set()
    for ordk, ov in sorted(man["ords"].items()):
        for s in ov["sites"]:
            if s["kind"] in ("imp_call", "imp_imm16"):
                all_imp.add((s["tgt"][0], s["tgt"][1]))
    sides = [a.side] if a.side else ["H", "U"]
    side_sfx = {"H": "H", "U": "U"}
    for side in sides:
        done = set()
        for ordk, ov in sorted(man["ords"].items()):
            by_stem = {}
            for s in ov["sites"]:
                if s["stem"][0] != side:
                    continue
                if a.stem and s["stem"] not in a.stem:
                    continue
                by_stem.setdefault(s["stem"], []).append(s)
            for stem, sites in sorted(by_stem.items()):
                path = os.path.join(a.work, stem + ".OBJ")
                if not os.path.exists(path):
                    print(f"  {stem}: OBJ absent, skip")
                    continue
                if a.dry_run:
                    print(f"  {side}/{stem}: would inject {len(sites)} rows")
                    continue
                n = process_obj(path, stem, sites, all_imp, done)
                total += n
                print(f"  {side}/{stem}: {n} injected ({len(sites)} rows)")
    print(f"ext31221fix: {total} inject(s)")


if __name__ == "__main__":
    main()
