#!/usr/bin/env python3
"""fp_sidecar.py - the 054/079 x87 FP-hint sidecar injector (host-side).

CEO call (the RUN43.SH two-phase window, readout 079): AFTER the six
FP-carrier cells' TASM lines produce
D:\\SKEL43\\OBJ\\{H,U}09F7D0A.OBJ / {H,U}0D0AF43.OBJ / {H,U}F4313C2.OBJ
and BEFORE TLINK links them.  RUN43.SH automates the window: boot 1
runs S43.BAT phase 1 (BCC+TASM only - it stops at the S43-COMPILED
gate), the host runs THIS script over the staged OBJ dir, stages
S43LINK.GO, and boot 2 takes S43.BAT's :link (TLINK + S43-DONE).
Never inject after the link: a sidecar TLINK already read is a no-op
(F-FP=0), and TASM never emits these FIXUPPs itself (the FP MACRO is
DB-verbatim, 054 sec 2).  Opens each staged OBJ READ-WRITE and:

  1. appends one EXTDEF record (the site set's TLINK hint-class names,
     FP_PROVIDER: t1 2..6 -> FISRQQ/FICRQQ/FIERQQ/FIDRQQ/FIWRQQ) before
     the first LEDATA - indices continue after any existing EXTDEFs, so
     every FIXUPP in the file still reads a fully-defined index
     (EXTDEF-before-FIXUPP read-time ordinal law, REBUILD session 26);
  2. per LEDATA data record, inserts one FIXUPP record right after it
     carrying one subrecord per site anchored in that record, ascending
     mpo (TASM single-run convention, 054 §5 F-ORD):

         b0 = 0xC4 | ((mpo >> 8) & 3)   # L=1 class, mpo high bits
         mpo = site cellrel - dataoff   # DATA-RECORD-relative
         fd = 0x46                      # frame=4, target=EXTDEF, no disp
         datum = 1-B EXTDEF index

     (the s1fp_census.py L=1/fd=0x46 dialect, boot-proven session-25
     PROBEFP.OBJ <-> PROBE.DLL ord-3; TLINK renders NE
     `05 07 soff tA 0000`, soff = dataoff + mpo, tA =
     ((abs >> 11) & 7) + 2 of the EXTDEF's ABSOLUTE resolution and
     tgtB = 0 - name-gated on the FI*QQ family (readout 084) and
     absolute-defined (readout 091: the (N,0) relative form overflowed
     x438 in boots 7/8));
  4. recomputes every touched record's length + checksum
     (chk = (-sum(payload)) & 0xFF, the probe-template law);
  5. self-checks by re-parsing with decomp/skel27/obj_gate.parse_obj:
     every site must surface as (cellrel, span 2, ext, idx) and the
     LEDATA image bytes at each mpo must equal the manifest bytes;
  6. per provider stem in FP_PUBDEF_STEMS, synthesizes the frame-0
     ABSOLUTE FI*QQ PUBDEF record (the S1FPINI2.OBJ byte form,
     readout 091 - the only definedness TLINK's hint path renders
     without a cross-segment fixup overflow; boots 7/8 falsified the
     (N,0) relative form) and inserts it after the last EXTDEF record,
     idempotent, self-checked against the canonical offsets.

The LEDATA image is never touched (mask-0 on-wait law: the FP-row bytes
are already in the image, TASM-assembled DB-verbatim).

Usage:
  python3 decomp/skel43/fp_sidecar.py --work .vm/work/SKEL43/OBJ \
      [--manifest decomp/skel43/fp_sites.json] [--stem H09F7D0A ...]
"""
import argparse
import json
import os
import struct
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
import obj_gate  # parse_obj only, unmodified behavior

REC_FIXUPP = 0x9C
REC_EXTDEF = 0x8C
REC_LEDATA = 0xA0

# THE 2-BYTE OMF INDEX LAW (campaign-wide, fix wave 2.5, 2026-10-29): a
# 1-byte index datum (SEGDEF/GRPDEF/EXTDEF idx in a frame/target slot) is
# emitted 2-byte [0x80|hi, lo] iff idx >= 0x80.  Probe evidence: TLINK
# parses the 2-byte form (the iso vendor tables and the 152 trio's
# 8-byte fd02 rows ARE 2-byte-form; index 1 = [80 01]).  A bare 1-byte
# 0x80 = ILLEGAL: TLINK's parse consumes it as the 2-byte lead and
# swallows the NEXT datum/disp byte -> shifted parse -> "Fixup overflow
# ... target = Op1_41cb" + "General error in module" (boot-44c/45d/45e
# anatomy; every FATAL maps to exactly one such row).
def omf_idx(i):
    """Encode one OMF index datum (the 2-byte form iff >= 0x80)."""
    assert 0 <= i <= 0x3FFF, f"OMF index {i:#x} > 14 bits"
    return bytes([i]) if i < 0x80 else bytes([(i >> 8) | 0x80, i & 0xFF])

def rd_idx(b, p):
    """Decode one index datum at p -> (value, next_offset)."""
    x = b[p]
    if x & 0x80:
        return ((x & 0x7F) << 8) | b[p + 1], p + 2
    return x, p + 1

def walk_fixupps(body):
    """THE canonical FIXUPP walk (TLINK's parse law, 2-byte-index aware).
    Yield (p0, loc, fd, end, mpo) per subrecord.  frame datum: 1 byte iff
    frame method in (0,1,2) (2 iff >= 0x80, the 2-byte index law), 2 bytes
    iff F=0 and frame==3, else 0.  Target datum: 1 byte iff T=0 (2 iff
    >= 0x80; methods 0/1/2 = seg/grp/ext idx, 4/5/6 = thread-indexed);
    2 bytes iff T=1 and (targ&3)==3.  disp16 rides fds 0x02/0x04/0x10/
    0x12/0x50/0x52/0xA6."""
    p = 0
    n = len(body)
    while p < n:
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
            _, p = rd_idx(body, p)
        elif F == 0 and frame == 3:
            p += 2
        if T == 0:
            _, p = rd_idx(body, p)
        elif (targ & 3) == 3:
            p += 2
        if fd in (0x02, 0x04, 0x10, 0x12, 0x50, 0x52, 0xA6):
            p += 2
        yield p0, loc, fd, p, mpo

# The TLINK FP-hint class law (readouts 084 + 091): the sidecar fixup
# engages TLINK's emulation-hint path ONLY when the EXTDEF name is in
# the Borland FI*QQ hint family (the name is how TLINK recognizes the
# class - the no-WIN87EM drop (REBUILD boot-4 alg3=0) and the
# 163-record PROBE.DLL render both keyed on FI*QQ EXTDEFs).  Boot #8
# falsified the (N,0) segment-relative provider form: with a RELATIVE
# public, TLINK's fixup math computes a cross-segment value and
# overflows ("Fixup overflow at _TEXT:0019, target = FIERQQ", x438,
# both sides) - the hint path itself never rendered.  The clean-link
# ground truth is ABSOLUTE: PROBE.MAP rows 25-33 (`0000:5C32  Abs
# FIDRQQ` - the lib-provided frame-0 absolute publics) and
# S1FPINI2.OBJ (MAIN16's boot-5b landing: PUBDEF group 0, segidx 0,
# frame word 0x0000, offset = the canonical Borland frame address).
# TLINK renders an absolute FI*QQ hint as `05 07 soff tA 0000` with
# tA = ((abs >> 11) & 7) + 2 - measured on MAIN16 (084 sec 2) and
# EXACTLY the iso census: FISRQQ@0x0632 -> tA 2, FICRQQ@0x0e32 -> 3,
# FIERQQ@0x1632 -> 4, FIDRQQ@0x5c32 -> 5, FIWRQQ@0xa23d -> 6, i.e.
# the iso t1 bins {2:1, 3:11, 4:4, 5:187, 6:16} ARE the canonical
# frame addresses.  The provider is therefore a frame-0 ABSOLUTE
# PUBDEF record (S1FPINI2 byte form) synthesized by THIS script into
# the staged provider OBJs (FP_PUBDEF_STEMS) at window time; the ten
# provider stems keep only the @OpN_0000 relative mints (their 084
# FI*QQ rows retired - a second definition would duplicate-fatal).
# The manifest `sym` (@OpN_0000$qnv) stays the row identity (STAGE43
# pre-flight + obj_gate FP rows are keyed on it); only the OMF EXTDEF
# name maps through this table.
FP_PROVIDER = {2: "FISRQQ", 3: "FICRQQ", 4: "FIERQQ", 5: "FIDRQQ",
               6: "FIWRQQ"}

# the canonical frame-0 absolute addresses (S1FPINI2.OBJ / PROBE.MAP;
# ((addr >> 11) & 7) + 2 == the site's iso t1 - see the comment above)
FP_ABS = {"FISRQQ": 0x0632, "FICRQQ": 0x0e32, "FIERQQ": 0x1632,
          "FIDRQQ": 0x5c32, "FIWRQQ": 0xa23d}

# the LINKED provider OBJs (one per binary) that receive the synthesized
# absolute PUBDEF record at window time (S43H16.RSP + S43UNL.RSP link
# both - 084 sec 1; ord-5 owners, the 187-row class)
FP_PUBDEF_STEMS = ("H0000583", "U0000583")

# the FPSEG suppression (readout 095, task b): C0W's RTL8 source declares
# `_FPSEG segment / public __FPVector / __FPVector dd 0 / ends` (C0WG.ASM
# :81-84, class DATA).  TLINK merges it into DGROUP -> seg-43 = iso + 4 B
# (36,566 v 36,562, insert at DGROUP 0x4e68).  The vendor link carries the
# 219 hint rows with NO FPSEG bytes; the NE segment table is 43 entries on
# BOTH sides (measured 095 - no +1 entry).  Suppression = the S1FPINI2
# zero-length SEGDEF law (REBUILD sec 2432: linked clean, emits nothing):
# zero the _FPSEG SEGDEF length, strip its LEDATA and the __FPVector
# PUBDEF from the staged C0W.OBJ at window time.  twin/C0WG.ASM is left
# untouched (the MAIN16 kit shares it - MintAll16 in flight).
FPSEG_STRIP_STEMS = ("C0W",)


def suppress_fpseg(path):
    """Zero-length the _FPSEG SEGDEF, strip its LEDATA + the __FPVector
    PUBDEF from a staged C0W.OBJ (idempotent, self-checked re-parse)."""
    data = open(path, "rb").read()
    recs = parse_records(data)
    names, fpseg_idx, out, stripped = [], None, [], {"segdef": 0, "led": 0,
                                                     "pub": 0}
    for t, body in recs:
        if t == 0x96:
            # OMF name indices accumulate ACROSS LNAMES records (C0W has
            # many); the _FPSEG SEGDEF's nameidx counts from the stream
            # start.
            names = names + extdef_names_zero(body)
        elif t in (0x98, 0x99) and len(body) >= 4:
            if names[body[3] - 1:body[3]] == ["_FPSEG"]:
                fpseg_idx = len([1 for r2 in out
                                 if r2[0] in (0x98, 0x99)]) + 1
                if body[1:3] != b"\x00\x00":
                    # Zero ONLY the 2-byte seg length; KEEP the ACBP byte.
                    # ACBP=0x00 means A=0 (ABSOLUTE segment: frame+offset
                    # fields) - TLINK then misparses the record and the
                    # whole link dies with a positional "General error"
                    # a few modules downstream (rig m2 probe, 110).
                    # ACBP kept (0x48: A=2 para-aligned, C=2 public) with
                    # len 0 = the C0W _CONST/_FARBSS empty-segment form
                    # the vendor links green every day; merges into
                    # DGROUP emitting nothing (095 seg-table law).
                    body = body[:1] + b"\x00\x00" + body[3:]
                    stripped["segdef"] += 1
        elif t == REC_LEDATA and fpseg_idx is not None \
                and body and body[0] == fpseg_idx:
            stripped["led"] += 1
            continue
        elif t == 0x90 and b"__FPVector" in body:
            stripped["pub"] += 1
            continue
        out.append([t, body])
    if not any(stripped.values()):
        print(f"{os.path.basename(path)}: _FPSEG already suppressed "
              "- skipped")
        return False
    out2 = emit_records(out)
    open(path, "wb").write(out2)
    m2 = obj_gate.parse_obj(path)
    seg = m2.segdefs
    fp = [k for k, v in seg.items() if v["name"] == "_FPSEG"]
    assert fp and seg[fp[0]]["len"] == 0, "FPSEG SEGDEF not zeroed"
    assert not any(b"__FPVector" in (n.encode()) for _, _, n in m2.pubs), \
        "__FPVector PUBDEF survived"
    print(f"{os.path.basename(path)}: _FPSEG suppressed (SEGDEF len->0, "
          f"LEDATA -{stripped['led']}, PUBDEF -{stripped['pub']}), "
          f"{len(out2)} B (was {len(data)})")
    return True


def extdef_names_zero(body):
    """LNAMES payload -> ordered [names] (no type byte between entries)."""
    out, p = [], 0
    while p < len(body):
        n = body[p]
        out.append(body[p + 1:p + 1 + n].decode("latin1"))
        p += 1 + n
    return out


def _prov(sym):
    """manifest sym `@OpN_0000$qnv` -> the TLINK hint-class name."""
    return FP_PROVIDER[int(sym[3:].split("_")[0])]


def parse_records(data):
    # NOTE: the OMF record length INCLUDES the checksum byte - strip it
    # here so emit_records() recomputes it (067 review: keeping it made
    # every record grow +1 B with the old chk as a phantom content
    # byte).  Untouched records therefore round-trip byte-exact:
    # (-sum(body)) & 0xFF re-derives the stripped chk exactly.
    recs, i = [], 0
    while i < len(data):
        t = data[i]
        ln = struct.unpack("<H", data[i + 1:i + 3])[0]
        recs.append([t, data[i + 3:i + 3 + ln - 1]])
        i += 3 + ln
        if t in (0x8A, 0x8B):
            break
    assert i == len(data), "trailing bytes after MODEND"
    return recs


def emit_records(recs):
    out = bytearray()
    for t, body in recs:
        chk = (-sum(body)) & 0xFF
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body + bytes([chk])
    return bytes(out)


def extdef_names(body):
    """EXTDEF payload -> ordered [names]."""
    names, p = [], 0
    while p < len(body):
        n = body[p]
        names.append(body[p + 1:p + 1 + n].decode("latin1"))
        p += 1 + n + 1  # name + type index byte
    return names


def name_rec(names, tidx=0):
    body = bytearray()
    for nm in names:
        b = nm.encode("latin1")
        body += bytes([len(b)]) + b + bytes([tidx])
    return [REC_EXTDEF, bytes(body)]


def abs_pubdef_body(names):
    """The S1FPINI2-shape frame-0 ABSOLUTE PUBDEF body (readout 091).

    group idx 0, segidx 0 (absolute: a frame WORD follows), frame
    0x0000, then per name [len, name, offset WORD LE, type idx 0]
    (the S1FPINI2.OBJ measured layout - offset BEFORE type).  TLINK
    binds these as `0000:<addr>  Abs` publics (PROBE.MAP rows 25-33
    form) - the only definedness shape its FI*QQ hint path renders
    without a cross-segment fixup overflow (boots 7/8 falsified the
    (N,0) relative form).
    """
    body = bytearray(b"\x00\x00\x00\x00")
    for nm in names:
        b = nm.encode("latin1")
        body += bytes([len(b)]) + b + struct.pack("<H", FP_ABS[nm]) + b"\x00"
    return bytes(body)


def inject_abs_pubdef(path):
    """Insert the absolute FI*QQ PUBDEF record into a staged provider
    OBJ (idempotent), right after its last EXTDEF record (before the
    first LEDATA - the S1FPINI2 EXTDEF-then-PUBDEF order).  Self-check
    re-parses with obj_gate.parse_obj and demands all five names at the
    canonical offsets."""
    data = open(path, "rb").read()
    recs = parse_records(data)
    m = obj_gate.parse_obj(path)
    have = {nm for _, _, nm in m.pubs}
    clash = sorted(have & set(FP_ABS))
    if clash:
        print(f"{os.path.basename(path)}: absolute PUBDEF present "
              f"({', '.join(clash)}) - skipped")
        return False
    want = [FP_PROVIDER[n] for n in sorted(FP_PROVIDER)]
    pos = max(k for k, (t, _) in enumerate(recs) if t == REC_EXTDEF)
    recs[pos + 1:pos + 1] = [[0x90, abs_pubdef_body(want)]]
    out = emit_records(recs)
    open(path, "wb").write(out)
    m2 = obj_gate.parse_obj(path)
    got = {nm: off for _, off, nm in m2.pubs}
    for nm in want:
        assert got.get(nm) == FP_ABS[nm], \
            (f"{path}: PUBDEF self-check {nm}={got.get(nm):#x} != "
             f"{FP_ABS[nm]:#x}")
    print(f"{os.path.basename(path)}: absolute FI*QQ PUBDEF injected "
          f"({', '.join(f'{n}@{FP_ABS[n]:#06x}' for n in want)}), "
          f"{len(out)} B (was {len(data)})")
    return True


def inject(path, stem, man):
    sites = man["stems"][stem]["sites"]
    cell_start = man["stems"][stem]["cell_start"]
    data = open(path, "rb").read()
    recs = parse_records(data)

    old_exts = []
    for t, body in recs:
        if t == REC_EXTDEF:
            old_exts += extdef_names(body)
    ns = sorted({int(s["sym"][3:].split("_")[0]) for s in sites})
    want = [FP_PROVIDER[n] for n in ns]
    # TASM already emits EXTDEFs for the stems' EXTRN rows - reuse
    # those indices verbatim; only genuinely new names get appended
    # (indices continue after the last existing one, so every FIXUPP
    # in the file still reads a fully-defined index - the
    # EXTDEF-before-FIXUPP read-time ordinal law, REBUILD session 26).
    idx = {nm: i + 1 for i, nm in enumerate(old_exts)}
    need = [nm for nm in want if nm not in idx]
    for nm in need:
        idx[nm] = len(old_exts) + 1 + need.index(nm)

    # refuse double injection: any existing fixup at a site offset.
    # SKIP the stem (idempotent no-op) - do NOT abort the run: a whole-
    # run exit here killed the boot's own fp window at the first
    # already-hinted stem (H00004ED) and left the PUBDEF/C0W steps
    # unrun (110).  A stem whose sites carry pre-existing byte-perfect
    # hint-form fixups (prior window run, or source-rendered rows) is
    # already complete.
    m = obj_gate.parse_obj(path)
    site_rels = {s["soff"] - cell_start for s in sites}
    for fx in m.fixups.get(1, []):
        if fx[0] in site_rels:
            print(f"{os.path.basename(path)}: fixup already at "
                  f"{fx[0]:#x} - stem already hinted, skipped")
            return 0
    # TASM fixup datums are linker-owned placeholder bytes (the st3
    # `CALL FAR PTR <import>` operand renders 00 00 00 00 until TLINK
    # fills it), never iso content.  The 087 generator law records each
    # FP site as the iso span up to the NEXT alg3 row, and such a span
    # may end inside a TASM datum (boot-#11 abort: H39038EF soff 0x37b4
    # len 4 ends on the GETDEVICECAPS far-call operand's first masked
    # byte - iso ff, OBJ 00 BY MEASUREMENT; the esc row itself is the
    # 054 decode law's 2 B `90 9b` and the .ASM row is CORRECT).  The
    # byte-verify therefore skips datum bytes and still enforces every
    # unmasked byte of the span.
    tasm_masked = {fx[0] + j for fx in m.fixups.get(1, [])
                   for j in range(fx[1])}

    # TASM splits LEDATA at ~1 KB BYTE boundaries that can fall INSIDE
    # an FP row (boot-#11 scratch: U00004A9 soff 0x3e3 - byte 0x3e3 is
    # LEDATA-1's LAST byte, the row's 2nd datum byte opens LEDATA-2).
    # A FIXUPP datum must lie wholly inside its hosting data record,
    # so re-chunk: pull the needed head bytes of the NEXT LEDATA across
    # the split (records are (seg, off, data) writes; TLINK merges them
    # into the same segment image regardless of chunking - the byte
    # stream and every record START are unchanged, so the 0x400 mpo
    # encode cap below still holds).
    #
    # THE REBASE LAW (ticket UnlockSeg31, readout 010, boot-34 evidence):
    # the dataoff advance below silently re-bases every FIXUPP subrecord
    # that annotates the re-chunked LEDATA - TASM anchored their mpos at
    # the OLD dataoff, so after the advance TLINK applies each `pull`
    # bytes late.  Measured: U00004A9's 3 CALL FAR PTR @Op21_149a rows
    # (LEDATA-2 mpos 0x073/0x09d/0x0b6, base moved 0x3e4 -> 0x3e7)
    # rendered at seg 0x45a/0x484/0x49d with garbage targets -
    # the standing W-10c +0x457 fixdiff debt (UNLOCK 41/43).  The rebase
    # walk mirrors obj_gate.parse_obj's FIXUPP law byte for byte, runs
    # BEFORE any sidecar subrecord is inserted (every FIXUPP record
    # following the pulled LEDATA at this point is TASM's own).
    for s in sites:
        cellrel = s["soff"] - cell_start
        k = 0
        while k < len(recs):
            if recs[k][0] == REC_LEDATA:
                body = recs[k][1]
                if body[0] == 1 and \
                        int.from_bytes(body[1:3], "little") <= cellrel < \
                        int.from_bytes(body[1:3], "little") + len(body) - 3:
                    break
            k += 1
        else:
            continue          # "outside every LEDATA" - the site pass
                              # below raises with its own message
        body = recs[k][1]
        off = int.from_bytes(body[1:3], "little")
        if cellrel + len(s["bytes"]) <= off + len(body) - 3:
            continue          # wholly hosted
        pull = cellrel + len(s["bytes"]) - (off + len(body) - 3)
        nk = k + 1
        while nk < len(recs) and recs[nk][0] != REC_LEDATA:
            nk += 1
        assert nk < len(recs), \
            f"{path}: site {s['soff']:#06x} crosses the last LEDATA"
        nbody = recs[nk][1]
        noff = int.from_bytes(nbody[1:3], "little")
        assert nbody[0] == 1 and noff == off + len(body) - 3, \
            f"{path}: LEDATA gap before site {s['soff']:#06x}"
        recs[k][1] = body[:3] + body[3:] + nbody[3:3 + pull]
        rest = nbody[3 + pull:]
        # (old_base, new_base) in seg coordinates: subrecords anchored at
        # old_base shift by -(new_base - old_base); the `del` case re-hosts
        # the vanished LEDATA's fixups on the pulled record itself.
        old_base, new_base = noff, noff + pull
        if rest:
            recs[nk][1] = (bytes([nbody[0]])
                           + struct.pack("<H", noff + pull) + rest)
        else:
            del recs[nk]
            old_base, new_base = noff, off
        delta = new_base - old_base
        j = (nk + 1) if rest else (k + 1)
        while j < len(recs) and recs[j][0] == REC_FIXUPP:
            b = bytearray(recs[j][1])
            p = 0
            while p < len(b):
                b0 = b[p]
                if not (b0 & 0x80):
                    p += 1
                    continue
                assert p + 3 <= len(b), \
                    f"{path}: truncated FIXUPP subrecord in rebase walk"
                p0 = p
                mpo = ((b0 & 3) << 8) | b[p + 1]
                fd = b[p + 2]
                F, frame = (fd >> 7) & 1, (fd >> 4) & 7
                T, targ = (fd >> 3) & 1, fd & 7
                p += 3
                if F:
                    if frame == 3:
                        p += 2
                    elif frame not in (4, 5):
                        _d, p = rd_idx(b, p)
                if T == 0:
                    _d, p = rd_idx(b, p)
                elif (targ & 3) == 3:
                    p += 2
                else:
                    _d, p = rd_idx(b, p)
                new = mpo - delta
                assert 0 <= new < 0x400, \
                    (f"{path}: rebased mpo {new:#x} out of the 10-bit "
                     f"encode (old {mpo:#x}, delta {delta:+d})")
                b[p0] = (b[p0] & 0xFC) | ((new >> 8) & 3)
                b[p0 + 1] = new & 0xFF
            recs[j][1] = bytes(b)
            j += 1

    ledatas = [k for k, (t, _) in enumerate(recs) if t == REC_LEDATA]
    assert ledatas, f"{path}: no LEDATA"
    by_rec = {k: [] for k in ledatas}
    for s in sites:
        cellrel = s["soff"] - cell_start
        host = [k for k in ledatas
                if recs[k][1][0] == 1]  # seg idx 1 (single-segment cells)
        placed = False
        for k in ledatas:
            body = recs[k][1]
            segidx = body[0]
            assert segidx == 1, f"{path}: unexpected LEDATA seg {segidx}"
            off = struct.unpack("<H", body[1:3])[0]
            dat = body[3:]
            if off <= cellrel < off + len(dat):
                mpo = cellrel - off
                assert mpo < 0x400, f"{path}: mpo {mpo:#x} >= 0x400"
                img_expect = bytes(s["bytes"])
                for j, want in enumerate(img_expect):
                    if cellrel + j in tasm_masked:
                        continue
                    assert dat[mpo + j] == want, \
                        (f"{path}: LEDATA bytes at {cellrel + j:#x} != "
                         f"manifest iso bytes (obj {dat[mpo + j]:#04x} "
                         f"iso {want:#04x}, FP site {cellrel:#x})")
                by_rec[k].append((mpo, s))
                placed = True
                break
        assert placed, (f"{path}: site {s['soff']:#06x} outside every "
                        f"LEDATA")

    # 2 first (indices computed against the UNshifted record list):
    # FIXUPP records right after their LEDATA - walk backwards so the
    # insertion offsets stay valid.
    for k in sorted(by_rec, reverse=True):
        subs = bytearray()
        for mpo, s in sorted(by_rec[k]):
            assert len(s["bytes"]) >= 2, "span-2 loc needs >=2 row bytes"
            subs += bytes([0xC4 | ((mpo >> 8) & 3), mpo & 0xFF, 0x46])
            subs += omf_idx(idx[_prov(s["sym"])])
        if subs:
            recs[k + 1:k + 1] = [[REC_FIXUPP, bytes(subs)]]

    # 1 then (one uniform shift): EXTDEF record before the first
    # LEDATA - only genuinely new names (067 review: inserting before
    # the FIXUPP pass shifted every k+1 one slot early).
    if need:
        insert_pos = min(ledatas)
        recs[insert_pos:insert_pos] = [name_rec(need)]

    out = emit_records(recs)
    open(path, "wb").write(out)

    # 4. self-check via the repo parser
    m2 = obj_gate.parse_obj(path)
    got = {fx[0]: fx for fx in m2.fixups.get(1, [])}
    ok = 0
    for s in sites:
        cellrel = s["soff"] - cell_start
        fx = got.get(cellrel)
        assert fx is not None, (f"{path}: self-check miss at "
                                f"{cellrel:#x}")
        assert fx[1] == 2 and fx[2] == "ext" and \
            m2.extdefs[fx[3] - 1] == _prov(s["sym"]), (f"{path}: "
                                                       f"self-check tuple {fx}")
        ok += 1
    per = {}
    for s in sites:
        nm = _prov(s["sym"])
        per[nm] = per.get(nm, 0) + 1
    print(f"{os.path.basename(path)}: injected {ok}/{len(sites)} FP "
          f"sidecars, EXTDEF +{len(need)} {sorted(per, key=per.get)}, "
          f"{len(out)} B (was {len(data)})")
    return ok


# ---------------------------------------------------------- probe selftest
def _selftest():
    """Byte-verify the emitter against the 054 sec 4 probe template.

    Synthesizes the toy probe OBJ (THEADR/LNAMES/SEGDEF/EXTDEF/LEDATA(
    off=0x0b00, 40 iso bytes)/MODEND - NO FIXUPP), runs inject() on it
    with the idx82 site (soff 0x0b1f, `9b d9 e5`, sym @Op5_0000$qnv),
    then asserts the raw records: FIXUPP == `9c 05 00 c4 1f 46 01 d6`,
    LEDATA == `a0 2c 00 01 00 0b 00` + iso [0x0b00,0x0b28) + chk, and
    the derived NE tuple == `05 07 1f 0b 05 00 00 00` (iso idx82).
    The toy EXTDEF carries the provider name (FIDRQQ - the t1=5
    esc-class home, readout 084) so the template's datum 01 is the
    resolved index; the sym->provider mapping rides the real path.
    """
    import tempfile
    iso = obj_gate.ne_segment("iso_extract/HH16.EXE", 1)[0][0x0b00:0x0b28]
    assert len(iso) == 40 and iso[0x1f:0x22] == bytes([0x9b, 0xd9, 0xe5]), \
        "iso seg-1 probe window drifted (054 sec 4 site lost)"
    toy = [[0x80, bytes([len("sidecar-selftest")]) + b"sidecar-selftest"],
           [0x96, bytes([6]) + b"SEG01C" + bytes([4]) + b"CODE"],
           # SEGDEF: acbp 0x48 = WORD align(2) + PUBLIC combine(2), len 0xb28
           [0x98, bytes([0x48]) + struct.pack("<H", 0x0b28) + bytes([1, 2, 1])],
           name_rec(["FIDRQQ"]),
           # the 054 probe convention: LEDATA off = 0x0b00, cell_start = 0
           # (so mpo = soff - LEDATA off = 0x1f, the template's own math)
           [0xA0, bytes([1]) + struct.pack("<H", 0x0b00) + iso],
           [0x8A, b"\xc0"]]
    man = {"stems": {"PROBE": {
        "side": "H", "binary": "iso_extract/HH16.EXE", "ordinal": 1,
        "cell": "09F7D0A", "cell_start": 0, "cell_end": 0x0b28,
        "sites": [{"soff": 0x0b1f, "t1": 5, "sym": "@Op5_0000$qnv",
                   "len": 3, "bytes": [0x9b, 0xd9, 0xe5],
                   "ne": "05 07 1f 0b 05 00 00 00"}]}}}
    with tempfile.TemporaryDirectory() as td:
        path = os.path.join(td, "PROBE.OBJ")
        open(path, "wb").write(emit_records(toy))
        inject(path, "PROBE", man)
        recs = parse_records(open(path, "rb").read())

    def raw(tr):
        return (bytes([tr[0]]) + struct.pack("<H", len(tr[1]) + 1) + tr[1]
                + bytes([(-sum(tr[1])) & 0xFF]))

    want_fx = bytes.fromhex("9c0500c41f4601d6")
    # 054 sec-4 dump `a0 2c 00 01 00 0b 00` reads [type][len][segidx][off
    # 0x0b00 LE]; its 7th byte is data[0] = iso[0x0b00] = 0x4a MEASURED
    # (stem row 0x0af6) - the readout's trailing 00 was a transcription
    # artifact; the byte-law is header + 40 iso bytes + chk.
    want_ld = bytes.fromhex("a02c0001") + bytes.fromhex("000b") + iso
    want_ld += bytes([(-sum(want_ld[3:])) & 0xFF])
    fx = [r for r in recs if r[0] == REC_FIXUPP]
    ld = [r for r in recs if r[0] == REC_LEDATA]
    assert len(fx) == 1 and len(ld) == 1, "record shape drifted"
    assert raw(fx[0]) == want_fx, \
        f"FIXUPP {raw(fx[0]).hex(' ')} != probe {want_fx.hex(' ')}"
    assert raw(ld[0]) == want_ld, \
        f"LEDATA head {raw(ld[0])[:7].hex(' ')} != probe template"
    ed = [r for r in recs if r[0] == REC_EXTDEF]
    assert extdef_names(ed[0][1]) == ["FIDRQQ"], "provider-name law drifted"
    ne = f"05 07 {0x0b1f & 0xFF:02x} {0x0b1f >> 8:02x} 05 00 00 00"
    assert ne == man["stems"]["PROBE"]["sites"][0]["ne"], "NE tuple drifted"

    # 091: the absolute PUBDEF byte law - per-name subrecords must equal
    # the S1FPINI2.OBJ records (MAIN16's boot-5b clean landing) and the
    # frame-0 address encoding must reproduce the iso t1 per name.
    s1fpr = {b"FISRQQ": bytes.fromhex("06464953525151320600"),
             b"FICRQQ": bytes.fromhex("06464943525151320e00"),
             b"FIERQQ": bytes.fromhex("06464945525151321600"),
             b"FIDRQQ": bytes.fromhex("06464944525151325c00"),
             b"FIWRQQ": bytes.fromhex("064649575251513da200")}
    order = [FP_PROVIDER[n] for n in sorted(FP_PROVIDER)]
    pb = abs_pubdef_body(order)
    assert pb[:4] == b"\x00\x00\x00\x00", "PUBDEF header drifted"
    p = 4
    for nm in order:
        n = pb[p]
        sub = pb[p:p + 1 + n + 3]
        assert sub[1:1 + n] == nm.encode(), f"PUBDEF name drift at {nm}"
        assert sub == s1fpr[nm.encode()], \
            f"PUBDEF {nm}: {sub.hex(' ')} != S1FPINI2 {s1fpr[nm.encode()].hex(' ')}"
        addr = struct.unpack_from("<H", sub, 1 + n)[0]
        assert sub[1 + n + 2] == 0, "PUBDEF type idx drift"
        assert addr == FP_ABS[nm], "PUBDEF address drift"
        ta = ((addr >> 11) & 7) + 2
        want_ta = [k for k, v in FP_PROVIDER.items() if v == nm][0]
        assert ta == want_ta, f"{nm}: tA {ta} != iso t1 {want_ta}"
        p += 1 + n + 3
    print(f"SELFTEST PASS: FIXUPP {raw(fx[0]).hex(' ')} == probe template; "
          f"LEDATA {raw(ld[0])[:7].hex(' ')}.. == template; NE {ne} == "
          f"iso idx82; PUBDEF {len(pb)} B == S1FPINI2 form, tA map "
          + ", ".join(f"{n}->{((FP_ABS[n] >> 11) & 7) + 2}" for n in order))

    # 095 task b: the FPSEG suppression - toy C0W shape (_TEXT 40 B +
    # _FPSEG 4 B + __FPVector PUBDEF) -> suppress -> _FPSEG zero-len,
    # LEDATA + PUBDEF gone, _TEXT untouched.
    with tempfile.TemporaryDirectory() as td:
        path = os.path.join(td, "C0W.OBJ")
        toy_c0w = [
            [0x80, bytes([3]) + b"C0W"],
            [0x96, bytes([5]) + b"_TEXT" + bytes([4]) + b"CODE"
             + bytes([6]) + b"_FPSEG" + bytes([4]) + b"DATA"],
            [0x98, bytes([0x48]) + struct.pack("<H", 40) + bytes([1, 2, 1])],
            [0x98, bytes([0x48]) + struct.pack("<H", 4) + bytes([3, 4, 1])],
            [0xA0, bytes([1]) + struct.pack("<H", 0) + bytes(40)],
            [0xA0, bytes([2]) + struct.pack("<H", 0) + bytes(4)],
            [0x90, bytes([0, 2, 10]) + b"__FPVector"
             + struct.pack("<H", 0) + b"\x00"],
            [0x8A, b"\xc0"]]
        open(path, "wb").write(emit_records(toy_c0w))
        assert suppress_fpseg(path)
        rs2 = parse_records(open(path, "rb").read())
        leds2 = [r for r in rs2 if r[0] == REC_LEDATA]
        pubs2 = [r for r in rs2 if r[0] == 0x90]
        segs2 = [r for r in rs2 if r[0] in (0x98, 0x99)]
        assert len(leds2) == 1 and leds2[0][1][0] == 1, "_TEXT LEDATA hit"
        assert not pubs2, "__FPVector PUBDEF survived selftest"
        assert struct.unpack_from("<H", segs2[1][1], 1)[0] == 0, \
            "_FPSEG SEGDEF len not zeroed"
        m3 = obj_gate.parse_obj(path)
        fp3 = [k for k, v in m3.segdefs.items() if v["name"] == "_FPSEG"]
        assert fp3 and m3.segdefs[fp3[0]]["len"] == 0, "parse self-check"
        print("SELFTEST PASS: FPSEG suppressed (SEGDEF len 0, LEDATA -1, "
              "PUBDEF -1, _TEXT 40 B intact)")

    # boot-#11: the TASM-datum mask law.  A site span ending INSIDE a
    # TASM far-call datum (the H39038EF soff 0x37b4 shape: FP row `90
    # 9b` + the CALL's masked operand byte) must verify on its
    # unmasked bytes only, while a drift on an UNmasked span byte must
    # still abort.  The toy far FIXUPP `8c 21 56 01` = loc 3 (span 4,
    # the LOC_SPAN far class measured on H39038EF.OBJ's (0x427,4,ext)
    # GETDEVICECAPS datum) at LEDATA mpo 0x21 -> EXTDEF 1 (FIDRQQ).
    led_dat = bytearray(iso)
    led_dat[0x21] = 0x00            # the linker-owned placeholder byte
    toy_far = [
        [0x80, bytes([len("sidecar-selftest")]) + b"sidecar-selftest"],
        [0x96, bytes([6]) + b"SEG01C" + bytes([4]) + b"CODE"],
        [0x98, bytes([0x48]) + struct.pack("<H", 0x0b28) + bytes([1, 2, 1])],
        name_rec(["FIDRQQ"]),
        [0xA0, bytes([1]) + struct.pack("<H", 0x0b00) + bytes(led_dat)],
        [REC_FIXUPP, bytes([0x8C, 0x21, 0x56, 0x01])],
        [0x8A, b"\xc0"]]
    with tempfile.TemporaryDirectory() as td:
        path = os.path.join(td, "FARMASK.OBJ")
        open(path, "wb").write(emit_records(toy_far))
        inject(path, "PROBE", man)
        m4 = obj_gate.parse_obj(path)
        f4 = sorted(m4.fixups.get(1, []))
        assert f4 == [(0xb1f, 2, "ext", 1), (0xb21, 4, "ext", 1)], \
            f"mask selftest fixups {f4}"
        recs4 = parse_records(open(path, "rb").read())
        ld4 = [r for r in recs4 if r[0] == REC_LEDATA][0]
        assert ld4[1][3:] == bytes(led_dat), "LEDATA data drifted"
    bad_dat = bytearray(iso)
    bad_dat[0x20] = 0x00            # UNmasked span byte (iso 0xd9)
    toy_bad = [r for r in toy_far]
    toy_bad[4] = [0xA0, bytes([1]) + struct.pack("<H", 0x0b00)
                  + bytes(bad_dat)]
    with tempfile.TemporaryDirectory() as td:
        path = os.path.join(td, "FARBAD.OBJ")
        open(path, "wb").write(emit_records(toy_bad))
        try:
            inject(path, "PROBE", man)
            raise SystemExit("selftest: unmasked span drift NOT caught")
        except AssertionError as e:
            assert "LEDATA bytes at 0xb20" in str(e), str(e)
    print("SELFTEST PASS: TASM-datum mask law (span across the far-call "
          "datum verifies on unmasked bytes; unmasked 0xb20 drift aborts)")

    # boot-#11: the LEDATA re-chunk law.  A site datum straddling
    # TASM's ~1 KB record split (the U00004A9 soff 0x3e3 shape) must be
    # wholly re-hosted by pulling head bytes of the next LEDATA across
    # the split: byte stream preserved, offsets contiguous, fixup
    # loc < 0x400, and the NE-visible segment image unchanged.
    man2 = {"stems": {"SPLIT": {
        "side": "H", "binary": "iso_extract/HH16.EXE", "ordinal": 1,
        "cell": "09F7D0A", "cell_start": 0, "cell_end": 0x0b28,
        "sites": [{"soff": 0x0b13, "t1": 5, "sym": "@Op5_0000$qnv",
                   "len": 3, "bytes": list(iso[0x13:0x16]),
                   "ne": "05 07 13 0b 05 00 00 00"}]}}}
    toy_split = [
        [0x80, bytes([len("sidecar-selftest")]) + b"sidecar-selftest"],
        [0x96, bytes([6]) + b"SEG01C" + bytes([4]) + b"CODE"],
        [0x98, bytes([0x48]) + struct.pack("<H", 0x0b28) + bytes([1, 2, 1])],
        name_rec(["FIDRQQ"]),
        [0xA0, bytes([1]) + struct.pack("<H", 0x0b00) + iso[:0x14]],
        [0xA0, bytes([1]) + struct.pack("<H", 0x0b14) + iso[0x14:]],
        [0x8A, b"\xc0"]]
    with tempfile.TemporaryDirectory() as td:
        path = os.path.join(td, "CHUNK.OBJ")
        open(path, "wb").write(emit_records(toy_split))
        inject(path, "SPLIT", man2)
        m5 = obj_gate.parse_obj(path)
        f5 = sorted(m5.fixups.get(1, []))
        assert f5 == [(0xb13, 2, "ext", 1)], f"rechunk selftest fixups {f5}"
        recs5 = parse_records(open(path, "rb").read())
        leds5 = [r for r in recs5 if r[0] == REC_LEDATA]
        assert len(leds5) == 2, "rechunk record count drifted"
        offs = [int.from_bytes(r[1][1:3], "little") for r in leds5]
        assert offs == [0x0b00, 0x0b16], f"rechunk offsets {offs}"
        img5 = b"".join(r[1][3:] for r in leds5)
        assert img5 == iso, "rechunk byte stream drifted"
    print("SELFTEST PASS: LEDATA re-chunk law (datum straddling the "
          "record split re-hosted whole; byte stream + image intact)")


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ",
                    help="staged OBJ dir (READ-WRITE at CEO-call time)")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "fp_sites.json"))
    ap.add_argument("--stem", action="append", default=[],
                    help="stem name(s) to process (default: all in "
                         "the manifest)")
    ap.add_argument("--selftest", action="store_true",
                    help="synthesize the 054 sec-4 probe OBJ and "
                         "byte-verify the emitted sidecar against the "
                         "template (run from the repo root)")
    a = ap.parse_args()
    if a.selftest:
        _selftest()
        return
    man = json.load(open(a.manifest))
    stems = a.stem or sorted(man["stems"])
    total = 0
    for stem in stems:
        p = os.path.join(a.work, f"{stem}.OBJ")
        if not os.path.exists(p):
            sys.exit(f"missing staged OBJ: {p} (TASM the stems first)")
        total += inject(p, stem, man)
    print(f"total: {total} sidecar FIXUPPs across {len(stems)} OBJs")
    for stem in FP_PUBDEF_STEMS:
        p = os.path.join(a.work, f"{stem}.OBJ")
        if not os.path.exists(p):
            sys.exit(f"missing staged provider OBJ: {p} (TASM first)")
        inject_abs_pubdef(p)
    for stem in FPSEG_STRIP_STEMS:
        p = os.path.join(a.work, f"{stem}.OBJ")
        if not os.path.exists(p):
            sys.exit(f"missing staged OBJ: {p} (BCC the C0W first)")
        suppress_fpseg(p)


if __name__ == "__main__":
    main()
