#!/usr/bin/env python3
"""obj_gate.py — OMF-truth gate: TASM-emitted OBJ bytes vs the NE target.

THE LAW (2026-10-22, ticket 001-r1-task-ord56-tasm-truth): the python
instruction-encoder emulator is DEAD. TASM's encoder legally chooses
forms the emulator did not model (push imm16 -> 6a short form, modrm
variants, ...), so emulator-pass meant nothing. A cell is "gated 0"
only when its TASM-emitted OBJ bytes equal the target slice byte-for-
byte outside emitted-FIXUPP patch sites (TLINK rewrites those operands
at link time; every other byte is linker-deterministic).

Two modes:

  OBJ mode — post-boot truth (run on the VM's OBJ dir after a boot):
      obj_gate.py --target iso_extract/MAIN16.DLL --ordinal 56 \
          --segname SEG56C OBJ/T0000E8.OBJ OBJ/T00E8A2D.OBJ \
          OBJ/TA2DE8.OBJ OBJ/TAE8C38.OBJ
    OMF-parses each OBJ in RSP/link order, lays the named segment's
    module images end-to-end with the TLINK alignment law (WORD segdef
    pads to even first, BYTE does not), and byte-compares the chain
    against the target NE segment file image. Emitted-fixup operand
    bytes are wildcards; everything else must match. Reports per-cell
    drift runs. GATED 0 = chain length == target length AND zero
    unmasked drift.

  ASM mode — pre-boot prediction for DB-verbatim cells only:
      obj_gate.py --target iso_extract/MAIN16.DLL --ordinal 56 \
          --asm decomp/skel27/T00E8A2D.ASM=0x00e8-0x0a2d
    Statically evaluates the authored cell and compares vs the target
    slice. Recognized constructs ONLY: comments, blank lines, .286,
    X SEGMENT/ENDS, X GROUP Y, EXTRN, PUBLIC, ASSUME, END,
    NAME: label lines, NAME LABEL BYTE|WORD, DB hex/decimal operand
    lists (0FFh literal law) with N dup(v) runs, and exactly TWO
    mnemonics: `call FAR PTR @ext` -> 9a + 4 masked operand bytes
    (the form T0000E8 boot-proved byte-exact 2026-10-22), and
    `DW SEG|OFFSET name` -> 2 masked operand bytes (the fixup-
    operand data form for the debt conversions; the emitted OMF loc
    class — SEG=loc2 BASE / OFFSET=loc1 — is asserted against the NE
    census at the next boot), and `DD name` / `DD FAR PTR name` ->
    4 masked operand bytes (loc=3 POINTER — the fixpar-2026-10-23
    record law: measured on the cand's own EXIT.OBJ link, TLINK
    overwrites the LEDATA at a loc=3 site with ff ff 00 00, so the
    image law holds regardless of the cell's emitted bytes; the OMF
    loc class is asserted against the NE census at the next boot,
    same convention as the DW forms). Any other mnemonic is a GATE
    ERROR — convert it to DB or justify a new allowlist entry with
    boot evidence.

  Symbol grammar (2026-10-22, ticket 004-task-grammar-debt): labels,
    EXTRN and PUBLIC operands accept Borland-mangled names — [@$?]
    plus word chars (e.g. @Op55_3cb6$qnv, @MenuEntryInit1$qnvt1t1).
    EXTRN items must be NAME:FAR|NEAR|ABS; PUBLIC names must be
    labels defined in the cell (undefined public, duplicate public,
    or duplicate label = GATE ERROR). PUBLICs named
    @Op<seg>_<off>$... are PINNED: <seg> must equal --ordinal AND
    (range lo + label offset) must equal <off> — the wiring law for
    the far-fixup targets; a violation prints PINNING FAIL and is
    NOT GATED.

  s2b spellings (2026-10-24, probe s2b boot-3 EMITTABLE, ticket
    002-s2bconv): `MOV WORD PTR ES:[BX+d], SEG name` -> 26 c7 47 d +
    2 masked operand bytes, and `PUSH SEG name` -> 68 + 2 masked
    operand bytes. Boot evidence: all six probe cells TASM-assembled
    (boot 1, no FAIL rows); boot 3 rendered NE `02 04` alg0 add=1
    img `00 00` KEPT = the iso S2B form (base16 fd56 extidx; E5
    grpdef control DGROUP same class). The base16-from-CODE-position
    law (session-39) is the form guard: both spellings are code-
    position instruction immediates. The emitted OMF loc class
    (loc=2 BASE) is asserted against the NE census at the next boot,
    same convention as the DW/DD forms. The SEG target name must be
    an EXTRN of the cell or a label defined in it (undefined SEG
    target = GATE ERROR).

OMF laws used (validated against the 18:22 boot T0000E8.OBJ by direct
decode, and its TLINK output vs target, 2026-10-22):
  - record walk: advance = 3 + len; len includes the trailing checksum.
  - LEDATA (0xA0): [seg BYTE][off WORD][data]. Borland iterated data is
    record 0xA2 with blocks [rep:2][cnt:2]; cnt>0 -> cnt nested blocks,
    cnt==0 -> leaf [n:1][n bytes] emitted rep times (decoded from the
    18:22 boot: `12 dup(000h)` -> 0c 00 01 00 01 00 00 00 01 00 -> 12
    zero bytes, zero residue; residue != 0 fails the gate loudly).
  - FIXUPP (0x9C) subrecord: b0 bit7=1 fixup (bit7=0 -> THREAD def,
    noted loudly; not observed in Borland output); loc = (b0>>2)&0xF
    (span {0:1,1:2,2:2,3:4,4:1,5:4}); mpo byte (b0 bits1-0 = mpo bits
    9-8); fixdata: F=bit7 frame=bits6-4 T=bit3 targ=bits2-0; frame
    datum: 2 B if frame==3, 0 B if frame in {4,5}, else 1 B; target:
    Borland law (validated on the 18:22 boot, fixdata 0x56) = 1-B datum
    = segment/group/extdef INDEX by targ&3 for T==0; standard 1-B for
    T==1 with targ&3<3, 2 B for targ&3==3. Validated end-to-end:
    T0000E8 `cc 10 56 01` = st3 @0x10 -> ext1, and T00E8A2D
    `cc 10 56 0e` = st3 @0x10 -> ext14 @Op55_3cdd$qnv — both matching
    the source call lines and the target NE fixup records exactly.

  x87 FP-hint spelling (2026-10-27, lane FPx87Carrier, readout 054,
    org run 20261027-1100): `FP <sym> <DB-bytes>` = the BCC FP-patch-
    hint carrier row.  The image bytes are DB-verbatim (UNMASKED - the
    hint is on-wait: TLINK emits the record but leaves the image bytes
    untouched; the MAIN16 123-hint boot measured 0 image mismatches).
    The sidecar FIXUPP is NOT assembled by TASM: the host-side sidecar
    injector writes one subrecord per FP row into the staged OBJ -
    b0 = 0xC4 | (row_offset >> 8), mpo = row_offset & 0xff, fd = 0x46,
    1-B EXTDEF datum = the EXTDEF index of <sym> (the s1fp_census.py
    L=1/fd=0x46 class, session-25 PROBEFP.OBJ <-> PROBE.DLL ord-3
    boot proof).  TLINK renders it as NE `f1=05 f2=07` alg3+additive,
    sited at the row offset, tgtA = the ordinal carrying <sym>'s
    resolution, tgtB = 0.  <sym> must be an EXTRN or a cell label
    (undefined FP target = GATE ERROR); the mint surface = the seg-N
    offset-0 publics @Op2..6_0000 (052 §3.3/§3.4).  parse_obj already
    decodes the 0xC4-class sidecars natively (loc field 1 -> span 2,
    EXTDEF target datum).

  FP-row TASM survival (2026-10-27, lane FPInject, readout 062): TASM
    4.1 has NO FP row form - `FP <sym> <bytes>` measures `Illegal
    instruction` (dosbox /tmp probe), and a `+`-concatenated macro file
    assembles as SEPARATE modules (macro not visible).  The carrier
    rows therefore ride as invocations of an `FP` MACRO defined once at
    the top of each stem (TASM 4.1 splits macro arguments at commas AND
    at the whitespace between <sym> and the byte list - measured; the
    body is plain DB, so the row assembles to exactly the iso bytes
    with no fixup).  eval_asm skips the whole `FP MACRO ... ENDM`
    definition block (in_macro; LNAMES measured corrupted when the
    lines ride inside `IF 0` blocks instead - TASM registered two
    spurious names shifting SEGDEF name/class) and parses the
    invocations: fprefs offset = row start = the sidecar mpo anchor,
    bytes = the iso bytes exactly once, mask 0.  A site whose run
    straddles a label line splits: FP row (bytes up to the label) +
    label + plain DB row (the rest); the sidecar still anchors at the
    FP row start.
"""
import argparse
import re
import struct
import sys

LOC_SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 1, 5: 4}


def _rd_idx(c, p):
    """THE 2-BYTE OMF INDEX LAW (fix wave 2.5): a 1-byte index datum is
    the 2-byte [0x80|hi, lo] form iff >= 0x80.  Returns (value, next)."""
    x = c[p]
    if x & 0x80:
        return ((x & 0x7F) << 8) | c[p + 1], p + 2
    return x, p + 1


def omf_idx(i):
    """Encode one OMF index datum (the 2-byte form iff >= 0x80)."""
    assert 0 <= i <= 0x3FFF, f"OMF index {i:#x} > 14 bits"
    return bytes([i]) if i < 0x80 else bytes([(i >> 8) | 0x80, i & 0xFF])


class GateError(Exception):
    pass


# ------------------------------------------------------------------ OMF

def omf_records(d, path):
    recs, i = [], 0
    while i < len(d):
        if i + 3 > len(d):
            raise GateError(f"{path}: truncated record header at 0x{i:x}")
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if ln < 1 or i + 3 + ln > len(d):
            raise GateError(f"{path}: bad length 0x{ln:x} for record "
                            f"0x{t:02x} at 0x{i:x}")
        recs.append((t, d[i + 3:i + 3 + ln - 1]))  # checksum inside len
        i += 3 + ln
    return recs


def expand_lidata(buf, path):
    """Borland 0xA2 iterated data: blocks [rep:2][cnt:2]; cnt>0 -> cnt
    nested blocks (concatenated, then repeated), cnt==0 -> leaf [n:1]
    [n bytes] emitted rep times. Residue must be zero (loud failure)."""
    def block(p, end, depth):
        if p + 4 > end:
            raise GateError(f"{path}: truncated LIDATA block at {p}")
        rep, cnt = struct.unpack_from("<HH", buf, p)
        p += 4
        if depth > 16:
            raise GateError(f"{path}: LIDATA nesting > 16")
        piece = bytearray()
        for _ in range(cnt):
            p, sub = block(p, end, depth + 1)
            piece += sub
        if cnt == 0:
            if p + 1 > end:
                raise GateError(f"{path}: truncated LIDATA leaf")
            n = buf[p]
            p += 1
            if p + n > end:
                raise GateError(f"{path}: LIDATA leaf overrun")
            piece += buf[p:p + n]
            p += n
        return p, bytes(piece) * rep

    out, p = bytearray(), 0
    while p < len(buf):
        p, emitted = block(p, len(buf), 0)
        out += emitted
    return bytes(out)


class Module:
    """One OMF object module: SEG56C-style named-segment images, fixup
    sites, publics, extdefs."""

    def __init__(self, path):
        self.path = path
        self.names = [""]            # LNAMES; index from 1
        self.segdefs = {}            # omf seg idx -> dict(name, len, align)
        self.images = {}             # omf seg idx -> bytearray
        self.holes = {}              # omf seg idx -> list of gap runs
        self.fixups = {}             # omf seg idx -> [(mpo_abs, span)]
        self.pubs = []               # (segname, off, name)
        self.extdefs = []
        self.notes = []

    def seg(self, name):
        for idx, sd in self.segdefs.items():
            if sd["name"] == name:
                return idx
        return None


def parse_obj(path):
    m = Module(path)
    last = None  # (seg idx, rec off, rec len) of most recent data record
    for t, c in omf_records(open(path, "rb").read(), path):
        if t == 0x96:  # LNAMES
            p = 0
            while p < len(c):
                nl = c[p]
                p += 1
                m.names.append(c[p:p + nl].decode("latin1"))
                p += nl
        elif t in (0x98, 0x99):  # SEGDEF (16-bit)
            acbp = c[0]
            slen = struct.unpack_from("<H", c, 1)[0]
            idx = len(m.segdefs) + 1
            m.segdefs[idx] = {
                "name": m.names[c[3]] if c[3] < len(m.names) else f"?n{c[3]}",
                "class": m.names[c[4]] if c[4] < len(m.names) else f"?n{c[4]}",
                "len": slen,
                "align": (acbp >> 5) & 7,   # 1=BYTE 2=WORD (TLINK pad law)
                "combine": (acbp >> 2) & 7,
            }
        elif t == 0x8C:  # EXTDEF
            p = 0
            while p < len(c):
                nl = c[p]
                p += 1
                m.extdefs.append(c[p:p + nl].decode("latin1"))
                p += nl + 1
        elif t in (0x90, 0x91):  # PUBDEF
            p = 0
            p += 1  # group idx
            seg = c[p]
            p += 1
            if seg == 0:
                p += 2  # frame
            while p + 1 < len(c):
                nl = c[p]
                p += 1
                nm = c[p:p + nl].decode("latin1")
                p += nl
                off = struct.unpack_from("<H", c, p)[0]
                p += 2  # off WORD
                # type index: OMF index encoding - 1 byte (<0x80) or
                # 2 bytes (high bit set on the first). Was a flat +3/+4
                # step that only survived TASM's single-entry records.
                if p < len(c) and c[p] & 0x80:
                    p += 2
                else:
                    p += 1
                sname = m.segdefs.get(seg, {}).get("name", f"?s{seg}")
                m.pubs.append((sname, off, nm))
        elif t in (0xA0, 0xA2):  # LEDATA / Borland LIDATA
            seg = c[0]
            off = struct.unpack_from("<H", c, 1)[0]
            data = expand_lidata(c[3:], path) if t == 0xA2 else bytes(c[3:])
            img = m.images.setdefault(seg, bytearray())
            if off > len(img):
                m.holes.setdefault(seg, []).append((len(img), off))
                img.extend(b"\x00" * (off - len(img)))
            end = off + len(data)
            if end > len(img):
                img.extend(b"\x00" * (end - len(img)))
            img[off:end] = data
            last = (seg, off, len(data))
        elif t == 0x9C:  # FIXUPP — see module docstring law
            p = 0
            while p < len(c):
                b0 = c[p]
                if not (b0 & 0x80):
                    # THREAD definition — never observed in Borland TASM
                    # output; noted loudly rather than silently skipped.
                    m.notes.append(f"THREAD subrecord b0=0x{b0:02x} at "
                                   "content offset; datum law unverified")
                    p += 1
                    continue
                loc = (b0 >> 2) & 0xF
                span = LOC_SPAN.get(loc)
                if p + 3 > len(c):
                    raise GateError(f"{path}: truncated FIXUPP subrecord")
                mpo = ((b0 & 3) << 8) | c[p + 1]
                fd = c[p + 2]
                F, frame = (fd >> 7) & 1, (fd >> 4) & 7
                T, targ = (fd >> 3) & 1, fd & 7
                p += 3
                if F:
                    if frame == 3:
                        p += 2
                    elif frame not in (4, 5):
                        _d, p = _rd_idx(c, p)
                if T == 0:
                    # Borland law (validated 2026-10-22 on the 18:22 boot
                    # T0000E8/T00E8A2D.OBJ, fixdata 0x56): 1-byte target
                    # datum = SEGDEF/GRPDEF/EXTDEF index by targ bits2-0
                    # (&3); NOT a thread number. e.g. `cc 10 56 0e` =
                    # st3 POINTER @0x10 -> EXTDEF 14 (@Op55_3cdd$qnv),
                    # matching the source's armed-trio call line.
                    tidx, p = _rd_idx(c, p)
                    tkind = {0: "seg", 1: "grp", 2: "ext", 3: "abs"}[targ & 3]
                elif (targ & 3) == 3:
                    tkind, tidx = "abs", struct.unpack_from("<H", c, p)[0]
                    p += 2
                else:
                    tidx, p = _rd_idx(c, p)
                    tkind = {0: "seg", 1: "grp", 2: "ext"}[targ & 3]
                if targ <= 2:
                    # band-7 law (readout 016): target methods 0/1/2
                    # (SEGIDX+D / GRPIDX+D / EXTIDX+D) carry a 16-bit
                    # displacement trail - the subrecord is 6 B, not 4.
                    # Without this consume the walk desyncs on the disp
                    # bytes and every downstream mask is garbage.  Inert
                    # for every disp-free module (B1-B6 + vendors: targ
                    # is always 4/5/6 or 3/7 here).
                    p += 2
                if span is None:
                    m.notes.append(f"FIXUPP loc{loc} unspanned, site skipped")
                elif last is None:
                    m.notes.append("FIXUPP before any data record, skipped")
                else:
                    seg_i, off, dlen = last
                    if mpo >= dlen:
                        m.notes.append(
                            f"FIXUPP mpo 0x{mpo:x} outside data record "
                            f"({dlen}B), skipped")
                    else:
                        if mpo + span > dlen:
                            # band-5 law (readout 012): a fixup row
                            # straddling the LEDATA end (the 0x303 st5
                            # tail row, span 4 at 773-2) anchors only
                            # its in-record part - clamp, don't skip.
                            # The clamp is render-neutral for every
                            # in-tree module (B1-B4 + vendors have no
                            # end-straddlers; full-chain gate unchanged).
                            span = dlen - mpo
                        m.fixups.setdefault(seg_i, []).append(
                            (off + mpo, span, tkind, tidx))
        # 0x80 THEADR / 0x88 COMENT / 0x9A GRPDEF / 0x8A MODEND: no state
    return m


# ------------------------------------------------------------------- NE

def ne_segment(path, ordinal):
    """(image, seglen) of NE segment `ordinal` (1-based)."""
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    if d[ne:ne + 2] != b"NE":
        raise GateError(f"{path}: not an NE image at 0x{ne:x}")
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    if not (1 <= ordinal <= cseg):
        raise GateError(f"{path}: ordinal {ordinal} > cseg {cseg}")
    shift = 1 << (d[ne + 0x32] or 9)
    sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (ordinal - 1) * 8)
    soff = sfo * shift
    return d[soff:soff + slen], slen


def diff_runs(a, b, mask, base=0):
    """Contiguous unmasked-diff runs [(lo, hi, a_bytes, b_bytes)]."""
    runs = []
    for i in range(min(len(a), len(b))):
        if mask[i] or a[i] == b[i]:
            continue
        if runs and runs[-1][1] == i:
            runs[-1][1] = i + 1
            runs[-1][2].append(a[i])
            runs[-1][3].append(b[i])
        else:
            runs.append([i, i + 1, [a[i]], [b[i]]])
    return [(base + s, base + e, bytes(x).hex(" "), bytes(y).hex(" "))
            for s, e, x, y in runs]


# -------------------------------------------------------------- ASM mode

LINE_SEG = re.compile(r"^\s*\w+\s+SEGMENT\b", re.I)
LINE_ENDS = re.compile(r"^\s*\w+\s+ENDS\s*$", re.I)
LINE_GROUP = re.compile(r"^\s*\w+\s+GROUP\s", re.I)
LINE_EXTRN = re.compile(r"^\s*EXTRN\s+(.+?)\s*$", re.I)
LINE_PUBLIC = re.compile(r"^\s*PUBLIC\s+(.+?)\s*$", re.I)
LINE_ASSUME = re.compile(r"^\s*ASSUME\b", re.I)
LINE_END = re.compile(r"^\s*END(\s+\S+)?\s*$", re.I)
# TASM conditional-wrapper lines (IF/ELSE/ENDIF): structural, never
# code - skipped for generality.  Never matches END (strict \s*END\s*$).
LINE_COND = re.compile(r"^\s*(?:IF\b|ELSEIF\b|ELSE\b|ENDIF\b)", re.I)
# the 062 FP carrier macro definition: `FP MACRO s1,b1,...` opens a
# definition block eval_asm skips wholesale (the body's DB b1 operands
# are macro parameters, not cell bytes); ENDM closes it.
LINE_MACDEF = re.compile(r"^\s*\w+\s+MACRO\b", re.I)
LINE_ENDM = re.compile(r"^\s*ENDM\b", re.I)
LINE_LABEL = re.compile(r"^\s*([@$?\w]+)\s+LABEL\s+(BYTE|WORD)\s*$", re.I)
LINE_COLON = re.compile(r"^\s*([@$?\w]+):\s*$")
LINE_CALL = re.compile(r"^\s*CALL\s+FAR\s+PTR\s+\S+\s*$", re.I)
LINE_DWREF = re.compile(r"^\s*DW\s+(SEG|OFFSET)\s+([@$?\w]+)\s*$", re.I)
LINE_DDREF = re.compile(r"^\s*DD\s+(?:FAR\s+PTR\s+)?([@$?\w]+)\s*$", re.I)
LINE_MOVSEG = re.compile(
    r"^\s*MOV\s+WORD\s+PTR\s+ES:\[BX\+([0-9]+H?|[0-9A-Fa-f]+h)\]\s*,\s*"
    r"SEG\s+([@$?\w]+)\s*$", re.I)
LINE_PUSHSEG = re.compile(r"^\s*PUSH\s+SEG\s+([@$?\w]+)\s*$", re.I)
LINE_FP = re.compile(r"^\s*FP\s+([@$?\w]+)\s+(.+?)\s*$", re.I)
LINE_DB = re.compile(r"^\s*DB\b", re.I)
HEXNUM = re.compile(r"^\s*(?:0?[0-9A-F]+H|[0-9]+)\s*$", re.I)
# the wiring-public name law: @Op<seg>_<hex4>$... pins the label to
# target offset <hex4> of segment <seg> (ticket 004 offset pinning).
OPENAME = re.compile(r"^@Op(\d+)_([0-9A-Fa-f]{1,4})\$")


def strip_comment(line):
    """TASM `;` comment; quote-aware for '...' literals."""
    q = False
    for j, ch in enumerate(line):
        if ch == "'" and j + 1 < len(line) and line[j + 1] == "'":
            j += 1  # doubled quote inside literal
            continue
        if ch == "'":
            q = not q
        elif ch == ";" and not q:
            return line[:j]
    return line


def db_operands(text, path, lineno):
    """DB operand list -> (bytes, mask_bytes) with N dup(v) support."""
    out, mask = [], []
    p, n = 0, len(text)
    while p < n:
        if text[p] in " \t,":
            p += 1
            continue
        m = re.match(r"(\d+)\s*[dD][uU][pP]\s*\(", text[p:])
        if m:
            rep = int(m.group(1))
            q = p + m.end()
            depth, e = 1, q
            while e < n and depth:
                if text[e] == "(":
                    depth += 1
                elif text[e] == ")":
                    depth -= 1
                e += 1
            if depth:
                raise GateError(f"{path}:{lineno}: unbalanced dup(...)")
            inner, _ = db_operands(text[q:e - 1], path, lineno)
            out += inner * rep
            mask += [0] * (len(inner) * rep)
            p = e
            continue
        q = p
        while q < n and text[q] not in ",\t ":
            q += 1
        tok = text[p:q].strip()
        p = q
        if not HEXNUM.match(tok):
            raise GateError(f"{path}:{lineno}: DB operand not hex0h/dec: "
                            f"'{tok}' (0FFh literal law)")
        if tok.lower().endswith("h"):
            v = int(tok[:-1], 16)
        else:
            v = int(tok, 10)
        if not (0 <= v <= 255):
            raise GateError(f"{path}:{lineno}: DB value {tok} out of byte "
                            "range")
        out.append(v)
        mask.append(0)
    return bytes(out), mask


def ext_items(text, path, lineno):
    """EXTRN operand list -> [names]; each item NAME:FAR|NEAR|ABS."""
    names = []
    for item in text.split(","):
        m = re.fullmatch(rf"\s*([@$?\w]+)\s*:\s*(FAR|NEAR|ABS)\s*",
                         item, re.I)
        if not m:
            raise GateError(f"{path}:{lineno}: EXTRN item outside the "
                            f"symbol grammar: '{item.strip()}' "
                            "(NAME:FAR|NEAR|ABS)")
        names.append(m.group(1))
    return names


def pub_items(text, path, lineno):
    """PUBLIC operand list -> [names]; each a plain or mangled symbol."""
    names = []
    for item in text.split(","):
        m = re.fullmatch(r"\s*([@$?\w]+)\s*", item)
        if not m:
            raise GateError(f"{path}:{lineno}: PUBLIC item outside the "
                            f"symbol grammar: '{item.strip()}'")
        names.append(m.group(1))
    return names


def _def_label(labels, name, off, path, lineno):
    if name in labels:
        raise GateError(f"{path}:{lineno}: duplicate label '{name}'")
    labels[name] = off


def eval_asm(path):
    """DB-verbatim cell -> (image, mask, labels, publics, extrns,
    segrefs, fprefs).  Five mnemonics allowed ('FP' = the 054 x87
    carrier): `call FAR PTR @ext` = 9a + 4 masked operand
    bytes; `DW SEG|OFFSET name` = 2 masked operand bytes (the debt-
    conversion fixup-operand data form); `DD [FAR PTR] name` = 4 masked
    operand bytes (the fixpar law); and the s2b code-position SEG
    spellings `MOV WORD PTR ES:[BX+d], SEG name` = 26 c7 47 d + 2
    masked and `PUSH SEG name` = 68 + 2 masked (probe s2b boot-3).
    Mangled symbol names accepted (ticket 004); PUBLIC names must be
    cell labels, and both PUBLIC names and labels must be unique; FP
    rows are DB-verbatim + a host-side-injected FIXUPP sidecar (see
    the module docstring's x87 FP-hint spelling)."""
    img, mask, labels = bytearray(), [], {}
    publics, extrns, segrefs = [], [], []
    fprefs = []
    in_macro = False
    for lineno, raw in enumerate(open(path, encoding="latin1"), 1):
        line = strip_comment(raw).strip()
        if not line or re.match(r"^\.\d+$", line):
            continue
        if in_macro:
            if LINE_ENDM.match(line):
                in_macro = False
            continue
        if LINE_MACDEF.match(line):
            in_macro = True
            continue
        if (LINE_SEG.match(line) or LINE_ENDS.match(line)
                or LINE_GROUP.match(line) or LINE_ASSUME.match(line)
                or LINE_END.match(line) or LINE_COND.match(line)):
            continue
        m = LINE_EXTRN.match(line)
        if m:
            extrns += ext_items(m.group(1), path, lineno)
            continue
        m = LINE_PUBLIC.match(line)
        if m:
            publics += pub_items(m.group(1), path, lineno)
            continue
        m = LINE_LABEL.match(line)
        if m:
            _def_label(labels, m.group(1), len(img), path, lineno)
            continue
        m = LINE_COLON.match(line)
        if m:
            _def_label(labels, m.group(1), len(img), path, lineno)
            continue
        if LINE_CALL.match(line):
            img += b"\x9a\x00\x00\x00\x00"
            mask += [0] + [1] * 4
            continue
        m = LINE_DWREF.match(line)
        if m:
            img += b"\x00\x00"
            mask += [1, 1]
            continue
        m = LINE_DDREF.match(line)
        if m:
            # loc=3 POINTER site: 4 linker-supplied bytes (the
            # fixpar-2026-10-23 law: TLINK writes ff ff 00 00).
            img += b"\x00\x00\x00\x00"
            mask += [1, 1, 1, 1]
            continue
        m = LINE_MOVSEG.match(line)
        if m:
            dtok = m.group(1)
            d = (int(dtok[:-1], 16) if dtok[-1] in "hH"
                 else int(dtok))
            if not 0 <= d <= 255:
                raise GateError(f"{path}:{lineno}: mov disp {dtok} "
                                "out of byte range")
            # s2b store spelling: 26 c7 47 d + base16 site (probe
            # s2b boot-3; site bytes render 00 00, masked).
            img += bytes([0x26, 0xC7, 0x47, d, 0, 0])
            mask += [0, 0, 0, 0, 1, 1]
            segrefs.append(m.group(2))
            continue
        m = LINE_PUSHSEG.match(line)
        if m:
            # s2b push spelling: 68 + base16 site (probe s2b boot-3).
            img += b"\x68\x00\x00"
            mask += [0, 1, 1]
            segrefs.append(m.group(1))
            continue
        m = LINE_FP.match(line)
        if m:
            # 054 FP-hint carrier row: DB-verbatim bytes (unmasked,
            # the on-wait law) + the row start recorded for the
            # sidecar injector's mpo.  The FIXUPP subrecord itself is
            # injected host-side, never assembled by TASM.
            fprefs.append((m.group(1), len(img)))
            data, msk = db_operands(m.group(2), path, lineno)
            img += data
            mask += msk
            continue
        m = LINE_FP.match(line)
        if m:
            # 054 FP-hint carrier row: DB-verbatim bytes (unmasked,
            # the on-wait law) + the row start recorded for the
            # sidecar injector's mpo.  The FIXUPP subrecord itself is
            # injected host-side, never assembled by TASM.
            fprefs.append((m.group(1), len(img)))
            data, msk = db_operands(m.group(2), path, lineno)
            img += data
            mask += msk
            continue
        if LINE_DB.match(line):
            data, msk = db_operands(line[2:], path, lineno)
            assert len(msk) == len(data)
            img += data
            mask += msk
            continue
        raise GateError(f"{path}:{lineno}: construct outside the ASM-mode "
                        f"allowlist: '{line}'")
    pubmap = {}
    for nm in publics:
        if nm not in labels:
            raise GateError(f"{path}: PUBLIC '{nm}' is not a label in "
                            "this cell")
        if nm in pubmap:
            raise GateError(f"{path}: PUBLIC '{nm}' declared twice")
        pubmap[nm] = labels[nm]
    for nm in segrefs:
        if nm not in labels and nm not in extrns:
            raise GateError(f"{path}: SEG target '{nm}' is neither an "
                            "EXTRN nor a label in this cell")
    for nm, off in fprefs:
        if nm not in labels and nm not in extrns:
            raise GateError(f"{path}: FP target '{nm}' (row 0x{off:x}) "
                            "is neither an EXTRN nor a label in this "
                            "cell")
    return bytes(img), mask, labels, pubmap, extrns, segrefs, fprefs


# ----------------------------------------------------------------- main

def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--target", required=True, help="NE file (e.g. "
                    "iso_extract/MAIN16.DLL)")
    ap.add_argument("--ordinal", type=int, required=True)
    ap.add_argument("--segname", default="SEG56C")
    ap.add_argument("--asm", action="append", default=[],
                    help="PATH=0xLO-0xHI: ASM-mode cell vs target slice "
                    "(repeatable)")
    ap.add_argument("objs", nargs="*", help="OBJ paths in RSP/link order "
                    "(OBJ mode)")
    args = ap.parse_args()
    tgt, tlen = ne_segment(args.target, args.ordinal)
    rc = 0

    if args.asm:
        print(f"ASM mode vs {args.target} ord {args.ordinal} "
              f"({tlen} B):")
        for spec in args.asm:
            path, _, rng = spec.rpartition("=")
            lo, hi = (int(x, 0) for x in rng.split("-"))
            want = tgt[lo:hi]
            if len(want) != hi - lo:
                raise GateError(f"{spec}: range past segment end "
                                f"({tlen} B)")
            img, mask, labels, publics, extrns, segrefs, fprefs = \
                eval_asm(path)
            if len(img) != hi - lo:
                print(f"  {path}: LENGTH {len(img)} != {hi - lo} "
                      f"-> NOT GATED")
                rc = 1
            runs = diff_runs(img, want, mask)
            n = sum(e - s for s, e, _, _ in runs)
            fx = sum(mask)
            print(f"  {path} [{lo:#06x},{hi:#06x}) {len(img)} B, "
                  f"{fx} fixup-masked, labels "
                  f"{ {k: f'{v:#06x}' for k, v in labels.items()} }")
            if publics:
                print(f"    publics "
                      f"{ {k: f'{v:#06x}' for k, v in publics.items()} }")
            if extrns:
                print(f"    extrns {len(extrns)}: {', '.join(extrns)}")
            if segrefs:
                print(f"    seg-refs {len(segrefs)} (s2b): "
                      f"{', '.join(segrefs)}")
            if fprefs:
                print(f"    FP refs {len(fprefs)}: "
                      + ", ".join(f"{nm}@{off:#06x}"
                                  for nm, off in fprefs))
            for nm, off in publics.items():
                m = OPENAME.match(nm)
                if not m:
                    continue
                pseg, pofs = int(m.group(1)), int(m.group(2), 16)
                if pseg != args.ordinal or lo + off != pofs:
                    print(f"    PINNING FAIL: {nm} label {lo + off:#06x} "
                          f"!= @Op{pseg}_{pofs:04x} -> NOT GATED")
                    rc = 1
            if runs:
                rc = 1
                print(f"    DRIFT {n} B in {len(runs)} runs:")
                for s, e, a, b in runs[:40]:
                    print(f"      +{s:04x} [{e - s}B] obj={a} tgt={b}")
                if len(runs) > 40:
                    print(f"      ... {len(runs) - 40} more runs")
            else:
                print(f"    GATED 0 ({n} drift bytes)")
        if not args.objs:
            return rc

    if not args.objs:
        ap.error("nothing to do: give --asm specs and/or OBJ paths")
    print(f"OBJ mode vs {args.target} ord {args.ordinal} ({tlen} B), "
          f"segment {args.segname}, link order:")
    mods = [parse_obj(p) for p in args.objs]

    # TLINK chain assembly: WORD segdef pads to even first, BYTE doesn't.
    chain, base = bytearray(), 0
    masks = []  # per-byte: 1 = emitted-fixup operand (linker-supplied)
    rows = []
    for m in mods:
        idx = m.seg(args.segname)
        if idx is None:
            raise GateError(f"{m.path}: no {args.segname} SEGDEF")
        sd = m.segdefs[idx]
        img = bytes(m.images.get(idx, b""))
        if not img:
            print(f"  {m.path}: empty {args.segname} contribution, skipped")
            continue
        pad = 1 if (sd["align"] == 2 and base & 1) else 0
        if pad:
            chain += b"\x00"
            masks.append(0)
            base += 1
        if m.holes.get(idx):
            raise GateError(f"{m.path}: {args.segname} LEDATA holes "
                            f"{m.holes[idx]}")
        if len(img) > sd["len"]:
            raise GateError(f"{m.path}: {args.segname} image {len(img)}B > "
                            f"SEGDEF {sd['len']}B")
        msk = [0] * pad + [0] * len(img)
        ledger = {}
        for off, span, tkind, tidx in sorted(m.fixups.get(idx, [])):
            for k in range(off, min(off + span, len(img))):
                msk[pad + k] = 1
            if tkind == "ext":
                nm = (m.extdefs[tidx - 1] if 0 < tidx <= len(m.extdefs)
                      else f"?ext{tidx}")
            else:
                nm = f"{tkind}{tidx}"
            ledger[(span, nm)] = ledger.get((span, nm), 0) + 1
        pubs = [(o, nm) for (sn, o, nm) in m.pubs if sn == args.segname]
        print(f"  {m.path}: [{base:#06x},{base + len(img):#06x}) "
              f"{len(img)} B align={'WORD' if sd['align'] == 2 else 'BYTE'}"
              f"{' +pad' if pad else ''}, {sum(msk)} fixup-masked"
              + (f", publics {pubs}" if pubs else ""))
        for (span, nm), cnt in sorted(ledger.items()):
            print(f"    fixup ledger: {cnt} x span{span} -> {nm}")
        if m.notes:
            for note in m.notes:
                print(f"    note: {note}")
        rows.append((m.path, base, len(img)))
        chain += img
        masks += msk
        base += len(img)

    n = min(len(chain), len(tgt))
    runs = diff_runs(chain[:n], tgt[:n], masks[:n])
    drift = sum(e - s for s, e, _, _ in runs)
    masked = sum(1 for x in masks if x)
    print(f"  chain {len(chain)} B ({masked} fixup-masked) vs target "
          f"{tlen} B")
    if len(chain) != tlen:
        print(f"  LENGTH MISMATCH: chain {len(chain)} != target {tlen} "
              f"-> NOT GATED")
        rc = 1
    if runs:
        rc = 1
        print(f"  DRIFT {drift} B in {len(runs)} runs (unmasked):")
        for s, e, a, b in runs[:60]:
            print(f"    0x{s:04x}-0x{e:04x} ({e - s}B) obj={a} tgt={b}")
        if len(runs) > 60:
            print(f"    ... {len(runs) - 60} more runs")
        print("  -> NOT GATED")
    else:
        print(f"  drift 0 B outside {masked} fixup-masked bytes")
        if len(chain) == tlen:
            print("  -> GATED 0 (TASM truth)")
    return rc


if __name__ == "__main__":
    sys.exit(main())
