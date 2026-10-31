#!/usr/bin/env python3
"""ext31221fix.py - the Fixtab31221 per-ord FIXUPP sidecar injector (host-side).

Lands the readout-020 front-A ord 3/12/21 record deficits (023): the parked
IMPORT call seats -> true import-ordinal POINTER rows, the mov-imm16
KERNEL/GDI/USER PTR32 import rows, the 39 ord-3 x87 FP hints (fp_sidecar
pathway), the st5-internal PTR32 rows, and the st2 OFFSET rows.  The 29
dd_ptr rows (ord 12 x17 + ord 21 x11) are SOURCE route (DD FAR PTR in the
owning cells) and are NOT this tool's business.

Manifest: decomp/skel43/ext31221_sites.json (build_census.py, boot-40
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
  python3 decomp/skel43/ext31221fix.py --work .vm/work/SKEL43/OBJ \
      [--manifest decomp/skel43/ext31221_sites.json] \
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

# the 34 park-wave (modref, ordinal) pairs absent from imp312_names.json
# (that json = the boot-40 ord-3/12/21 census subset).  Names resolved
# from the stock C:\BORLAND\LIB\IMPORT.LIB member parse (1,573 IMPDEF
# ordinal coments, pattern-walked 2026-10-29; dll+ordinal asserted per
# pair) - the 023 final route holds: the demands bind via the RSP's own
# IMPORT.LIB line, zero new libs, modrefs stay 7v7 by DLL-name merge.
_IMP_NAMES_EXTRA = {
    "1:0001": [
        "GETOPENFILENAME",
        "COMMDLG",
        1
    ],
    "3:0099": [
        "CREATEIC",
        "GDI",
        153
    ],
    "4:0014": [
        "GLOBALSIZE",
        "KERNEL",
        20
    ],
    "4:0080": [
        "GETPRIVATEPROFILESTRING",
        "KERNEL",
        128
    ],
    "4:0081": [
        "WRITEPRIVATEPROFILESTRING",
        "KERNEL",
        129
    ],
    "4:0089": [
        "FATALAPPEXIT",
        "KERNEL",
        137
    ],
    "4:00a6": [
        "WINEXEC",
        "KERNEL",
        166
    ],
    "6:000a": [
        "SETTIMER",
        "USER",
        10
    ],
    "6:000c": [
        "KILLTIMER",
        "USER",
        12
    ],
    "6:000d": [
        "GETTICKCOUNT",
        "USER",
        13
    ],
    "6:0024": [
        "GETWINDOWTEXT",
        "USER",
        36
    ],
    "6:0029": [
        "CREATEWINDOW",
        "USER",
        41
    ],
    "6:002f": [
        "ISWINDOW",
        "USER",
        47
    ],
    "6:0032": [
        "FINDWINDOW",
        "USER",
        50
    ],
    "6:0039": [
        "REGISTERCLASS",
        "USER",
        57
    ],
    "6:003c": [
        "GETACTIVEWINDOW",
        "USER",
        60
    ],
    "6:0057": [
        "DIALOGBOX",
        "USER",
        87
    ],
    "6:0058": [
        "ENDDIALOG",
        "USER",
        88
    ],
    "6:005d": [
        "GETDLGITEMTEXT",
        "USER",
        93
    ],
    "6:006b": [
        "DEFWINDOWPROC",
        "USER",
        107
    ],
    "6:006e": [
        "POSTMESSAGE",
        "USER",
        110
    ],
    "6:006f": [
        "SENDMESSAGE",
        "USER",
        111
    ],
    "6:0070": [
        "WAITMESSAGE",
        "USER",
        112
    ],
    "6:0089": [
        "OPENCLIPBOARD",
        "USER",
        137
    ],
    "6:008a": [
        "CLOSECLIPBOARD",
        "USER",
        138
    ],
    "6:008b": [
        "EMPTYCLIPBOARD",
        "USER",
        139
    ],
    "6:008c": [
        "GETCLIPBOARDOWNER",
        "USER",
        140
    ],
    "6:008d": [
        "SETCLIPBOARDDATA",
        "USER",
        141
    ],
    "6:008e": [
        "GETCLIPBOARDDATA",
        "USER",
        142
    ],
    "6:00c1": [
        "ISCLIPBOARDFORMATAVAILABLE",
        "USER",
        193
    ],
    "6:010c": [
        "GLOBALADDATOM",
        "USER",
        268
    ],
    "6:010d": [
        "GLOBALDELETEATOM",
        "USER",
        269
    ],
    "6:010f": [
        "GLOBALGETATOMNAME",
        "USER",
        271
    ],
    "6:0193": [
        "UNREGISTERCLASS",
        "USER",
        403
    ]
}

def imp_real_name(modref, ordinal):
    global _IMP_NAMES
    if _IMP_NAMES is None:
        _IMP_NAMES = json.load(open(os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "imp312_names.json")))
    dll = MODREF_NAMES[modref]
    row = _IMP_NAMES.get(f"{modref}:{ordinal:04x}") \
        or _IMP_NAMES_EXTRA.get(f"{modref}:{ordinal:04x}")
    if row is None:
        raise SystemExit(f"X-FIX imp_real_name: no IMPDEF binding for "
                         f"{dll} ordinal {ordinal:#06x} "
                         f"(IMPORT.LIB + census json both lack it)")
    nm, mod, od = row
    assert mod == dll, f"imp map mod {mod} != modref {modref} dll {dll}"
    assert od == ordinal, f"imp map ord {od} != {ordinal}"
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
    subrecord.  THE ST2A0-CLONED CONSERVATIVE LAW (boot-40 walk),
    2-BYTE-INDEX-AWARE (fix wave 2.5): b0 bit7 clear = THREAD (len 1 if
    bit6 else 2); fixups = 3 + frame datum + target datum + (0 if fd bit2
    (P) else 2); index datums ride the 2-byte [0x80|hi, lo] form iff
    >= 0x80 (the OMF law; a bare 1-byte 0x80 shifts the parse - the
    boot-44c/45d anatomy).  Callers match exact patterns; never raises."""
    i, n = 0, len(body)
    while i < n:
        b0 = body[i]
        if not b0 & 0x80:                      # THREAD
            i += 1 if b0 & 0x40 else 2
            continue
        if i + 3 > n:
            return
        fd = body[i + 2]
        F, fr = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        q = i + 3
        if fr in (0, 1, 2):
            _d, q = fp_sidecar.rd_idx(body, q)
        elif F == 0 and fr == 3:
            q += 2
        if T == 0:
            _d, q = fp_sidecar.rd_idx(body, q)
        elif (targ & 3) == 3:
            q += 2
        else:
            q += 1          # T=1, methods 4/5/6: thread-indexed 1-B datum
        if not (fd & 4):
            q += 2
        yield (i, b0, (b0 >> 2) & 0xF, fd, i + 3, q - (i + 3))
        i = q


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
    subs = bytes([b0, mpo & 0xFF, fd]) + fp_sidecar.omf_idx(extidx) + \
        bytes([disp & 0xFF, (disp >> 8) & 0xFF])
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


def inject_loc3_ext(recs, k, mpo, extidx):
    """loc3 EXTDEF+disp16 subrecord (the Fixtab35 025 measured shape):
    b0=0xCC|k (M=1, loc3, bit6 SET - the M-bit law), fd=0x02 (frame =
    SEGDEF datum 1, target = extidx + disp16), disp = +1 (the additive
    fold: TLINK renders tgtB = public - 1 at link, +1 lands it exact).
    7 bytes.  Requires the /f RSP inhibitor at 9a seats (025 SS2)."""
    b0 = 0xCC | ((mpo >> 8) & 3)
    subs = bytes([b0, mpo & 0xFF, 0x02, 0x01]) + fp_sidecar.omf_idx(extidx) + \
        bytes([0x01, 0x00])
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
    present DGROUP GRPDEF returns its index.

    Returns the GRPDEF ORDINAL (the frame datum a frame-method-1 fixup
    references) - NOT the LNAMES name index.  023 sec R falsifier fixed
    here: the two indices are distinct spaces (the frame datum names a
    GRPDEF ordinal; the GRPDEF body names the LNAMES entry), and this
    cell's appended entry is group #1 = ordinal 1 + LNAMES index
    len(names)+1.  Hard-gates the 023 "seen as P" probe failure: after
    the insert the LNAMES walk MUST resolve the GRPDEF name idx to
    b'DGROUP' (X-FIX otherwise)."""
    names = []
    for t, body in recs:
        if t == REC_LNAMES:
            q = 0
            while q < len(body):
                names.append(body[q + 1:q + 1 + body[q]])
                q += 1 + body[q]  # LNAMES = len+name, NO NUL (TASM law)
    n_grp = 0
    for t, body in recs:
        if t != REC_GRPDEF:
            continue
        n_grp += 1
        if body and body[0] <= len(names) and \
                names[body[0] - 1] == b"DGROUP":
            return n_grp          # existing DGROUP: its GRPDEF ordinal
    # append: LNAMES entry 'DGROUP' (idx = len(names)+1), GRPDEF after SEGDEF
    nb = b"DGROUP"
    lb = bytes([len(nb)]) + nb  # LNAMES = len+name, NO NUL (TASM law)
    name_idx = len(names) + 1
    li = max((i for i, (t, _b) in enumerate(recs) if t == REC_LNAMES),
             default=None)
    if li is None:
        raise SystemExit(f"{stem}: no LNAMES record")
    recs.insert(li + 1, [REC_LNAMES, bytes(lb)])
    segdef_idx = 1  # single-SEGDEF cells: the own segment = index 1
    # GRPDEF body = [name idx][FF segidx] - each member descriptor
    # carries the 0xFF selector prefix (C0WH.OBJ measured: 20 ff 0f ff 0e
    # ...).  The 023 sec R "no tail" law was the rig's last falsifier:
    # a bare [gi, segidx] body renders "Illegal group definition: P"
    # (TLINK reads the descriptor byte and rejects it).
    gb = bytes([name_idx, 0xFF, segdef_idx])
    si = next(i for i, (t, _b) in enumerate(recs)
              if t in (0x98, 0x99))  # after SEGDEF
    recs.insert(si + 1, [REC_GRPDEF, bytes(gb)])
    # 023 falsifier gate: re-walk and resolve the new GRPDEF's name idx
    chk = []
    for t, body in recs:
        if t == REC_LNAMES:
            q = 0
            while q < len(body):
                chk.append(body[q + 1:q + 1 + body[q]])
                q += 1 + body[q]
    if chk[name_idx - 1] != nb:
        raise SystemExit(f"{stem}: DGROUP LNAMES idx {name_idx} resolves "
                         f"to {chk[name_idx - 1]!r} (the 023 'P' falsifier)")
    return n_grp + 1          # the new GRPDEF's ordinal = frame datum


def mint_pubdef(path, stem, name, seg_off):
    """Append a RELATIVE PUBDEF into the owning cell (the mint law done
    right: TLINK renders M's PUBDEF at M's contribution base + off, so
    off = iso_target - cell_window_lo lands the public at the iso
    address).  152 fix: idempotence must check PUBDEF names - the old
    EXTDEF-name check conflated a demand EXTRN (this tool appends
    @Op* EXTDEFs for the fixup rows) with a defined public, and skipped
    the mint when the owner cell was also the demand cell (the trio P32
    seats) - leaving the EXTDEF undefined at link.  Returns True if
    written."""
    data = open(path, "rb").read()
    recs = fx_parse(data)
    # PUBDEF names via the obj_gate parse (handles the type-index byte
    # laws: TASM 1/2-byte index, the mint's 0x00 tail)
    have = {nm for _sn, _off, nm in obj_gate.parse_obj(path).pubs}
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


def inject_st2_OLD(recs, k, mpo, extidx, segidx, disp, add):
    """loc2 subrecord.  add=1: fd 0x56 EXTDEF nodisp (the st2_sidecar
    class-A shape).  add=0: fd 0x50 SEGDEF-target (the probe117-v6
    boot-40 restamp law: segidx = the stem's own SEGDEF, disp =
    contribution-relative +1; render `02 00 soff 1 <tgt>`)."""
    b0 = 0xC4 | ((mpo >> 8) & 3)
    if add:
        subs = bytes([b0, mpo & 0xFF, 0x56]) + fp_sidecar.omf_idx(extidx)
    else:
        subs = (bytes([b0, mpo & 0xFF, 0x50]) + fp_sidecar.omf_idx(segidx)
                + bytes([disp & 0xFF, (disp >> 8) & 0xFF]))
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


def rewrite_imp_call(recs, k, mpo, extidx, stem, expect=None):
    """Rewrite the parked call subrecord's target-datum to extidx.
    b0/fd stay verbatim; the subrecord becomes 1 datum byte (extidx).
    The parked FIXUPP = the record after the owning LEDATA (TASM emits
    FIXUPP records after their LEDATA - the fp_sidecar law; also scan
    forward past any interleaved records).
    expect: optional set of (loc, fd, datum_len) shapes the parked
    subrecord may carry - anything else X-FIXes (all-or-nothing per-seat
    law: a foreign fixup at a park seat must not be silently rewritten)."""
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
        if expect is not None and (loc, fd, dl) not in expect:
            raise SystemExit(
                f"{stem}: X-FIX parked-shape at mpo 0x{mpo:x}: "
                f"loc={loc} fd=0x{fd:02x} dl={dl} not in "
                f"{sorted(expect)}")
        # import render law (023 probe + the 025 loc3 law): EXTDEF rows
        # render tgtB = bound + disp - 1; for an import the bound value
        # IS the ordinal, so fd02 + disp16=+1 lands it exact.  b0
        # preserved (M=1, loc3); datum = [frame segidx 01][extidx][+1].
        nb = (bytes([b0, body[st + 1], 0x02, 0x01])
              + fp_sidecar.omf_idx(extidx) + bytes([0x01, 0x00]))
        body = bytearray(body)
        body[st:st + (do - st) + dl] = nb
        recs[j] = [REC_FIXUPP, bytes(body)]
        return (loc, fd, dl)
    raise SystemExit(f"{stem}: no parked subrecord at mpo 0x{mpo:x} for imp_call")


def injected_already(recs, k, mpo):
    """Idempotence: any subrecord anchored at the LEDATA-relative mpo of
    LEDATA #k with an injected shape.  148 fix: callers previously passed
    the CELL-relative rel and compared it against LEDATA-relative mpos -
    correct only for single-LEDATA cells; on multi-LEDATA cells (TASM
    splits large segments) the check never matched and re-runs inserted
    duplicate fixups.  The forward scan mirrors rewrite_imp_call's."""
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
        if loc == 5 and fd in (0x50, 0x52):
            return True
        if loc == 2 and fd in (0x50, 0x56):
            return True
        if loc == 3 and fd == 0x02 and dl >= 4:
            return True   # 2.5: dl 4 (1-B extidx) or 5 (2-byte form)
        if loc == 3 and fd == 0x52 and dl >= 3:
            return True   # 152 cross-seg dd law (frame=target's frame)
        if loc == 2 and fd in (0x14, 0x10) and dl >= 2:
            return True
        if loc == 2 and fd == 0x16 and dl >= 2:
            return True   # 148 fd16grp a1 route
        if loc == 1 and fd == 0x46 and dl >= 1:
            return True   # fp_hint injected shape (0xC4-base loc1; 148:
                          # the pre-existing multi-LEDATA gap duplicated
                          # hint rows on re-runs)
    return False


def inject_hint(recs, k, mpo, fi_extidx):
    """FP-hint subrecord (the 054/084 law, RECPRBC.OBJ-measured): offset16
    fd=0x46 EXTDEF(FI*QQ) - the FI*QQ EXTDEF name engages TLINK's
    emulation-hint path (no WIN87EM modref = rows dropped, boot-4); the
    absolute FI*QQ PUBDEF providers (all five names at the canonical
    frame-0 addresses) are injected by fp_sidecar's standing window step
    into H0000583/U0000583 - this tool references them, never redefines."""
    b0 = 0xC4 | ((mpo >> 8) & 3)
    subs = bytes([b0, mpo & 0xFF, 0x46]) + fp_sidecar.omf_idx(fi_extidx)
    li = find_led(recs, k)
    recs.insert(li + 1, [REC_FIXUPP, subs])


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
    # 152: the seg-31 trio mint-owner cells (U twins share the spans)
    "HB613014": (0x2b61, 0x3014), "H2AD57B0": (0x52ad, 0x57b0),
    "H89D6B82": (0x689d, 0x6b82), "HED55394": (0x4ed5, 0x5394),
    "H7F66A92": (0x67f6, 0x6a92),
}


def cell_lo(stem):
    base = stem[1:] if stem[0] in "HU" else stem
    lo, hi = CELL_WINDOWS["H" + base]
    return lo

_dgroup_cache = {}

# ---------------------------------------------------------------- 148 wave
# the R3 park wave + #5 t-only rows (148): per side per NE ordinal, the
# boot-43-gen measured seats (iso-true; NOT in ext31221_sites.json - that
# manifest is the frozen boot-40 census and NOT this lane's file).
#   park_imp: (stem, iso soff, tgt [modref, ordinal]) - the 209 parked
#       umbrella rows (ord 2 x63 / 4 x52 / 8 x19 / 11 x2 H, 4 x52 /
#       8 x19 / 11 x2 U) rendered by the cells' OWN loc3/fd56 cc-form
#       subrecords (TASM @OpIMP_000x EXTRNs; the "x_sidecar render path"
#       attribution of 143 R3 is falsified - x_sites.json has no ord
#       2/4/8/11 stems and the umbrella publics render t1:5376 via
#       EXT43's zero-offset _TEXT PUBDEFs).  Law: imp_call rewrite in
#       place (b0/fd verbatim, datum -> the real import EXTDEF), the
#       park row BECOMES the iso import row at the same seat.
#   dd_add: (stem, iso soff, tgt [8, off]) - the 6 ord-8 t-only self PTR
#       rows (141 #5's "self PTR x3" per side); @Op publics exist
#       source-route, plain dd_ptr law.
_SEG24811_WIN = {
    ('H', 'H00004CC'): (2, 0x0000, 0x04cc),
    ('H', 'H0000581'): (8, 0x0000, 0x0581),
    ('H', 'H0000613'): (4, 0x0000, 0x0613),
    ('H', 'H04CCADB'): (2, 0x04cc, 0x0adb),
    ('H', 'H0613979'): (4, 0x0613, 0x0979),
    ('H', 'H0979D1C'): (4, 0x0979, 0x0d1c),
    ('H', 'H173170A'): (8, 0x1173, 0x170a),
    ('H', 'H33519CF'): (11, 0x1335, 0x19cf),
    ('H', 'HADB1108'): (2, 0x0adb, 0x1108),
    ('H', 'HBD91173'): (8, 0x0bd9, 0x1173),
    ('U', 'U0000581'): (8, 0x0000, 0x0581),
    ('U', 'U0000613'): (4, 0x0000, 0x0613),
    ('U', 'U0613979'): (4, 0x0613, 0x0979),
    ('U', 'U0979D1C'): (4, 0x0979, 0x0d1c),
    ('U', 'U173170A'): (8, 0x1173, 0x170a),
    ('U', 'U33519CF'): (11, 0x1335, 0x19cf),
    ('U', 'UBD91173'): (8, 0x0bd9, 0x1173),
    # 152: the seg-31 trio cells (RSP-order tile, boot-43 SEGDEF lens)
    ('H', 'HB613014'): (31, 0x2b61, 0x3014),
    ('H', 'H2AD57B0'): (31, 0x52ad, 0x57b0),
    ('H', 'H89D6B82'): (31, 0x689d, 0x6b82),
    ('U', 'UED55394'): (31, 0x4ed5, 0x5394),
    ('U', 'U7F66A92'): (31, 0x67f6, 0x6a92),
}

_SEG24811_SITES = {
    'H': {
        '2': [
            ('H00004CC', 0x0022, 'park_imp', [4, 74]),
            ('H00004CC', 0x006c, 'park_imp', [4, 128]),
            ('H00004CC', 0x023a, 'park_imp', [4, 51]),
            ('H00004CC', 0x025b, 'park_imp', [6, 87]),
            ('H00004CC', 0x0269, 'park_imp', [4, 52]),
            ('H00004CC', 0x027b, 'park_imp', [6, 1]),
            ('H00004CC', 0x02be, 'park_imp', [6, 92]),
            ('H00004CC', 0x02ca, 'park_imp', [6, 92]),
            ('H00004CC', 0x02f3, 'park_imp', [6, 93]),
            ('H00004CC', 0x0307, 'park_imp', [4, 74]),
            ('H00004CC', 0x031c, 'park_imp', [6, 1]),
            ('H00004CC', 0x0345, 'park_imp', [4, 129]),
            ('H00004CC', 0x034d, 'park_imp', [6, 88]),
            ('H00004CC', 0x035b, 'park_imp', [6, 88]),
            ('H00004CC', 0x0383, 'park_imp', [6, 93]),
            ('H00004CC', 0x03d0, 'park_imp', [1, 1]),
            ('H00004CC', 0x03e2, 'park_imp', [6, 92]),
            ('H00004CC', 0x03fb, 'park_imp', [6, 1]),
            ('H00004CC', 0x0439, 'park_imp', [6, 60]),
            ('H00004CC', 0x0484, 'park_imp', [6, 57]),
            ('H00004CC', 0x04c2, 'park_imp', [6, 403]),
            ('H04CCADB', 0x060b, 'park_imp', [6, 112]),
            ('H04CCADB', 0x0638, 'park_imp', [6, 112]),
            ('H04CCADB', 0x072f, 'park_imp', [4, 166]),
            ('H04CCADB', 0x074e, 'park_imp', [4, 166]),
            ('H04CCADB', 0x07b2, 'park_imp', [6, 12]),
            ('H04CCADB', 0x07ca, 'park_imp', [6, 271]),
            ('H04CCADB', 0x07e0, 'park_imp', [6, 271]),
            ('H04CCADB', 0x088c, 'park_imp', [6, 269]),
            ('H04CCADB', 0x089c, 'park_imp', [4, 17]),
            ('H04CCADB', 0x08e5, 'park_imp', [6, 110]),
            ('H04CCADB', 0x0902, 'park_imp', [6, 53]),
            ('H04CCADB', 0x09b8, 'park_imp', [6, 107]),
            ('H04CCADB', 0x0a03, 'park_imp', [6, 41]),
            ('H04CCADB', 0x0a2c, 'park_imp', [6, 268]),
            ('H04CCADB', 0x0a46, 'park_imp', [6, 268]),
            ('H04CCADB', 0x0a6c, 'park_imp', [6, 111]),
            ('H04CCADB', 0x0a82, 'park_imp', [6, 269]),
            ('H04CCADB', 0x0a90, 'park_imp', [6, 269]),
            ('H04CCADB', 0x0acb, 'park_imp', [6, 110]),
            ('HADB1108', 0x0b0a, 'park_imp', [6, 47]),
            ('HADB1108', 0x0b2b, 'park_imp', [6, 13]),
            ('HADB1108', 0x0b4a, 'park_imp', [6, 114]),
            ('HADB1108', 0x0b61, 'park_imp', [6, 13]),
            ('HADB1108', 0x0b86, 'park_imp', [6, 109]),
            ('HADB1108', 0x0bce, 'park_imp', [4, 17]),
            ('HADB1108', 0x0bfb, 'park_imp', [6, 12]),
            ('HADB1108', 0x0c01, 'park_imp', [4, 18]),
            ('HADB1108', 0x0c30, 'park_imp', [6, 110]),
            ('HADB1108', 0x0c36, 'park_imp', [4, 17]),
            ('HADB1108', 0x0c40, 'park_imp', [6, 269]),
            ('HADB1108', 0x0c7e, 'park_imp', [6, 110]),
            ('HADB1108', 0x0c94, 'park_imp', [6, 271]),
            ('HADB1108', 0x0ce8, 'park_imp', [6, 110]),
            ('HADB1108', 0x0d05, 'park_imp', [4, 19]),
            ('HADB1108', 0x0d19, 'park_imp', [4, 17]),
            ('HADB1108', 0x0d7e, 'park_imp', [4, 19]),
            ('HADB1108', 0x0d92, 'park_imp', [4, 17]),
            ('HADB1108', 0x0dd6, 'park_imp', [6, 268]),
            ('HADB1108', 0x0df1, 'park_imp', [6, 10]),
            ('HADB1108', 0x0e0a, 'park_imp', [6, 110]),
            ('HADB1108', 0x0e16, 'park_imp', [6, 269]),
            ('HADB1108', 0x0e71, 'park_imp', [4, 137]),
        ],
        '4': [
            ('H0000613', 0x0059, 'park_imp', [6, 50]),
            ('H0000613', 0x0077, 'park_imp', [6, 1]),
            ('H0000613', 0x00ba, 'park_imp', [4, 18]),
            ('H0000613', 0x00d0, 'park_imp', [4, 18]),
            ('H0000613', 0x0128, 'park_imp', [4, 58]),
            ('H0000613', 0x019b, 'park_imp', [3, 153]),
            ('H0000613', 0x01ad, 'park_imp', [4, 19]),
            ('H0000613', 0x01bd, 'park_imp', [4, 19]),
            ('H0000613', 0x0249, 'park_imp', [1, 20]),
            ('H0000613', 0x02f9, 'park_imp', [3, 80]),
            ('H0000613', 0x0307, 'park_imp', [3, 80]),
            ('H0000613', 0x0312, 'park_imp', [3, 80]),
            ('H0000613', 0x031d, 'park_imp', [3, 80]),
            ('H0000613', 0x0328, 'park_imp', [3, 80]),
            ('H0000613', 0x0331, 'park_imp', [3, 68]),
            ('H0000613', 0x0338, 'park_imp', [6, 66]),
            ('H0000613', 0x0348, 'park_imp', [3, 80]),
            ('H0000613', 0x0353, 'park_imp', [3, 80]),
            ('H0000613', 0x035e, 'park_imp', [3, 80]),
            ('H0000613', 0x0369, 'park_imp', [3, 80]),
            ('H0000613', 0x0374, 'park_imp', [6, 68]),
            ('H0000613', 0x03f9, 'park_imp', [6, 50]),
            ('H0000613', 0x044d, 'park_imp', [1, 20]),
            ('H0000613', 0x04eb, 'park_imp', [3, 80]),
            ('H0613979', 0x06a9, 'park_imp', [3, 439]),
            ('H0613979', 0x06d8, 'park_imp', [3, 80]),
            ('H0613979', 0x06e3, 'park_imp', [3, 80]),
            ('H0613979', 0x0764, 'park_imp', [6, 173]),
            ('H0613979', 0x076a, 'park_imp', [6, 69]),
            ('H0613979', 0x0775, 'park_imp', [6, 69]),
            ('H0613979', 0x077e, 'park_imp', [6, 66]),
            ('H0613979', 0x07b3, 'park_imp', [6, 34]),
            ('H0613979', 0x081d, 'park_imp', [3, 80]),
            ('H0613979', 0x0828, 'park_imp', [3, 80]),
            ('H0613979', 0x088e, 'park_imp', [3, 87]),
            ('H0613979', 0x0894, 'park_imp', [3, 45]),
            ('H0613979', 0x08b8, 'park_imp', [6, 36]),
            ('H0979D1C', 0x097c, 'park_imp', [6, 173]),
            ('H0979D1C', 0x0982, 'park_imp', [6, 69]),
            ('H0979D1C', 0x09a9, 'park_imp', [6, 69]),
            ('H0979D1C', 0x0a4b, 'park_imp', [6, 173]),
            ('H0979D1C', 0x0a51, 'park_imp', [6, 69]),
            ('H0979D1C', 0x0a78, 'park_imp', [6, 69]),
            ('H0979D1C', 0x0aa2, 'park_imp', [3, 69]),
            ('H0979D1C', 0x0acc, 'park_imp', [3, 80]),
            ('H0979D1C', 0x0ad7, 'park_imp', [3, 80]),
            ('H0979D1C', 0x0b46, 'park_imp', [3, 87]),
            ('H0979D1C', 0x0b4c, 'park_imp', [3, 45]),
            ('H0979D1C', 0x0b9d, 'park_imp', [6, 68]),
            ('H0979D1C', 0x0ba5, 'park_imp', [3, 68]),
            ('H0979D1C', 0x0bba, 'park_imp', [3, 69]),
            ('H0979D1C', 0x0bcb, 'park_imp', [6, 69]),
        ],
        '8': [
            ('H0000581', 0x015c, 'dd_add', [8, 471]),
            ('H0000581', 0x041d, 'dd_add', [8, 4567]),
            ('HBD91173', 0x0dec, 'dd_add', [8, 4516]),
            ('H173170A', 0x1329, 'park_imp', [6, 60]),
            ('H173170A', 0x132f, 'park_imp', [6, 140]),
            ('H173170A', 0x1357, 'park_imp', [6, 193]),
            ('H173170A', 0x1373, 'park_imp', [6, 60]),
            ('H173170A', 0x1379, 'park_imp', [6, 137]),
            ('H173170A', 0x1380, 'park_imp', [6, 142]),
            ('H173170A', 0x138b, 'park_imp', [6, 138]),
            ('H173170A', 0x139d, 'park_imp', [4, 20]),
            ('H173170A', 0x13b3, 'park_imp', [4, 18]),
            ('H173170A', 0x13d7, 'park_imp', [4, 19]),
            ('H173170A', 0x13dc, 'park_imp', [6, 138]),
            ('H173170A', 0x1423, 'park_imp', [4, 15]),
            ('H173170A', 0x1437, 'park_imp', [4, 18]),
            ('H173170A', 0x145b, 'park_imp', [4, 19]),
            ('H173170A', 0x1460, 'park_imp', [6, 60]),
            ('H173170A', 0x1466, 'park_imp', [6, 137]),
            ('H173170A', 0x146b, 'park_imp', [6, 139]),
            ('H173170A', 0x1473, 'park_imp', [6, 141]),
            ('H173170A', 0x1478, 'park_imp', [6, 138]),
        ],
        '11': [
            ('H33519CF', 0x16ec, 'park_imp', [4, 128]),
            ('H33519CF', 0x1775, 'park_imp', [4, 129]),
        ],
        # 152: the UnlockSeg31 trio, HH16 half (010 sec 3; 141 unit 10
        # remainder).  Seats are PER-BINARY (H seg-31 is 0xf0 longer than
        # U; the 010 census was UNLOCK-keyed: H's measured trio =
        # 0x3012/0x5468/0x6b75 vs U's 0x5378/0x5392/0x6a85).  Species per
        # iso: cross-seg POINTER (stn3) -> dd_add (loc3 EXTDEF+1);
        # self PTR32 (stn5) -> st5_int (fd52 EXTDEF+1).
        # @Op7_1f7b/@Op13_6aad exist SOURCE-route (DF3201B/8EC6BE5);
        # the P32 target @Op31_2ff0 (H) / @Op31_5378 (U) is minted
        # contribution-relative in the covered cell (main(), the 023
        # mint law 9 - mint_rows' absolute form renders wrong off a
        # non-zero base).
        '31': [
            ('HB613014', 0x3012, 'st5_int', [31, 0x2ff0]),
            ('H2AD57B0', 0x5468, 'dd_add', [7, 0x1f7b]),
            ('H89D6B82', 0x6b75, 'dd_add', [13, 0x6aad]),
        ],
    },
    'U': {
        '4': [
            ('U0000613', 0x0059, 'park_imp', [6, 50]),
            ('U0000613', 0x0077, 'park_imp', [6, 1]),
            ('U0000613', 0x00ba, 'park_imp', [4, 18]),
            ('U0000613', 0x00d0, 'park_imp', [4, 18]),
            ('U0000613', 0x0128, 'park_imp', [4, 58]),
            ('U0000613', 0x019b, 'park_imp', [3, 153]),
            ('U0000613', 0x01ad, 'park_imp', [4, 19]),
            ('U0000613', 0x01bd, 'park_imp', [4, 19]),
            ('U0000613', 0x0249, 'park_imp', [1, 20]),
            ('U0000613', 0x02f9, 'park_imp', [3, 80]),
            ('U0000613', 0x0307, 'park_imp', [3, 80]),
            ('U0000613', 0x0312, 'park_imp', [3, 80]),
            ('U0000613', 0x031d, 'park_imp', [3, 80]),
            ('U0000613', 0x0328, 'park_imp', [3, 80]),
            ('U0000613', 0x0331, 'park_imp', [3, 68]),
            ('U0000613', 0x0338, 'park_imp', [6, 66]),
            ('U0000613', 0x0348, 'park_imp', [3, 80]),
            ('U0000613', 0x0353, 'park_imp', [3, 80]),
            ('U0000613', 0x035e, 'park_imp', [3, 80]),
            ('U0000613', 0x0369, 'park_imp', [3, 80]),
            ('U0000613', 0x0374, 'park_imp', [6, 68]),
            ('U0000613', 0x03f9, 'park_imp', [6, 50]),
            ('U0000613', 0x044d, 'park_imp', [1, 20]),
            ('U0000613', 0x04eb, 'park_imp', [3, 80]),
            ('U0613979', 0x06a9, 'park_imp', [3, 439]),
            ('U0613979', 0x06d8, 'park_imp', [3, 80]),
            ('U0613979', 0x06e3, 'park_imp', [3, 80]),
            ('U0613979', 0x0764, 'park_imp', [6, 173]),
            ('U0613979', 0x076a, 'park_imp', [6, 69]),
            ('U0613979', 0x0775, 'park_imp', [6, 69]),
            ('U0613979', 0x077e, 'park_imp', [6, 66]),
            ('U0613979', 0x07b3, 'park_imp', [6, 34]),
            ('U0613979', 0x081d, 'park_imp', [3, 80]),
            ('U0613979', 0x0828, 'park_imp', [3, 80]),
            ('U0613979', 0x088e, 'park_imp', [3, 87]),
            ('U0613979', 0x0894, 'park_imp', [3, 45]),
            ('U0613979', 0x08b8, 'park_imp', [6, 36]),
            ('U0979D1C', 0x097c, 'park_imp', [6, 173]),
            ('U0979D1C', 0x0982, 'park_imp', [6, 69]),
            ('U0979D1C', 0x09a9, 'park_imp', [6, 69]),
            ('U0979D1C', 0x0a4b, 'park_imp', [6, 173]),
            ('U0979D1C', 0x0a51, 'park_imp', [6, 69]),
            ('U0979D1C', 0x0a78, 'park_imp', [6, 69]),
            ('U0979D1C', 0x0aa2, 'park_imp', [3, 69]),
            ('U0979D1C', 0x0acc, 'park_imp', [3, 80]),
            ('U0979D1C', 0x0ad7, 'park_imp', [3, 80]),
            ('U0979D1C', 0x0b46, 'park_imp', [3, 87]),
            ('U0979D1C', 0x0b4c, 'park_imp', [3, 45]),
            ('U0979D1C', 0x0b9d, 'park_imp', [6, 68]),
            ('U0979D1C', 0x0ba5, 'park_imp', [3, 68]),
            ('U0979D1C', 0x0bba, 'park_imp', [3, 69]),
            ('U0979D1C', 0x0bcb, 'park_imp', [6, 69]),
        ],
        '8': [
            ('U0000581', 0x015c, 'dd_add', [8, 471]),
            ('U0000581', 0x041d, 'dd_add', [8, 4567]),
            ('UBD91173', 0x0dec, 'dd_add', [8, 4516]),
            ('U173170A', 0x1329, 'park_imp', [6, 60]),
            ('U173170A', 0x132f, 'park_imp', [6, 140]),
            ('U173170A', 0x1357, 'park_imp', [6, 193]),
            ('U173170A', 0x1373, 'park_imp', [6, 60]),
            ('U173170A', 0x1379, 'park_imp', [6, 137]),
            ('U173170A', 0x1380, 'park_imp', [6, 142]),
            ('U173170A', 0x138b, 'park_imp', [6, 138]),
            ('U173170A', 0x139d, 'park_imp', [4, 20]),
            ('U173170A', 0x13b3, 'park_imp', [4, 18]),
            ('U173170A', 0x13d7, 'park_imp', [4, 19]),
            ('U173170A', 0x13dc, 'park_imp', [6, 138]),
            ('U173170A', 0x1423, 'park_imp', [4, 15]),
            ('U173170A', 0x1437, 'park_imp', [4, 18]),
            ('U173170A', 0x145b, 'park_imp', [4, 19]),
            ('U173170A', 0x1460, 'park_imp', [6, 60]),
            ('U173170A', 0x1466, 'park_imp', [6, 137]),
            ('U173170A', 0x146b, 'park_imp', [6, 139]),
            ('U173170A', 0x1473, 'park_imp', [6, 141]),
            ('U173170A', 0x1478, 'park_imp', [6, 138]),
        ],
        '11': [
            ('U33519CF', 0x16ec, 'park_imp', [4, 128]),
            ('U33519CF', 0x1775, 'park_imp', [4, 129]),
        ],
        # 152: the trio, UNLOCK half (measured: 0x5378 PTR 7:1f7b,
        # 0x5392 PTR32 31:5378, 0x6a85 PTR 13:6aad)
        '31': [
            ('UED55394', 0x5378, 'dd_add', [7, 0x1f7b]),
            ('UED55394', 0x5392, 'st5_int', [31, 0x5378]),
            ('U7F66A92', 0x6a85, 'dd_add', [13, 0x6aad]),
        ],
    },
}

# a1 route law (rig-arbitrated): fd56mint = EXTDEF-nodisp + contribution-
# relative mint (the measured add=1 class); fd16grp = DGROUP-frame
# EXTDEF; fd10 = the 023 sec R SEGDEF+disp shape (renders add=0 per the
# SEGDEF+disp pattern - falsifier arm).  CLI --st2-a1-route sets it.
_ST2_A1_ROUTE = os.environ.get("FT3_ST2A1_ROUTE", "fd56mint")
_PENDING_MINTS = []   # (owner_stem, @Op name, iso off) - main() applies


def _seg24811_rows(side):
    """The 148 rows for one side, grouped by stem, as process_obj site
    dicts (rel = iso soff - window lo, the manifest convention)."""
    out = {}
    for ordk, rows in sorted(_SEG24811_SITES.get(side, {}).items(),
                             key=lambda kv: int(kv[0])):
        for stem, soff, kind, tgt in rows:
            o, lo, hi = _SEG24811_WIN[(side, stem)]
            assert int(ordk) == o and lo <= soff < hi, \
                (side, stem, hex(soff), ordk)
            out.setdefault(stem, []).append(
                {"soff": soff, "rel": soff - lo, "kind": kind, "tgt": tgt,
                 "stem": stem})
    return out


# the true RSP-order tilings for the st2 ords (measured off the boot-43
# staged OBJ SEGDEF lens, RSP link order; U twins share the H spans).
# CELL_WINDOWS is ord-blind (the ord-3/12/21 address ranges overlap), so
# the a1 mint owner MUST resolve within the target ordinal's own tiling -
# the blind scan minted @Op21_* publics into ord-12 cells (falsified on
# the first smoke pass, 2026-10-29).
_CELL_TILES = {
    (3, 'H'): [('0000627', 0x0000, 0x0627), ('0627D23', 0x0627, 0x0d23),
               ('D23125F', 0x0d23, 0x125f), ('25F1895', 0x125f, 0x1895),
               ('895201F', 0x1895, 0x201f), ('01F26C9', 0x201f, 0x26c9),
               ('6C92BF7', 0x26c9, 0x2bf7)],
    (21, 'H'): [('00003EB', 0x0000, 0x03eb), ('03EB821', 0x03eb, 0x0821),
                ('0821F5A', 0x0821, 0x0f5a), ('F5A1241', 0x0f5a, 0x1241),
                ('241163E', 0x1241, 0x163e), ('63E1B64', 0x163e, 0x1b64),
                ('B641D71', 0x1b64, 0x1d71)],
}
# U twins share the H spans for ords 3/21 (tile-equal, measured)
_CELL_TILES[(3, 'U')] = _CELL_TILES[(3, 'H')]
_CELL_TILES[(21, 'U')] = _CELL_TILES[(21, 'H')]
# 152: the seg-31 tiles are PER-BINARY (H 20 cells to 0x6b82, U 20 cells
# to 0x6a92 - the 010 census was UNLOCK-keyed; the trio P32 mint owners
# resolve here: H 0x2ff0 -> HB613014, U 0x5378 -> UED55394)
_CELL_TILES[(31, 'H')] = [
    ('00004ED', 0x0000, 0x04ed), ('04EDA51', 0x04ed, 0x0a51),
    ('0A51F44', 0x0a51, 0x0f44), ('F4414FB', 0x0f44, 0x14fb),
    ('4FB1A97', 0x14fb, 0x1a97), ('A97202A', 0x1a97, 0x202a),
    ('02A268D', 0x202a, 0x268d), ('68D2B61', 0x268d, 0x2b61),
    ('B613014', 0x2b61, 0x3014), ('01435F2', 0x3014, 0x35f2),
    ('5F23AD9', 0x35f2, 0x3ad9), ('AD9421D', 0x3ad9, 0x421d),
    ('21D47E9', 0x421d, 0x47e9), ('7E94D6F', 0x47e9, 0x4d6f),
    ('D6F52AD', 0x4d6f, 0x52ad), ('2AD57B0', 0x52ad, 0x57b0),
    ('7B05D4C', 0x57b0, 0x5d4c), ('D4C634C', 0x5d4c, 0x634c),
    ('34C689D', 0x634c, 0x689d), ('89D6B82', 0x689d, 0x6b82)]
_CELL_TILES[(31, 'U')] = [
    ('00004A9', 0x0000, 0x04a9), ('04A9A0D', 0x04a9, 0x0a0d),
    ('0A0DF00', 0x0a0d, 0x0f00), ('F0014B7', 0x0f00, 0x14b7),
    ('4B71A53', 0x14b7, 0x1a53), ('A531FE6', 0x1a53, 0x1fe6),
    ('FE62649', 0x1fe6, 0x2649), ('6492B66', 0x2649, 0x2b66),
    ('B6630C6', 0x2b66, 0x30c6), ('0C63625', 0x30c6, 0x3625),
    ('6253D62', 0x3625, 0x3d62), ('D624467', 0x3d62, 0x4467),
    ('46748F8', 0x4467, 0x48f8), ('8F84ED5', 0x48f8, 0x4ed5),
    ('ED55394', 0x4ed5, 0x5394), ('3945845', 0x5394, 0x5845),
    ('8455E40', 0x5845, 0x5e40), ('E406349', 0x5e40, 0x6349),
    ('34967F6', 0x6349, 0x67f6), ('7F66A92', 0x67f6, 0x6a92)]


def _seg24811_ord_of(stem):
    """The NE ordinal a wave stem belongs to (the _SEG24811_WIN key)."""
    for side, s in _SEG24811_WIN:
        if s == stem:
            return _SEG24811_WIN[(side, s)][0]
    raise SystemExit(f"X-FIX: wave stem {stem} not in _SEG24811_WIN")


def mint_owner(side, ordn, off):
    """The same-side cell whose window covers (ordn, off); X-FIX if the
    tiling leaves it uncovered (the mint must ride the covered cell)."""
    for base, lo, hi in _CELL_TILES[(ordn, side)]:
        if lo <= off < hi:
            return side + base
    raise SystemExit(f"X-FIX mint_owner: no {side} ord-{ordn} cell "
                     f"covers {off:#x}")


# 152: the trio P32 target publics (absent from the staged tree -
# measured; the POINTER targets @Op7_1f7b/@Op13_6aad exist SOURCE-route
# in DF3201B/8EC6BE5).  Minted contribution-relative into the covered
# cell (the 023 mint law 9).
_TRIO31_MINTS = [("H", 31, "@Op31_2ff0$qnv", 0x2ff0),
                 ("U", 31, "@Op31_5378$qnv", 0x5378)]


def mint_trio(workdir):
    """Idempotent: mint each trio P32 target public if absent."""
    n = 0
    for side, ordn, opn, off in _TRIO31_MINTS:
        owner = mint_owner(side, ordn, off)
        ppath = os.path.join(workdir, owner + ".OBJ")
        if not os.path.exists(ppath):
            raise SystemExit(f"X-FIX trio mint: owner OBJ missing {ppath}")
        if mint_pubdef(ppath, owner, opn, off):
            n += 1
    return n


def apply_pending_mints(workdir):
    """Apply the deferred a1 mints (the 023 mint law: contribution-
    relative PUBDEF into the covered owner cell of the TARGET ordinal -
    mint_owner is ord-aware; CELL_WINDOWS' blind scan is not).
    Idempotent via mint_pubdef's defined-names check.  Returns the
    minted count."""
    n = 0
    for side, ordn, opn, off in sorted(set(_PENDING_MINTS)):
        owner = mint_owner(side, ordn, off)
        ppath = os.path.join(workdir, owner + ".OBJ")
        if not os.path.exists(ppath):
            raise SystemExit(f"X-FIX a1 mint: owner OBJ missing {ppath}")
        if mint_pubdef(ppath, owner, opn, off):
            n += 1
    _PENDING_MINTS.clear()
    return n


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
                                                         "st5_int", "st2_a0",
                                                         "dd_add")})
    append_extdefs(recs, need_names, have, idx)

    for s in todo:
        # 148: stem-qualified - (soff, kind) collided across ords within
        # a side (H seg2/seg4 parks share seat 0x307) and silently
        # skipped the second cell's rewrite
        key = (stem, s["soff"], s["kind"])
        if key in done:
            continue
        k, mpo = which_led(spans, s["rel"], stem)
        if injected_already(recs, k, mpo):
            done.add(key)
            continue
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
            # THE 148 st2 LANDING.  Route history (rig 2026-10-29):
            # 023 sec R's DGROUP-frame synthesis is FALSIFIED both ways -
            # (a) the "no tail" GRPDEF shape dies "Illegal group
            # definition: P" (the real shape = [name][FF segidx] per
            # member, C0WH-measured), and (b) the corrected GRPDEF merge
            # dies "Group DGROUP exceeds 64K" (SEG03C/SEG21C are CODE-
            # size segments; the C-runtime group cannot absorb them).
            # The landed route = the two MEASURED render laws (no fold
            # under the RSP's /f inhibitor):
            #   a0 (add=0): the st2a0 021 fd50 law verbatim -
            #       [0xC8|hi, mpo, 0x50, 0x01, disp lo, disp hi], disp =
            #       tgt - cell_lo + 1 (wraps mod 64K for backwards
            #       targets; t2 = contribution base + disp - 1) -> NE
            #       `02 00 soff 1 <tgt>`
            #   a1 (add=1): the x_sidecar 087 fd56 EXTDEF-nodisp law -
            #       [0xC8|hi, mpo, 0x56, extidx] with the @Op public
            #       minted contribution-relative into the covered owner
            #       cell -> NE `02 04 soff 1 <tgt>`
            b0 = 0xC8 | ((mpo >> 8) & 3)
            if s["kind"] == "st2_a0":
                disp = (s["tgt"][1] - cell_lo(stem) + 1) & 0xFFFF
                subs = bytes([b0, mpo & 0xFF, 0x50, 0x01,
                              disp & 0xFF, (disp >> 8) & 0xFF])
                li2 = find_led(recs, k)
                recs.insert(li2 + 1, [REC_FIXUPP, subs])
            else:
                opn = "@Op%d_%04x$qnv" % (s["tgt"][0], s["tgt"][1])
                if _ST2_A1_ROUTE == "fd56mint":
                    # defer the PUBDEF mint to main(): mint_pubdef
                    # re-reads the owner file; if owner == this cell the
                    # write would race this module's end-of-pass write
                    _PENDING_MINTS.append((stem[0], s["tgt"][0], opn,
                                           s["tgt"][1]))
                    if opn not in idx:
                        append_extdefs(recs, [opn], have, idx)
                    subs = bytes([b0, mpo & 0xFF, 0x56]) + fp_sidecar.omf_idx(idx[opn])
                elif _ST2_A1_ROUTE == "fd16grp":
                    # FALSIFIED (rig 2026-10-29): the DGROUP frame the
                    # datum references cannot exist - see the route note
                    # above; kept as the documented falsifier arm.
                    gi = dgroup_cache.get("grp_ordinal")
                    if gi is None:
                        gi = ensure_dgroup(recs, stem)
                        dgroup_cache["grp_ordinal"] = gi
                    if opn not in idx:
                        append_extdefs(recs, [opn], have, idx)
                    subs = (bytes([b0, mpo & 0xFF, 0x16])
                            + fp_sidecar.omf_idx(gi) + fp_sidecar.omf_idx(idx[opn]))
                else:  # "fd10": the 023 sec R SEGDEF+disp shape
                    disp = (s["tgt"][1] - cell_lo(stem) + 1) & 0xFFFF
                    subs = bytes([b0, mpo & 0xFF, 0x10, gi,
                                  disp & 0xFF, (disp >> 8) & 0xFF])
                    # FALSIFIER ARM NOTE: fd10 as emitted here lacks a
                    # frame datum group (render add=0 per the SEGDEF+disp
                    # pattern) - never selected at a landing.
                li2 = find_led(recs, k)
                recs.insert(li2 + 1, [REC_FIXUPP, subs])
        elif s["kind"] == "dd_add":
            # the 148 ord-8 t-only self PTR rows (0x15c/0x41d/0xdec:
            # iso POINTER alg0 t8:{01d7,11d7,11a4}); the @Op publics are
            # SOURCE-route (defined in the owner cells, rig-verified).
            # fd02 (frame = own SEGDEF datum) is the SAME-SEG law ->
            # tgtB = public + 1 - 1 = exact.  152 falsifier: fd02 with a
            # CROSS-seg target dies "Fixup overflow" (TLINK renders the
            # offset relative to the frame segment = SEG31C) - cross-seg
            # rows take fd52 (frame method 5 = TARGET's frame), the
            # target-agnostic datum [extidx, disp16 +1].
            opn = "@Op%d_%04x$qnv" % (s["tgt"][0], s["tgt"][1])
            ei = idx[opn]
            if s["tgt"][0] == _seg24811_ord_of(stem):
                inject_loc3_ext(recs, k, mpo, ei)
            else:
                # 152 cross-seg law: loc3 KEPT (iso species = POINTER
                # stn3) + fd52 (frame method 5 = TARGET's frame, target
                # EXTDEF, disp16 +1) - fd02's frame=own-SEGDEF datum
                # makes TLINK render the offset relative to the SITE
                # segment ("Fixup overflow", rig 2026-10-29)
                b0 = 0xCC | ((mpo >> 8) & 3)
                subs = (bytes([b0, mpo & 0xFF, 0x52]) + fp_sidecar.omf_idx(ei)
                        + bytes([0x01, 0x00]))
                li2 = find_led(recs, k)
                recs.insert(li2 + 1, [REC_FIXUPP, subs])
        elif s["kind"] == "park_imp":
            # the 148 R3 park wave (209 seats, ords 2/4/8/11 H+U): the
            # parked umbrella rows are the CELLS' OWN loc3/fd56 subrecords
            # (TASM cc-form @OpIMP_000x EXTRNs - NOT x_sidecar rows;
            # x_sites has no ord-2/4/8/11 stems).  imp_call rewrite in
            # place: the park row BECOMES the iso import-ordinal row at
            # the same seat (all-or-nothing per seat, table +0 B).
            rewrite_imp_call(recs, k, mpo,
                             idx[imp_real_name(s["tgt"][0], s["tgt"][1])],
                             stem,
                             expect={(3, 0x56, 1), (3, 0x56, 2),
                                     (3, 0x02, 4), (3, 0x02, 5)})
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
    global _ST2_A1_ROUTE
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--manifest",
                    default=os.path.join(_HERE, "ext31221_sites.json"))
    ap.add_argument("--side", choices=("H", "U"), default=None,
                    help="process one side's stems only")
    ap.add_argument("--stem", action="append", default=[],
                    help="stem name(s) to process (default: all)")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--st2-a1-route", choices=("fd56mint", "fd16grp",
                                               "fd10"), default=None,
                    help="st2_a1 render route (default: module law "
                         "%s)" % _ST2_A1_ROUTE)
    a = ap.parse_args()
    if a.st2_a1_route:
        _ST2_A1_ROUTE = a.st2_a1_route

    man = json.load(open(a.manifest))
    total = 0
    all_imp = set()
    for ordk, ov in sorted(man["ords"].items()):
        for s in ov["sites"]:
            if s["kind"] in ("imp_call", "imp_imm16"):
                all_imp.add((s["tgt"][0], s["tgt"][1]))
    for side in sides_all(a.side):
        for rows in _SEG24811_SITES.get(side, {}).values():
            for _stem, _soff, kind, tgt in rows:
                if kind == "park_imp":
                    all_imp.add((tgt[0], tgt[1]))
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
        # the 148 wave (park_imp/dd_add/st2): dedicated pass, one parse
        # per touched stem (the manifest loop must not re-append them)
        for stem, sites in sorted(_seg24811_rows(side).items()):
            if a.stem and stem not in a.stem:
                continue
            path = os.path.join(a.work, stem + ".OBJ")
            if not os.path.exists(path):
                print(f"  {stem}: OBJ absent, skip")
                continue
            if a.dry_run:
                print(f"  {side}/{stem}: would inject {len(sites)} wave rows")
                continue
            n = process_obj(path, stem, sites, all_imp, done)
            total += n
            print(f"  {side}/{stem}: {n} injected wave ({len(sites)} rows)")
    if not a.dry_run:
        nm = mint_trio(a.work)
        if nm:
            print(f"  trio mints: {nm} contribution-relative PUBDEF(s)")
        nm = apply_pending_mints(a.work)
        if nm:
            print(f"  a1 mints: {nm} contribution-relative PUBDEF(s)")
    print(f"ext31221fix: {total} inject(s)")


def sides_all(side):
    return [side] if side else ["H", "U"]


if __name__ == "__main__":
    main()
