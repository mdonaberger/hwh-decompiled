#!/usr/bin/env python3
"""s1fp_census.py — the S1FP lane-3 WIN87EM FP-patch census + band gate.

TWO sides, one tool:

OBJ side (BCC 4.5x Borland FIXUPP dialect, reverse-proven 2026-10-23 on
the session-25 probe artifacts PROBEFP.OBJ vs PROBE.DLL ord-3 — see
.omc/org/20261023-1236/readouts/001-s1-fpconv.md):

  FIXUPP (0x9C) subrecords are 3 + trail bytes:
    [b1][mpo][fd][trail]
    b1   = 0xC0 | (L << 2) | mpo_hi      (bit7-6 = 11 marker, bit5-4 = 0)
           L = (b1 >> 2) & 3 :  1 = FP-patch hint   (emits NE alg3+st5)
                                2 = normal pointer   (emits NE st2 POINTER)
                                3 = far-call fixup   (emits NE st3)
           mpo_hi = b1 & 3          high byte of the data-record offset
    mpo  = 1 byte, LOW byte of the offset (offset = (mpo_hi<<8)|mpo)
    fd   = fixdata byte; fd&7 selects the trailing datum:
           6 -> 1 byte  (EXTDEF index: 1=FIDRQQ 2=FIWRQQ 3=FIERQQ 4=F_FTOL@)
           4 -> 2 bytes (datum+disp flavor, L=2 DGROUP rows)
  Census class = L==1 and fd==0x46 -> one NE `st=5 PTR32, f2=0x07 alg3,
  additive` record per row, sited at the row offset.  TASM output carries
  zero such rows (the session-25 HYP-B proof): hand-parked FWAIT bytes
  never grow records.

  EXTDEF index -> NE t1 esc-class (measured on PROBE.DLL + target ord-1):
    1 FIDRQQ -> t1=5  `9b d8..df`  (plain WAIT ESC)
    2 FIWRQQ -> t1=6  `90 9b`      (NOP FWAIT)
    3 FIERQQ -> t1=4  `9b 26 d8..` (WAIT ES: ESC)

NE side (measure_fp_fixups.py conventions): per-ordinal fixup table walk,
alg3+st5 counting, t1 <-> site-shape correlation.

Usage:
  s1fp_census.py OBJ [...]                 # OBJ hint census (per file)
  s1fp_census.py --lib LIB                # census all CWL/MATHWL members
  s1fp_census.py --ne DLL [--expect-total=N] [--expect-ord N=K ...]
"""
import os
import struct
import sys
from collections import Counter, defaultdict

EXT_NAMES = {1: "FIDRQQ", 2: "FIWRQQ", 3: "FIERQQ", 4: "F_FTOL@"}
EXT_T1 = {1: 5, 2: 6, 3: 4}


# FP-patch-hint extern family (the EMU dispatch tables).  Hints are the
# FIXUPP rows targeting these; F_FTOL@/__FPMATH rows are REAL calls and are
# excluded (they emit st=3 POINTER records, never alg3).
FP_EXTS = ("FIDRQQ", "FIERQQ", "FIWRQQ", "FICRQQ", "FJCRQQ")
EXT_T1 = {"FIDRQQ": 5, "FIWRQQ": 6, "FIERQQ": 4, "FICRQQ": 4, "FJCRQQ": 4}


def census_module(d, start, end):
    """Walk one module: EXTDEF table, LEDATA images, FIXUPP hint census.

    FIXUPP subrecord grammar (Borland BCC 4.5x dialect, proven 2026-10-23
    against PROBEFP.OBJ <-> PROBE.DLL ord-3):
      bit7=0                       -> thread, 1 byte
      bit7=1, bit6=1 (0xC0-form)   -> [b1][mpo][fd][trail]
                                        L=(b1>>2)&3 (1=hint row class),
                                        hi=b1&3 (mpo high byte),
                                        fd&7==6 -> 1-byte trail (EXTDEF idx),
                                        fd&7==4 -> 2-byte trail,
                                        else -> unknown, stop record
      bit7=1, bit6=0 (0x8x-form)   -> same [b1][mpo][fd][trail] shape with
                                        hi=b1&3, fd&7==6 -> 1-byte trail,
                                        fd&7==4 -> 2-byte trail.
    A hint = any row (either form) whose trail EXTDEF is in FP_EXTS; each
    emits exactly one NE alg3+st5 additive PTR32 record at (hi<<8)|mpo.
    """
    extdefs = []
    segs = defaultdict(bytearray)
    segmeta = {}
    names = []
    hints = []                        # (seg, off, extname, fd)
    fixsites = []                     # (seg, off, span) ALL fixup patch sites
    normals = Counter()
    last_data = (None, 0)
    i = start
    while i < end:
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        b = d[i + 3:i + 3 + ln - 1]
        i += 3 + ln
        if t == 0x96:  # LNAMES
            j = 0
            while j < len(b):
                l = b[j]
                names.append(b[j + 1:j + 1 + l].decode("latin1"))
                j += 1 + l
        elif t == 0x98:  # SEGDEF
            segmeta[len(segmeta) + 1] = (names[b[3] - 1], names[b[4] - 1])
        elif t == 0x8C:  # EXTDEF: {namelen, name, string-idx BYTE}
            j = 0
            while j < len(b):
                l = b[j]
                extdefs.append(b[j + 1:j + 1 + l].decode("latin1"))
                j += 2 + l
        elif t == 0xA0:  # LEDATA
            seg = b[0]
            off = struct.unpack_from("<H", b, 1)[0]
            img = segs[seg]
            if off > len(img):
                img.extend(b"\x00" * (off - len(img)))
            img[off:off + len(b[3:])] = b[3:]
            last_data = (seg, off)   # FIXUPP mpos are relative to THIS record
        elif t == 0x9C:  # FIXUPP
            p = 0
            seg, base = last_data if last_data else (None, 0)
            while p < len(b):
                b1 = b[p]
                if not (b1 & 0x80):
                    p += 1          # thread subrecord
                    continue
                hi = b1 & 3
                if p + 3 > len(b):
                    break
                mpo = b[p + 1]
                fd = b[p + 2]
                low = fd & 7
                L = (b1 >> 2) & 3
                if low == 6 or (fd & 0x40):
                    # 1-byte datum/displacement flavor (fd 0x46/0x56/0x06/
                    # 0x16/0x54 observed): trail = EXTDEF index (or disp).
                    trail = b[p + 3:p + 4]
                    span = 4 if L in (2, 3) else 2
                    p += 4
                elif low == 4:
                    # 2-byte datum flavor (fd 0x14, the DGROUP rows).
                    trail = b[p + 3:p + 5]
                    span = 4 if L in (2, 3) else 2
                    p += 5
                else:
                    break           # unknown fixdata flavor: stop record
                off = base + ((hi << 8) | mpo)
                fixsites.append((seg, off, span))
                if low == 6:
                    name = (extdefs[trail[0] - 1]
                            if trail and trail[0] <= len(extdefs) else "?")
                    if name in FP_EXTS:
                        hints.append((seg, off, name, fd))
                    else:
                        normals[(b1 >> 2) & 3, fd] += 1
                else:
                    normals[(b1 >> 2) & 3, fd] += 1
    return dict(extdefs=extdefs, segs=segs, segmeta=segmeta, names=names,
                hints=hints, fixsites=fixsites, normals=normals)


def gate_band(target_dll, placements, verbose=True):
    """Byte-gate member placements against the target ord-1 band.

    placements: list of (member-module-dict, target-start).  A target byte
    is a WILDCARD when it sits inside a member fixup patch span (link-
    resolved call/DGROUP operands ride records or link-time constants).
    Returns (drift, drift_bytes) — non-wildcard unequal bytes.
    """
    d = open(target_dll, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    sfo, slen = struct.unpack_from("<HH", d, ne + w(0x22))
    T = d[sfo * 512:sfo * 512 + slen]
    wild = set()
    for m, st in placements:
        img = m["segs"][1]
        fsites = {off for s, off, _s in m["fixsites"] if s in (1, None)}
        for s, off, span in m["fixsites"]:
            if s not in (1, None):
                continue
            for k in range(span):
                wild.add(st + off + k)
        # L8 dual-flavor law: `9a/ea` far-call placeholder opcodes rewrite to
        # `90/near` when TLINK resolves the call near — the opcode byte is a
        # link outcome whenever an st3 operand fixup follows it.
        for off in range(len(img)):
            if img[off] in (0x9A, 0xEA) and (off + 1) in fsites:
                wild.add(st + off)
        # DGROUP-relative displacement bytes resolved at link time: any
        # normal-fixup site already wildcarded above covers them.
    drift = []
    for m, st in placements:
        img = m["segs"][1]
        for k in range(len(img)):
            t = st + k
            if t in wild:
                continue
            if T[t] != img[k]:
                drift.append((t, T[t], img[k]))
    if verbose:
        print(f"band gate: {sum(len(m['segs'][1]) for m, _ in placements)} member bytes, "
              f"{len(wild)} wildcard bytes, drift={len(drift)}")
        for t, a, b in drift[:20]:
            print(f"   drift @{hex(t)}: target={a:02x} member={b:02x}")
    return drift, T


def census_obj(path):
    d = open(path, "rb").read()
    return census_module(d, 0, len(d)), d


# ---------------------------------------------------------------- lib walk

def omf_records(d, start=0):
    """Yield (type, body) for an OMF record stream."""
    i = start
    while i + 3 <= len(d):
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if ln == 0 or i + 3 + ln > len(d):
            return
        yield t, d[i + 3:i + 3 + ln - 1]
        i += 3 + ln


def module_span(d, i):
    """Length of the OMF module starting at i (THEADR..MODEND)."""
    j = i
    for t, b in omf_records(d, i):
        j += 3 + len(b) + 1
        if t in (0x8A, 0x8B):
            return j - i
    return j - i


def census_lib(path):
    d = open(path, "rb").read()
    mods = []
    if d[0] == 0xF0:
        hlen = struct.unpack_from("<H", d, 1)[0]
        i = 3 + hlen
    else:
        i = 0
    while i + 3 <= len(d):
        if d[i] == 0x00:
            j = i
            while j < len(d) and d[j] == 0:
                j += 1
            i = j
            if i + 3 > len(d):
                break
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if t == 0x80:
            span = module_span(d, i)
            mods.append((i, span))
            i += span
        else:
            break
    out = []
    for start, span in mods:
        m = census_module(d, start, start + span)
        m["start"], m["span"] = start, span
        m["raw"] = d[start:start + span]
        nl = d[start + 4]  # THEADR name length byte after type+len
        m["theadr"] = d[start + 5:start + 5 + nl].decode("latin1")
        out.append(m)
    return out


def render_census(tag, m):
    by_ext = Counter(h[2] for h in m["hints"])
    t1r = Counter(EXT_T1.get(h[2], -1) for h in m["hints"])
    print(f"{tag}: hints={len(m['hints'])} normals={sum(m['normals'].values())} "
          f"by-ext={ {k: v for k, v in sorted(by_ext.items())} } "
          f"t1={ {k: v for k, v in sorted(t1r.items())} }")
    return len(m["hints"])


def EXT_IDX(name):
    for k, v in EXT_NAMES.items():
        if v == name:
            return k
    return 0


# ---------------------------------------------------------------- NE side

def ne_segs(path):
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    align = d[ne + 0x32] or 9
    for ordinal in range(1, cseg + 1):
        sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (ordinal - 1) * 8)
        soff = sfo * (1 << align)
        data = d[soff:soff + slen]
        fp = soff + slen
        cnt = struct.unpack_from("<H", d, fp)[0] if fp + 2 <= len(d) else 0
        recs = []
        for j in range(cnt):
            r = d[fp + 2 + j * 8:fp + 2 + j * 8 + 8]
            if len(r) < 8:
                break
            recs.append((r[0], r[1], struct.unpack_from("<H", r, 2)[0],
                         struct.unpack_from("<H", r, 4)[0],
                         struct.unpack_from("<H", r, 6)[0]))
        yield ordinal, data, recs


def ne_report(path, expect_total=None, expect_ord=None):
    total = 0
    per = {}
    for ordinal, data, recs in ne_segs(path):
        alg = [(r[0], r[1], r[2], r[3]) for r in recs
               if r[0] == 0x05 and r[1] == 0x07]
        # (001-r4) bin the tgtA esc-class field (4 = 9b 26 ES-prefixed,
        # 5 = plain d8-df, 6 = 9b 9b wait-prefixed), NOT f1: the filter
        # forces f1 == 0x05 on every counted record, so the old
        # Counter(f1) always printed {5:N} regardless of the input --
        # the session-26 "cand {5:123} vs target {4,5,6}" skew artifact.
        t1c = Counter(t1 for _f1, _f2, _soff, t1 in alg)
        per[ordinal] = (len(data), len(recs), len(alg), t1c)
        total += len(alg)
        if len(alg):
            print(f"  ord {ordinal:2d}: len={len(data):5d} recs={len(recs):3d} "
                  f"alg3+st5={len(alg):3d} t1={dict(sorted(t1c.items()))}")
    print(f"  TOTAL alg3+st5: {total}")
    ok = True
    if expect_total is not None and total != expect_total:
        print(f"  FAIL: expected total {expect_total}")
        ok = False
    for k, v in (expect_ord or {}).items():
        if per.get(int(k), (0, 0, 0, Counter()))[2] != int(v):
            print(f"  FAIL: expected ord {k} alg3={v}, got {per.get(int(k), (0,0,0,()))[2]}")
            ok = False
    print("  NE-GATE:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


def band_gate_cli(target_dll, lib, out=print, rcvt_obj=None):
    """The lane-3 band gate: place the 11 MATHWL members over
    [0x19c,0xd14) in link order (word-align pads included) and byte-gate
    against the target.  Post-boot, run the same command with the built
    DLL to compare the LINKED band instead.

    (001-r4) realcvt2 is gated from the hand S1FPRCVT.ASM cell image
    (rcvt_obj, default the staged OBJ) since session 26 replaced that
    span: gating the lib member there reported a permanent false FAIL
    (drift @0x3d0 target=76 member=66).  The cell carries no hint rows
    and no FP records exist in [0x252,0x424), so the on-wait total is
    unaffected."""
    mods = [m for m in census_lib(lib)]
    SEL = {"ldtrunc": 16, "realcvt2": 18, "scantod2": 20, "xcvt": 22,
           "fbstp": 23, "matherr": 26, "pow10d": 27, "_matherr": 30,
           "sqrt": 65, "_pow10": 71, "fftol": 74}
    PLACE = [("ldtrunc", 0x19c), ("realcvt2", 0x252), ("scantod2", 0x424),
             ("xcvt", 0x7c6), ("fbstp", 0x9e4), ("matherr", 0xadc),
             ("pow10d", 0xb0c), ("_matherr", 0xb1c), ("sqrt", 0xbd8),
             ("_pow10", 0xc1c), ("fftol", 0xce7)]
    rcvt = None
    if rcvt_obj and os.path.exists(rcvt_obj):
        cm, _d = census_obj(rcvt_obj)
        rcvt = {"segs": [None, cm["segs"][1]], "fixsites": [],
                "hints": [], "theadr": "S1FPRCVT.ASM (cell)"}
    placements = []
    cursor = 0x19c
    total = 0
    for sub, st in PLACE:
        m = rcvt if (sub == "realcvt2" and rcvt) else mods[SEL[sub]]
        img = m["segs"][1]
        ow = [h for h in m["hints"] if h[0] == 1 and
              (img[h[1]] == 0x9B or (img[h[1]] == 0x90 and img[h[1] + 1] == 0x9B))]
        total += len(ow)
        out(f"  {sub:9s} @{hex(st)} {len(img):4d}B hints={len(m['hints']):3d} "
            f"onwait={len(ow):3d} by-ext={ {e: sum(1 for h in ow if h[2] == e) for e in FP_EXTS if any(h[2] == e for h in ow)} }")
        placements.append((m, st))
        cursor = st + len(img)
        nxt = PLACE[PLACE.index((sub, st)) + 1][1] if \
            PLACE.index((sub, st)) + 1 < len(PLACE) else 0xD14
        if nxt == cursor + 1:
            out(f"  <pad 00>  @{hex(cursor)}   1B (TLINK word-align)")
            cursor += 1
    out(f"  band end {hex(cursor)} (target 0xd14) {'OK' if cursor == 0xD14 else 'MISMATCH'}  onwait total {total}")
    drift, _T = gate_band(target_dll, placements, verbose=False)
    out(f"  band byte-gate vs {target_dll}: drift={len(drift)}")
    for t, a, b in drift[:16]:
        out(f"     drift @{hex(t)}: target={a:02x} member={b:02x}")
    return 0 if (cursor == 0xD14 and total == 123 and not drift) else 1


def split_module(blob, drop_segs=()):
    """Split a member module stream into (code_half, data_half).

    head   = records before the first LEDATA (THEADR/COMENT/LNAMES/SEGDEF/
             GRPDEF/EXTDEF/PUBDEF...)
    groups = per-LEDATA-segment record groups ([LEDATA + its FIXUPP]s)
    tail   = MODEND
    code_half = head + seg-1 group(s) + tail;  data_half = head + the
    non-seg-1 data groups + tail (groups whose segment index is in
    drop_segs are emitted nowhere).  Used to wire a member's _TEXT into
    the ord-1 front position and its DGROUP data into the correct DG
    carrier seam — one RSP position serves both chains only if the
    halves are separate modules (TLINK merges per class in module order).
    """
    head = bytearray()
    groups = {}          # seg -> records
    order = []
    tail = bytearray()
    i = 0
    cur = None
    while i + 3 <= len(blob):
        t = blob[i]
        ln = struct.unpack_from("<H", blob, i + 1)[0]
        rec = blob[i:i + 3 + ln]
        i += 3 + ln
        if t == 0xA0:
            cur = rec[3]
            groups.setdefault(cur, bytearray())
            order.append(cur)
            groups[cur] += rec
        elif t == 0x9C and cur is not None:
            groups[cur] += rec
        elif t in (0x8A, 0x8B):
            tail += rec
            cur = None
        elif cur is None:
            head += rec
        else:
            groups[cur] += rec
    code = bytearray(head)
    data = bytearray(head)
    for seg in order:
        if seg == 1:
            code += groups[seg]
        elif seg not in drop_segs:
            data += groups[seg]
    return bytes(code + tail), bytes(data + tail) if data != bytearray(head) else None


# ----------------------------------------------- OMF record surgery (001-r1)

def _omf_rec(t, payload):
    """Build one OMF record: type + len(+chk) + payload + checksum."""
    head = bytes([t]) + struct.pack("<H", len(payload) + 1) + payload
    return head + bytes([(-sum(head)) & 0xFF])


def _iter_recs(blob):
    i = 0
    while i + 3 <= len(blob):
        t = blob[i]
        ln = struct.unpack_from("<H", blob, i + 1)[0]
        yield t, blob[i + 3:i + 3 + ln - 1]
        i += 3 + ln


def _rebuild(blob, fn):
    """Rebuild a module stream record-by-record through fn(t, body)."""
    out = bytearray()
    for t, body in _iter_recs(blob):
        r = fn(t, body)
        if r is not None:
            out += _omf_rec(t, r)
    return bytes(out)


def _segdef_no(counter, t):
    return t == 0x98


def zero_noncode_segdefs(blob, code_seg=1):
    """Zero the seglen of every SEGDEF except the code segment's.

    The code halves must stop RESERVING their DGROUP halves: a declared
    public _DATA with no LEDATA still makes TLINK materialise zeroed
    bytes at the module-order position (the 16:05 boot's +180 B: 24+14+
    13+128 = 179 B of instances plus the word pad at 0x86, and the 6 B
    empty _SCNSEG at 0x4f6d).  Indices are untouched, so every other
    record's packed references stay valid.  Records that need no change
    keep their original bytes (checksums included).
    """
    n = [0]
    changed = [False]

    def fn(t, body):
        if t == 0x98:
            n[0] += 1
            if n[0] != code_seg:
                nb = bytearray(body)
                if nb[1:3] != b"\x00\x00":
                    changed[0] = True
                nb[1:3] = b"\x00\x00"
                return bytes(nb)
        return None                        # keep original bytes

    out = bytearray()
    i = 0
    for t, body in _iter_recs(blob):
        r = fn(t, body)
        if r is None:
            ln = len(body) + 1
            out += blob[i:i + 3 + ln]
        else:
            out += _omf_rec(t, r)
        i += 3 + len(body) + 1
    return bytes(out) if changed[0] else blob


def drop_seg1_pubdefs(blob):
    """Drop head-derived PUBDEF records from a data half.

    split_module copies the head to BOTH halves, so the data half
    re-defines the member's code publics - the three TLINK
    'duplicated in module' errors at 16:05 (___matherr/_sqrt/__POW10)
    - AND the member's absolute (group 0, seg 0) head publics, which
    surfaced as __floatconvert/__turboFloat duplicates once the 001-r3
    record-order fix let TLINK A run to symbol resolution.  A data
    half's legitimate publics are exactly the injected seg-2 datum
    pubs; drop every other PUBDEF.
    """
    out = bytearray()
    i = 0
    for t, body in _iter_recs(blob):
        if t == 0x90 and not (body[0] == 0 and body[1] == 2):
            i += 3 + len(body) + 1
            continue
        ln = len(body) + 1
        out += blob[i:i + 3 + ln]
        i += 3 + ln
    return bytes(out)


def append_extdef(blob, names):
    """Append one EXTDEF record; indices continue after the existing ones.

    001-r3 law (TLINK-proven, TLNK71 /Twd): the new EXTDEF record MUST
    precede every record that references its ordinals.  TLINK validates
    FIXUPP target-datum EXTDEF indices against the EXTDEFs seen SO FAR
    at module-read time; a forward reference is fatal ("Bad object file
    record in module scantod2 near module file offset 0x000004D7",
    boot 5).  Insert directly after the last existing EXTDEF record
    (i.e. before the first LEDATA/FIXUPP); before the first content
    record when the module has no EXTDEF yet.
    """
    payload = bytearray()
    for nm in names:
        payload += bytes([len(nm)]) + nm.encode() + b"\x00"
    rec = _omf_rec(0x8C, bytes(payload))
    i = 0
    last_ext = first_data = modend = None
    while i + 3 <= len(blob):
        t = blob[i]
        ln = struct.unpack_from("<H", blob, i + 1)[0]
        if t == 0x8C:
            last_ext = i + 3 + ln
        elif t in (0xA0, 0x9C) and first_data is None:
            first_data = i
        elif t == 0x8A:
            modend = i
            break
        i += 3 + ln
    at = last_ext if last_ext is not None else (
        first_data if first_data is not None else modend)
    assert at is not None, "no EXTDEF/LEDATA/FIXUPP/MODEND anchor"
    return blob[:at] + rec + blob[at:]


def inject_pubdefs(blob, seg, entries):
    """Append one PUBDEF record (seg-relative, no group) before MODEND.

    entries: list of (name, offset).  Base = grp 0, seg `seg`, the same
    seg-relative shape as C0DL's/__fpreset's PUBDEFs.

    (001-r4) OMF PUBDEF entry = [len][name][offset:2] -- NO terminator.
    The v3 NUL between name and offset made TLINK read the offset word
    one byte late (0x00:off_lo = off*0x100): every injected public
    landed at base + intra*0x100 in the linked DGROUP (session-27 MAP:
    S1FPDSCN04 @416c vs target 3d70, S1FPDP107C @b9a0 vs 3e1c, ...).
    """
    payload = bytearray([0x00, seg & 0xFF])
    for nm, off in entries:
        payload += bytes([len(nm)]) + nm.encode()
        payload += struct.pack("<H", off)
    rec = _omf_rec(0x90, bytes(payload))
    i = blob.rfind(bytes([0x8A]))
    assert i > 0, "MODEND not found"
    return blob[:i] + rec + blob[i:]


def swap_ledata_bytes(blob, seg, offs):
    """Swap byte pairs inside a segment's LEDATA image (the S1FPSCND
    qNaN-order fix: the 4.51-lib member carries +qNaN before -qNaN, the
    1995 target carries the reverse; two byte swaps, image parity)."""
    n = [0]

    def fn(t, body):
        if t == 0xA0:
            n[0] += 1
            if body[0] == seg:
                img = bytearray(body[3:])
                for a, b in offs:
                    img[a], img[b] = img[b], img[a]
                return body[:3] + bytes(img)
        return body

    return _rebuild(blob, fn)


def patch_ledata_bytes(blob, seg, patches):
    """Write explicit bytes into a segment's LEDATA image.

    patches: list of (offset, value).  (001-r4) carries the member-
    generation deltas (CODE_PATCHES) that the target's compile does not
    have -- the same image-parity class as swap_ledata_bytes, value
    form instead of swap form.
    """
    def fn(t, body):
        if t == 0xA0 and body[0] == seg:
            img = bytearray(body[3:])
            for off, val in patches:
                img[off] = val
            return body[:3] + bytes(img)
        return body

    return _rebuild(blob, fn)


def count_extdefs(blob):
    """Number of EXTDEF entries across all EXTDEF records (global ordinals)."""
    n = 0
    for t, body in _iter_recs(blob):
        if t == 0x8C:
            j = 0
            while j < len(body):
                n += 1
                j += 2 + body[j]
    return n


# ------------------------------------- strict OMF record-chain gate (001-r3)

REC_NAMES = {0x80: "THEADR", 0x82: "LHEADR", 0x84: "COMENT", 0x88: "COMENT2",
             0x8A: "MODEND", 0x8C: "EXTDEF", 0x8E: "TYPDEF", 0x90: "PUBDEF",
             0x92: "GRPDEF2", 0x94: "LINNUM", 0x96: "LNAMES", 0x98: "SEGDEF",
             0x9A: "GRPDEF", 0x9C: "FIXUPP", 0xA0: "LEDATA", 0xA2: "LIDATA",
             0xB0: "COMDEF", 0xB2: "CEXTDEF", 0xB4: "COMDAT", 0xB6: "SYMDBG",
             0xB8: "TYPEDEF"}

_IDX_TARGET = {0: "seg", 1: "grp", 2: "ext", 4: "seg", 5: "seg", 6: "ext",
               7: "ext"}          # fixdata target method -> datum table
_FRM_TARGET = {0: "seg", 1: "grp", 2: "ext"}   # fixdata frame method


def _read_index(body, p):
    """Packed OMF index at p: 1 byte (<0x80) or 2 (high bit continuation).

    Returns (value, next_p) or (None, p) when the bytes run out.
    """
    if p >= len(body):
        return None, p
    if body[p] & 0x80:
        if p + 1 >= len(body):
            return None, p
        return ((body[p] & 0x7F) << 8) | body[p + 1], p + 2
    return body[p], p + 1


def _fixupp_rows(body):
    """Yield (off, kind, row, info) for FIXUPP subrecords.

    Grammar (Ghidra OmfFixupRecord dialect - matches every Borland BCC
    4.5x/TASM 5 member in MATHWL/CWL, and the PROBE.DLL renderings):
      bit7=0            1-byte THREAD subrecord.
      bit7=1            FIXUP: b1 (loc), mpo (offset low byte; offset =
                        (b1&3)<<8|mpo), fd (fixdata), frame datum iff
                        F=0 and frame method < 3, target datum iff T=0
                        (both packed indices), 2-byte displacement iff
                        P=0.  kind: "thread" | "fixup" | "overrun".
    """
    p = 0
    while p < len(body):
        start = p
        b1 = body[p]
        p += 1
        if not (b1 & 0x80):
            yield start, "thread", body[start:p], None
            continue
        if p + 2 > len(body):
            yield start, "overrun", body[start:], None
            return
        fd = body[start + 2]
        p += 2                                  # mpo + fd
        info = {"loc": (b1 >> 2) & 0xF, "off": ((b1 & 3) << 8) | body[start + 1],
                "fd": fd}
        if not (fd & 0x80) and ((fd >> 4) & 7) < 3:
            v, p = _read_index(body, p)
            if v is None:
                yield start, "overrun", body[start:], info
                return
            info["frame"] = v
        if not (fd & 0x08):
            v, p = _read_index(body, p)
            if v is None:
                yield start, "overrun", body[start:], info
                return
            info["target"] = v
        if not (fd & 0x04):
            if p + 2 > len(body):
                yield start, "overrun", body[start:], info
                return
            info["disp"] = body[p] | (body[p + 1] << 8)
            p += 2
        yield start, "fixup", body[start:p], info


def check_obj(blob, name="?"):
    """Strict OMF record-chain gate.  Returns list of FAIL strings.

    Verifies every record boundary, type, length and checksum, the
    FIXUPP subrecord grammar, MODEND termination at EOF, and the
    TLINK /Twd read-time index laws (fixup datum ordinals must exist
    among the EXTDEF/SEGDEF/GRPDEF entries declared SO FAR in the
    stream).  Checksum mismatches are REPORTED (returned via the
    second element) but do not fail: every shipped Borland member
    carries one checksum-invalid case-marker COMENT (e.g. MATHWL
    scantod2 @0x011) that TLINK has accepted for 30 years; the gate
    must reject what TLINK rejects, not what the spec dislikes.
    """
    fails, warns = [], []
    nrec = chkbad = 0
    extdefs = segdefs = grpdefs = 0
    i = 0
    last_t = None
    while i + 3 <= len(blob):
        t = blob[i]
        ln = struct.unpack_from("<H", blob, i + 1)[0]
        nrec += 1
        if i + 3 + ln > len(blob):
            fails.append(f"record {t:#04x} at {i:#x} overruns EOF "
                         f"({i+3+ln} > {len(blob)})")
            break
        rec = blob[i:i + 3 + ln]
        if sum(rec) & 0xFF:
            chkbad += 1
            warns.append(f"chksum @{i:#x} t={t:#04x}")
        if t not in REC_NAMES:
            # vendor-private record (e.g. Borland 0xC6 debug symbols):
            # TLINK skips it by length - every shipped CWL member carries
            # one.  Report, walk on, do not fail.
            warns.append(f"vendor rec {t:#04x}@{i:#x} len {ln}")
            i += 3 + ln
            continue
        last_t = t
        body = rec[3:-1]
        if t == 0x8C:
            j = 0
            while j < len(body) and body[j]:
                j += 2 + body[j]
            if j != len(body):
                fails.append(f"EXTDEF entries malformed at {i:#x}")
            else:
                extdefs += _ext_count(body)
        elif t == 0x98:
            segdefs += 1
        elif t == 0x9A:
            grpdefs += 1
        elif t in (0xA0, 0xA2):
            if len(body) < 3:
                fails.append(f"{REC_NAMES[t]} at {i:#x} body < 3")
            elif body[0] == 0 or body[0] > segdefs:
                fails.append(f"{REC_NAMES[t]} at {i:#x} seg "
                             f"{body[0]} undeclared (have {segdefs})")
        elif t == 0x9C:
            for off, kind, _row, info in _fixupp_rows(body):
                if kind == "overrun":
                    fails.append(f"FIXUPP subrecord overrun at {i:#x}+{off}")
                    break
                if kind != "fixup":
                    continue
                fd = info["fd"]
                if not (fd & 0x80) and ((fd >> 4) & 7) < 3:
                    tbl = _FRM_TARGET.get((fd >> 4) & 7)
                    have = {"seg": segdefs, "grp": grpdefs,
                            "ext": extdefs}.get(tbl, 0)
                    if info.get("frame", 0) > have:
                        fails.append(
                            f"FIXUPP at {i:#x}+{off}: frame datum "
                            f"{info['frame']} > {tbl}s declared ({have})")
                if not (fd & 0x08):
                    tbl = _IDX_TARGET.get(fd & 7)
                    if tbl is not None:
                        have = {"seg": segdefs, "grp": grpdefs,
                                "ext": extdefs}[tbl]
                        if info.get("target", 0) > have:
                            fails.append(
                                f"FIXUPP at {i:#x}+{off}: target datum "
                                f"{info['target']} > {tbl}s declared "
                                f"({have})  [001-r3 law]")
        i += 3 + ln
    else:
        if nrec == 0:
            fails.append("empty object")
        elif last_t != 0x8A:
            fails.append(f"module does not end on MODEND "
                         f"(last type {last_t:#04x})")
    if i != len(blob) and not fails:
        fails.append(f"trailing {len(blob) - i} byte(s) after last record")
    return fails, warns, nrec, chkbad


def _ext_count(body):
    n = j = 0
    while j < len(body):
        n += 1
        j += 2 + body[j]
    return n


def check_obj_path(path, out=print):
    blob = open(path, "rb").read()
    fails, warns, nrec, chkbad = check_obj(blob, name=path)
    if fails:
        for f in fails:
            out(f"  FAIL {path}: {f}")
        return 1
    out(f"  PASS {path}: {nrec} records, {chkbad} chksum-warn")
    return 0


def rewrite_own_data_rows(blob, row_pubs):
    """Re-target seg-1 own-data fixups to datum publics (fd 14 -> fd 56).

    The fd=0x14 rows (frame thread DGROUP, target thread = the module's
    own _DATA SEGDEF, no displacement) bind to THE MODULE'S OWN _DATA
    contribution.  With the code half's declaration zeroed, that base is
    the empty instance at the module-order slot, not the seam - the 16:05
    boot bound all 20 rows exactly 0x3ce4 low (uniform, measured).  The
    proven alternative in this exact Borland dialect is the fd=0x56
    EXTDEF row (the __ctype/__huge_dble rows, same b1 LOC bits, 1-byte
    trail, operand fully replaced by TLINK): bind a public published AT
    the datum by the seam module.  Record shrinks by one byte per row.
    row_pubs: {code-offset-within-seg1: public-name}.
    """
    extidx = {}
    base = count_extdefs(blob)             # global EXTDEF ordinals continue
    recs = list(_iter_recs(blob))
    out = bytearray()
    k = 0
    while k < len(recs):
        t, body = recs[k]
        if t == 0xA0:
            cur_seg, cur_off = body[0], struct.unpack_from("<H", body, 1)[0]
            k += 1
            out += _omf_rec(t, body)
            if k < len(recs) and recs[k][0] == 0x9C:
                ft, fbody = recs[k]
                if cur_seg == 1:
                    fbody = _rewrite_fixupp(fbody, cur_off, row_pubs,
                                            extidx, base)
                out += _omf_rec(ft, fbody)
                k += 1
            continue
        out += _omf_rec(t, body)
        k += 1
    if extidx:
        blob = bytes(out)
        blob = append_extdef(blob, [extidx[i] for i in sorted(extidx)])
        return blob, dict(extidx)
    return bytes(out), dict(extidx)


def _rewrite_fixupp(body, base_off, row_pubs, extidx, base):
    """Walk FIXUPP subrecords; rewrite targeted fd=0x14 rows in place."""
    out = bytearray()
    p = 0
    while p < len(body):
        b1 = body[p]
        if not (b1 & 0x80):
            out.append(b1)
            p += 1
            continue
        hi = b1 & 3
        if p + 3 > len(body):
            out += body[p:]
            break
        mpo = body[p + 1]
        fd = body[p + 2]
        lo = fd & 7
        if lo == 4:
            off = base_off + ((hi << 8) | mpo)
            nm = row_pubs.get(off)
            if nm is not None:
                if nm not in extidx.values():
                    extidx[base + len(extidx) + 1] = nm
                idx = [k for k, v in extidx.items() if v == nm][0]
                assert idx <= 0x7F, "packed EXTDEF index overflow"
                out += bytes([b1, mpo, 0x56, idx])
                p += 5
                continue
            out += bytes([b1, mpo, fd]) + body[p + 3:p + 5]
            p += 5
            continue
        if lo == 6 or (fd & 0x40):
            out += body[p:p + 4]
            p += 4
        elif lo == 2:
            out += body[p:p + 3]
            p += 3
        else:
            out += body[p:]
            break
    return bytes(out)


# public layout of the seam data halves (pinned target DGROUP bases)
DHALF_BASES = {"scantod2": 0x3D6C, "_matherr": 0x3D84, "sqrt": 0x3D92,
               "_pow10": 0x3DA0}
# (001-r4) ONE base public per data-bearing member, published at the
# member's pinned DGROUP base.  The target's own rows are
# own-segidx + LEDATA-image displacement (the compile-time intra-DGROUP
# disp lives in the IMAGE bytes -- measured: image[0x2bf]=04 00 etc.);
# re-targeting every own-data row to the base pub reproduces that
# binding exactly: resolved = base_pub + image_disp.  The v3 per-row
# publics double-counted (pub@base+intra, then + image intra again) and
# with the NUL bug landed at base+intra*0x100+intra.
BASE_PUBS = {"scantod2": "S1FPDSCN00", "_matherr": "S1FPDMTH00",
             "sqrt": "S1FPDSQT00", "_pow10": "S1FPDP1000"}
# {member: {code-offset-in-seg1: base-public-name}} -- the member's own
# fd=0x14 row offsets (fixed member facts), all bound to the base pub.
ROW_PUBS = {
    "scantod2": {0x2BF: "S1FPDSCN00", 0x2C6: "S1FPDSCN00",
                 0x303: "S1FPDSCN00", 0x30A: "S1FPDSCN00",
                 0x381: "S1FPDSCN00"},
    "_matherr": {0x7C: "S1FPDMTH00"},
    "sqrt": {0x1C: "S1FPDSQT00", 0x32: "S1FPDSQT00"},
    "_pow10": {0x1A: "S1FPDP1000", 0x3B: "S1FPDP1000", 0x4A: "S1FPDP1000",
               0x57: "S1FPDP1000", 0x60: "S1FPDP1000", 0x6C: "S1FPDP1000",
               0x78: "S1FPDP1000", 0x84: "S1FPDP1000", 0x90: "S1FPDP1000",
               0x9C: "S1FPDP1000", 0xA8: "S1FPDP1000", 0xB4: "S1FPDP1000",
               0xC2: "S1FPDP1000"},
}
# (001-r4) code-half LEDATA byte patches: the member-generation deltas
# the target's generation does not carry.  scantod2's __ctype row
# (module 0x05e, the test byte [bx+__ctype+1] at seg-1 0x482) carries a
# +1 compile-time displacement the target's member resolves WITHOUT
# (target disp 0x48c5 == __ctype@0x48c5 + 0); patch to 0 for image
# parity.
CODE_PATCHES = {"scantod2": [(0x05E, 0x00)]}


def _fpinit_half(raw):
    """Definitions-only fpinit (S1FPINI2.OBJ).

    The shipped target carries NO fpinit bytes anywhere (its _TEXT 69 B,
    _DATA 'WIN87EM\\0', _INIT_/_EXIT_ halves are all absent - measured),
    yet it carries the WIN87EM modref and the 143 alg3 records.  What
    must therefore exist is exactly the DEFINITIONS: the nine absolute
    FI*QQ publics (frame 0) that the band members' hint rows resolve,
    plus the bare __FPMATH EXTDEF that pulls IMPORT.LIB's win87em
    member (TLINK resolves every EXTDEF; the pull is what creates the
    modref/imptab entry that makes TLINK emit the hint records - probe
    PROBE.DLL renders modrefs [KERNEL, USER, WIN87EM] end-to-end).  All
    four SEGDEFs are zeroed and all LEDATA/FIXUPP dropped: the half
    contributes zero bytes to every segment.
    """
    n = [0]

    def fn(t, body):
        if t in (0xA0, 0x9C):
            return None                       # drop all content
        if t == 0x98:
            n[0] += 1
            nb = bytearray(body)
            nb[1:3] = b"\x00\x00"             # zero every seglen
            return bytes(nb)
        if t == 0x8C:
            ln = body[0]                      # keep only entry 1 = __FPMATH
            return bytes(body[:1 + ln + 1])
        return body

    return _rebuild(raw, fn)


def extract_fpinit(lib, outdir, out=print):
    """Extract CWL.LIB fpinit: verbatim archive + definitions-only half."""
    import hashlib
    import os
    mods = [m for m in census_lib(lib)]
    m = next(x for x in mods if x["theadr"].startswith("pinit.ASM")
             and x["extdefs"][:1] == ["__FPMATH"])
    raw = m["raw"]
    os.makedirs(outdir, exist_ok=True)
    p1 = os.path.join(outdir, "S1FPINIT.OBJ")
    open(p1, "wb").write(raw)
    out(f"  S1FPINIT.OBJ    {len(raw):5d}B  "
        f"md5={hashlib.md5(raw).hexdigest()}  (verbatim; NOT linked)")
    half = _fpinit_half(raw)
    p2 = os.path.join(outdir, "S1FPINI2.OBJ")
    open(p2, "wb").write(half)
    out(f"  S1FPINI2.OBJ    {len(half):5d}B  "
        f"md5={hashlib.md5(half).hexdigest()}  (definitions-only; links)")
    return 0


def extract_members(lib, outdir, out=print):
    """Write the lane-3 member OBJ files into outdir (v2, corr. 001-r1/r3).

    The four data-bearing members are split: <NAME>.OBJ carries the
    _TEXT (wired between C0D and S1STRMEM for the ord-1 band) and
    <NAME>D.OBJ carries ONLY the DGROUP data (wired in the DG seam so
    the data lands at its target DGROUP offsets).  Fixes so far:

    1. (001-r1) Every code half zeroes its non-_TEXT SEGDEF lengths
       (indices intact), so no empty DGROUP instance is materialised
       at the line-2 slot (the 16:05 boot's +186 B class).
    2. Each seg-1 own-data fixup (fd=0x14, target = own segidx, the
       compile-time intra displacement living in the LEDATA IMAGE
       bytes) is re-targeted to the member's ONE base datum public
       (BASE_PUBS, injected at intra 0 by the seam module; fd=0x56
       EXTDEF row, the __ctype shape, boot-proven rendering), so the
       binding is base_pub + image_disp == the target's own-segidx +
       image semantics at the pinned bases 0x3d6c/0x3d84/0x3d92/0x3da0.
       (001-r4) v3's per-row publics double-counted the image disp and
       inject_pubdefs' NUL terminator made TLINK read every offset
       *0x100 -- both retired here.  scantod2's code half additionally
       patches its __ctype row displacement +1 -> +0 (CODE_PATCHES: the
       4.5x generation indexes __ctype+1, the target's resolves without;
       image[0x05e], the seg-1 0x482 site).  S1FPSCND additionally
       swaps its two qNaN words to target order (the r2 DG3D6CT
       amendment, now in-member) so the cell retires.
    3. ldtrunc (linked whole) zeroes its 2-B _DATA declaration and drops
       its content: the shipped carries those two zero bytes at 0x3d6a,
       inside DG3D28T's span; no row references them.

    S1FPSCAN additionally loses its _SCNSEG data record (6 B
    `00 00 23 03 1b 03`): those bytes exist nowhere in the shipped
    MAIN16.DLL.  realcvt2 is NOT extracted (replaced by S1FPRCVT.ASM).

    4. (001-r3) append_extdef inserts the appended EXTDEF record after
       the last existing EXTDEF, NOT before MODEND: TLINK (/Twd)
       validates FIXUPP target ordinals against the EXTDEFs seen so
       far at module-read time; the MODEND insertion made boot 5 die
       with "Bad object file record in module scantod2 near module
       file offset 0x000004D7".  The same round drops the head-copy
       absolute PUBDEFs (__floatconvert/__turboFloat) from the data
       halves - they duplicated the code half's copies at link time.
    """
    import hashlib
    import os
    mods = [m for m in census_lib(lib)]
    SEL = {"ldtrunc": 16, "scantod2": 20, "xcvt": 22, "fbstp": 23,
           "matherr": 26, "pow10d": 27, "_matherr": 30, "sqrt": 65,
           "_pow10": 71, "fftol": 74}
    NAMES = {"ldtrunc": "S1FPLDTR", "scantod2": "S1FPSCAN", "xcvt": "S1FPXCVT",
             "fbstp": "S1FPFBST", "matherr": "S1FPMERR", "pow10d": "S1FPPW10",
             "_matherr": "S1FPMTH1", "sqrt": "S1FPSQRT", "_pow10": "S1FPP10C",
             "fftol": "S1FPFTOL"}
    DNAMES = {"scantod2": "S1FPSCND", "_matherr": "S1FPMTHD",
              "sqrt": "S1FPSQTD", "_pow10": "S1FPP10T"}
    os.makedirs(outdir, exist_ok=True)

    for sub, idx in SEL.items():
        m = mods[idx]
        blob = m["raw"]
        if sub in DNAMES:
            drop = (4,) if sub == "scantod2" else ()
            code, data = split_module(blob, drop_segs=drop)
            assert data, sub
            code = zero_noncode_segdefs(code)
            # The data half inherits the head's SEGDEFs too: without this,
            # S1FPSCND re-declares empty _TEXT(930)/_BSS/_SCNSEG(6) and the
            # _SCNSEG phantom (+6 zero bytes at the DGROUP _SCNSEG slot)
            # resurrects - the same class SCAN v1 produced at 16:05.  Keep
            # only segdef #2 (_DATA, the LEDATA-bearing one); indices stay.
            data = zero_noncode_segdefs(data, code_seg=2)
            rows = dict(ROW_PUBS.get(sub, {}))
            if rows:
                code, _n = rewrite_own_data_rows(code, rows)
            if sub in CODE_PATCHES:
                code = patch_ledata_bytes(code, 1, CODE_PATCHES[sub])
            if sub == "scantod2":
                data = swap_ledata_bytes(data, 2, [(0x0B, 0x0F)])
            data = drop_seg1_pubdefs(data)
            # (001-r4) exactly ONE injected public per member: the base
            # datum at intra 0.  Every own-data row binds it and lets the
            # LEDATA image carry the per-row displacement, matching the
            # target's own-segidx+image row semantics.
            pubs = [(BASE_PUBS[sub], 0)]
            if pubs:
                data = inject_pubdefs(data, 2, pubs)
            for path, part in ((NAMES[sub] + ".OBJ", code),
                               (DNAMES[sub] + ".OBJ", data)):
                open(os.path.join(outdir, path), "wb").write(part)
                out(f"  {path:16s} {len(part):5d}B  "
                    f"md5={hashlib.md5(part).hexdigest()}")
            continue
        else:
            pass                                # code-only members: verbatim
        path = os.path.join(outdir, NAMES[sub] + ".OBJ")
        open(path, "wb").write(blob)
        out(f"  {path:16s} {len(blob):5d}B  "
            f"md5={hashlib.md5(blob).hexdigest()}")
    return 0


# ---------------------------------------------------------------- main

def verify_extract(lib, outdir):
    """Host-side gate over the v2 extract outputs (no VM, no TLINK).

    Asserts, per emitted OBJ:
      S1FP*.OBJ code halves  - _TEXT image byte-identical to the lib
                               member; every non-code SEGDEF len 0; no
                               fd=0x14 rows left in seg-1 FIXUPPs.
      S1FP*D.OBJ data halves - PUBDEF entries present at the pinned
                               offsets; S1FPSCND image byte-equal to the
                               shipped span [0x3d6c,0x3d84).
      S1FPINI2.OBJ           - zero lengths everywhere, no LEDATA,
                               EXTDEF == [__FPMATH], FI*QQ PUBDEFs kept.
    """
    import hashlib
    import os
    ok = True
    mods = [m for m in census_lib(lib)]
    SEL = {"ldtrunc": 16, "scantod2": 20, "xcvt": 22, "fbstp": 23,
           "matherr": 26, "pow10d": 27, "_matherr": 30, "sqrt": 65,
           "_pow10": 71, "fftol": 74}
    NAMES = {"ldtrunc": "S1FPLDTR", "scantod2": "S1FPSCAN", "xcvt": "S1FPXCVT",
             "fbstp": "S1FPFBST", "matherr": "S1FPMERR", "pow10d": "S1FPPW10",
             "_matherr": "S1FPMTH1", "sqrt": "S1FPSQRT", "_pow10": "S1FPP10C",
             "fftol": "S1FPFTOL"}
    REWRITTEN = {"S1FPSCAN", "S1FPMTH1", "S1FPSQRT", "S1FPP10C"}

    def segdef_lens(blob):
        out, n = [], 0
        for t, body in _iter_recs(blob):
            if t == 0x98:
                n += 1
                out.append((n, struct.unpack_from("<H", body, 1)[0]))
        return out

    def seg1_image(blob):
        img = bytearray()
        for t, body in _iter_recs(blob):
            if t == 0xA0 and body[0] == 1:
                off = struct.unpack_from("<H", body, 1)[0]
                if len(img) < off + len(body) - 3:
                    img.extend(b"\x00" * (off + len(body) - 3 - len(img)))
                img[off:off + len(body) - 3] = body[3:]
        return bytes(img)

    def has_fd14(blob):
        n = [0]

        def fn(t, body):
            if t == 0x9C:
                p = 0
                while p < len(body):
                    b1 = body[p]
                    if not (b1 & 0x80):
                        p += 1
                        continue
                    if p + 3 > len(body):
                        break
                    lo = body[p + 2] & 7
                    if lo == 4:
                        n[0] += 1
                        p += 5
                    elif lo == 6 or (body[p + 2] & 0x40):
                        p += 4
                    elif lo == 2:
                        p += 3
                    else:
                        break
            return body

        _rebuild(blob, fn)
        return n[0]

    for sub, idx in SEL.items():
        code = open(os.path.join(outdir, NAMES[sub] + ".OBJ"), "rb").read()
        src = bytearray(mods[idx]["segs"][1])
        # (001-r4) CODE_PATCHES are sanctioned image deltas (member-
        # generation parity fixes): apply them to the expectation first.
        for off, val in CODE_PATCHES.get(sub, ()):
            src[off] = val
        if seg1_image(code) != bytes(src):
            print(f"  FAIL {NAMES[sub]}: _TEXT image drifted")
            ok = False
        bad = [(n, l) for n, l in segdef_lens(code) if n != 1 and l]
        if bad:
            print(f"  FAIL {NAMES[sub]}: non-code segdef lens {bad}")
            ok = False
        if NAMES[sub] in REWRITTEN and has_fd14(code):
            print(f"  FAIL {NAMES[sub]}: fd14 rows remain")
            ok = False
        if NAMES[sub] in REWRITTEN:
            extn = []
            for t, body in _iter_recs(code):
                if t == 0x8C:
                    j = 0
                    while j < len(body):
                        ln = body[j]
                        extn.append(body[j + 1:j + 1 + ln].decode())
                        j += 2 + ln
            got = {}
            for t, body in _iter_recs(code):
                if t != 0x9C:
                    continue
                p = 0
                while p < len(body):
                    b1 = body[p]
                    if not (b1 & 0x80):
                        p += 1
                        continue
                    if p + 3 > len(body):
                        break
                    lo = body[p + 2] & 7
                    if lo == 4:
                        p += 5
                    elif lo == 6 or (body[p + 2] & 0x40):
                        if body[p + 2] == 0x56:
                            got[(b1 & 3) << 8 | body[p + 1]] = \
                                extn[body[p + 3] - 1]
                        p += 4
                    elif lo == 2:
                        p += 3
                    else:
                        break
            want = dict(ROW_PUBS[sub])
            gotw = {off: got.get(off) for off in want}
            if gotw != want:
                print(f"  FAIL {NAMES[sub]}: fd56 rows {gotw} != {want}")
                ok = False

    DNAMES = {"scantod2": "S1FPSCND", "_matherr": "S1FPMTHD",
              "sqrt": "S1FPSQTD", "_pow10": "S1FPP10T"}
    DDATA = {"scantod2": 24, "_matherr": 14, "sqrt": 13, "_pow10": 128}
    # (001-r4) exactly ONE injected public per data half: the base datum
    # at intra 0 (no NUL terminator in the entry -- [len][name][off:2]).
    for sub in DNAMES:
        tgt_offs = [0]
        half = open(os.path.join(outdir, DNAMES[sub] + ".OBJ"), "rb").read()
        lens = [l for _n, l in segdef_lens(half)]
        if len(lens) < 2 or lens[1] != DDATA[sub] or any(l for l in lens[:1] + lens[2:]):
            print(f"  FAIL {DNAMES[sub]}: segdef lens {lens} "
                  f"!= [_TEXT 0, _DATA {DDATA[sub]}, rest 0]")
            ok = False
        pubs = []
        for t, body in _iter_recs(half):
            if t == 0x90 and body[0] == 0 and body[1] == 2:
                j = 2
                while j < len(body):
                    ln = body[j]
                    nm = body[j + 1:j + 1 + ln].decode()
                    j += 1 + ln
                    off = struct.unpack_from("<H", body, j)[0]
                    j += 2
                    pubs.append((nm, off))
        got = sorted(off for _nm, off in pubs)
        if got != sorted(tgt_offs):
            print(f"  FAIL {DNAMES[sub]}: pub offsets {got} != {sorted(tgt_offs)}")
            ok = False
        elif [nm for nm, _o in pubs] != [BASE_PUBS[sub]]:
            print(f"  FAIL {DNAMES[sub]}: pub name {[nm for nm, _o in pubs]} "
                  f"!= {[BASE_PUBS[sub]]}")
            ok = False

    # S1FPSCND image == shipped [0x3d6c,0x3d84)
    shipped = None
    for cand in ("iso_extract/MAIN16.DLL",):
        if os.path.exists(cand):
            d = open(cand, "rb").read()
            ne = struct.unpack_from("<I", d, 0x3C)[0]
            w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
            sfo, slen = struct.unpack_from("<HH", d, ne + w(0x22) + 56 * 8)
            shipped = d[sfo * 512:sfo * 512 + slen]
    if shipped is not None:
        half = open(os.path.join(outdir, "S1FPSCND.OBJ"), "rb").read()
        img = bytearray()
        for t, body in _iter_recs(half):
            if t == 0xA0 and body[0] == 2:
                img += body[3:]
        if bytes(img) != shipped[0x3D6C:0x3D84]:
            print("  FAIL S1FPSCND: image != shipped [0x3d6c,0x3d84)")
            ok = False

    ini = open(os.path.join(outdir, "S1FPINI2.OBJ"), "rb").read()
    lens = [l for _n, l in segdef_lens(ini)]
    exts, pubs, has_le = [], [], False
    for t, body in _iter_recs(ini):
        if t == 0xA0:
            has_le = True
        if t == 0x8C:
            j = 0
            while j < len(body):
                ln = body[j]
                exts.append(body[j + 1:j + 1 + ln].decode())
                j += 2 + ln
        if t == 0x90:
            j = 4 if (body[0] == 0 and body[1] == 0) else 2
            while j < len(body):
                ln = body[j]
                pubs.append(body[j + 1:j + 1 + ln].decode())
                j += 2 + ln + 1 + 2
    if any(lens) or has_le or exts != ["__FPMATH"]:
        print(f"  FAIL S1FPINI2: lens={lens} ledata={has_le} ext={exts}")
        ok = False
    for nm in ("FIDRQQ", "FIERQQ", "FIWRQQ", "FICRQQ", "FIARQQ", "FISRQQ",
               "FJARQQ", "FJCRQQ", "FJSRQQ"):
        if nm not in pubs:
            print(f"  FAIL S1FPINI2: missing PUBDEF {nm}")
            ok = False

    # 001-r3: strict record-chain gate over EVERY emitted OBJ (the
    # boot-5 hole: --verify checked semantics, not record integrity;
    # TLINK /Twd rejects a FIXUPP whose target EXTDEF ordinal is not
    # yet declared - append_extdef's MODEND insertion was exactly that).
    emitted = sorted(set(list(NAMES.values()) + list(DNAMES.values()) +
                         ["S1FPINIT", "S1FPINI2"]))
    for fn in emitted:
        p = os.path.join(outdir, fn + ".OBJ")
        if not os.path.exists(p):
            continue
        rf, _rw, _rn, _rc = check_obj(open(p, "rb").read())
        for msg in rf:
            print(f"  FAIL {fn}.OBJ: {msg}")
            ok = False

    print("  EXTRACT-VERIFY:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


def main(argv):
    if "--extract" in argv:
        i = argv.index("--extract")
        lib = argv[i + 1]
        rc = extract_members(lib, argv[i + 2])
        cwl = os.path.join(os.path.dirname(lib), "CWL.LIB")
        if os.path.exists(cwl):
            rc |= extract_fpinit(cwl, argv[i + 2])
        return rc
    if "--verify" in argv:
        i = argv.index("--verify")
        return verify_extract(argv[i + 1], argv[i + 2])
    if "--check-obj" in argv:
        rc = 0
        for p in argv[argv.index("--check-obj") + 1:]:
            rc |= check_obj_path(p)
        return rc
    if "--band" in argv:
        i = argv.index("--band")
        rcvt = ".vm/work/SKEL27/OBJ/S1FPRCVT.OBJ"
        rc = band_gate_cli(argv[i + 1], argv[i + 2], rcvt_obj=rcvt)
        print("BAND-GATE:", "PASS" if rc == 0 else "FAIL")
        return rc
    if "--ne" in argv:
        i = argv.index("--ne")
        path = argv[i + 1]
        kw = {}
        if "--expect-total" in argv:
            kw["expect_total"] = int(argv[argv.index("--expect-total") + 1])
        eo = {}
        for a in argv:
            if a.startswith("--expect-ord"):
                k, v = a[len("--expect-ord"):].split("=", 1)
                eo[k] = v
        return ne_report(path, **kw, expect_ord=eo)
    if "--lib" in argv:
        i = argv.index("--lib")
        total = 0
        for m in census_lib(argv[i + 1]):
            if m["hints"] or sum(m["normals"].values()):
                total += render_census(f"lib:{argv[i+1].split('/')[-1]}:{m['theadr']}", m)
        print(f"  lib total hints: {total}")
        return 0
    rc = 0
    for path in argv:
        try:
            (m, d) = census_obj(path)
            render_census(path, m)
        except Exception as e:
            print(f"{path}: ERROR {e}")
            rc = 1
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
