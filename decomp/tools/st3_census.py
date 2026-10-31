#!/usr/bin/env python3
"""st3 census for the landed W1/W2/W3-wired MAIN16 segments (lane St3Scale).

Ground truth: iso_extract/MAIN16.DLL NE fixup tables (target records) vs
the landed cells' parked-debt markers (the G2 ledger). Builds the
provider-public inventory from the wired ASM cells + staged CWL member
OBJs + IMPORT.LIB, then classifies every st3 row:
  call-form  (preceding byte 9a)  -> convertible iff a public exists at
      (t1,t2) in a DIFFERENT physical segment (TLINK same-segment
      far-call law blocks self-seg calls).
  DD-form   (4B slot)            -> convertible iff a public exists
      (self-DD and cross-seg DD both probe-proven: recprobe ord2/ord5).
  import st3 (alg!=0)            -> convertible iff IMPORT.LIB carries
      (modref,ordinal) under a spellable name.
Everything else is mint-needed (spec only).
"""
import glob
import os
import re
import struct
import sys

REPO = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled"
SKEL = os.path.join(REPO, "decomp/skel27")
TARGET = os.path.join(REPO, "iso_extract/MAIN16.DLL")
OBJDIR = os.path.join(REPO, ".vm/work/SKEL27/OBJ")
IMPORTLIB = os.path.join(REPO, ".vm/win31/Win/BORLAND/LIB/IMPORT.LIB")

# ---- wired set: the O<ord>_ cells present in the S27CUT-A.RSP link ----
def wired_ords_from_rsp():
    rsp = open(os.path.join(SKEL, "S27CUT-A.RSP")).read()
    ords = set()
    for m in re.finditer(r"O(\d+)_([0-9A-Fa-f]{4})\.OBJ", rsp):
        ords.add(int(m.group(1)))
    ords.discard(48)  # ord-48 is the Atomic35 lane's ownership, not a wave seg
    return sorted(ords)

# objkt name in RSP -> asm stem (T* cells are not wave-owned; only O<ord>_)

# ---- NE segment table + fixup records (same conventions as fixdiff) ----
SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 2, 5: 4, 6: 4}

def load_ne(path):
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE"
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    cmod = w(0x1E)
    modtab, imptab = w(0x28), w(0x2A)
    shift = 1 << (d[ne + 0x32] or 9)
    mods = []
    for i in range(cmod):
        mo = struct.unpack_from("<H", d, ne + modtab + i * 2)[0]
        n = d[ne + imptab + mo]
        mods.append(d[ne + imptab + mo + 1:ne + imptab + mo + 1 + n]
                    .decode("latin1"))
    segs = {}
    for o in range(1, cseg + 1):
        sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (o - 1) * 8)
        soff = sfo * shift
        e = soff + slen
        cnt = struct.unpack_from("<H", d, e)[0]
        recs = []
        for j in range(cnt):
            f1, f2, off, t1, t2 = struct.unpack_from("<BBHHH", d, e + 2 + j * 8)
            recs.append({"st": f1 & 7, "alg": f2 & 3, "add": bool(f2 & 4),
                         "soff": off, "t1": t1, "t2": t2,
                         "img": d[off + soff:off + soff + SPAN.get(f1 & 7, 2)]})
        segs[o] = {"len": slen, "recs": recs}
    return segs, mods

# ---- cell parser ----------------------------------------------------
R_DB = re.compile(r"^DB\s+(.*)$", re.I)
R_ADDR = re.compile(r";\s*0x([0-9a-f]+)")
R_MARK = re.compile(r"(st3|st5|st2|lob|off|sel)@\s*(import\s+mr(\d+)\s+ord(\d+)|\((\d+),0x([0-9a-f]+)\))\s*(?:IMPORT\s+)?(park\s+@0x([0-9a-f]+)|EMITTED)?", re.I)
R_LABEL = re.compile(r"^([A-Za-z_@?$][\w@?$]*)\s*:\s*$")
R_LABELB = re.compile(r"^([A-Za-z_@?$][\w@?$]*)\s+LABEL\s+(BYTE|WORD)", re.I)
R_PUB = re.compile(r"^PUBLIC\s+(.*)$", re.I)
R_EXTRN = re.compile(r"^EXTRN\s+(.*)$", re.I)
R_SEG = re.compile(r"^([A-Za-z_][\w]*)\s+SEGMENT\b", re.I)
R_CALL = re.compile(r"^(CALL|JMP)\s+FAR\s+PTR\s+([A-Za-z_@?$][\w@?$]*)", re.I)
R_DW = re.compile(r"^DW\s+(SEG|OFFSET)\s+([A-Za-z_@?$][\w@?$]*)", re.I)
R_MOVSEG = re.compile(
    r"^MOV\s+WORD\s+PTR\s+ES:\[BX\+(?:([0-9]+)|([0-9A-Fa-f]+)H)\]\s*,\s*"
    r"SEG\s+([A-Za-z_@?$][\w@?$]*)", re.I)
R_PUSHSEG = re.compile(r"^PUSH\s+SEG\s+([A-Za-z_@?$][\w@?$]*)", re.I)
R_DD = re.compile(r"^DD\s+(?:FAR\s+PTR\s+)?([A-Za-z_@?$][\w@?$]*)", re.I)

def parse_db_operands(s):
    """hex/dec operands, N dup(v) runs -> bytes"""
    out = []
    for tok in s.split(","):
        tok = tok.strip()
        m = re.match(r"^(\d+)\s+dup\(([^)]*)\)$", tok, re.I)
        if m:
            n = int(m.group(1))
            v = parse_db_operands(m.group(2))
            out += v * n
            continue
        m = re.match(r"^([0-9a-f]+)h$", tok, re.I)
        if m:
            out.append(int(m.group(1), 16))
            continue
        if re.match(r"^\d+$", tok):
            out.append(int(tok, 10))
            continue
        if tok == "?":
            out.append(0)
            continue
        raise ValueError(f"DB operand {tok!r}")
    return out

def collect_markers(raw, markers, site_hint, rowkind,
                    row_start=0, row_end=0, row_bytes=b""):
    for mm in R_MARK.finditer(raw):
        state_txt = (mm.group(7) or "").lower()
        state = "emitted" if state_txt == "emitted" else "park"
        if state_txt.startswith("park"):
            soff = int(mm.group(8), 16)
        elif state == "emitted":
            soff = site_hint  # call: operand (start+1); dd/db: row start
        else:
            soff = None       # PROV_DEBT / bare form: resolve within the row
        if mm.group(3):
            markers.append(("st3", "import", int(mm.group(3)),
                            int(mm.group(4)), soff, state,
                            row_start, row_end, row_bytes, mm.group(0)))
        else:
            kind = "import" if state_txt.startswith("import") else "internal"
            markers.append((mm.group(1).lower(), kind,
                            int(mm.group(5)), int(mm.group(6), 16),
                            soff, state, row_start, row_end, row_bytes,
                            mm.group(0)))

def parse_cell(path):
    """-> dict(image, markers, labels, publics, extrns, segnames, rows)"""
    img = bytearray()
    markers = []   # (cls, kind, t1, t2, soff)
    labels, publics, extrns, segnames = {}, [], [], []
    rows = []      # (lineno, kind, payload, img_start)
    desync_at = None
    m0 = re.search(r"cell\s*\[0x([0-9a-f]+),0x([0-9a-f]+)\)",
                   open(path, encoding="latin1").read(400), re.I)
    cell_lo = int(m0.group(1), 16) if m0 else 0
    for ln, raw in enumerate(open(path, encoding="latin1"), 1):
        line = raw.split(";")[0].strip()
        if not line:
            rows.append((ln, "comment", raw.rstrip("\n"), len(img)))
            continue
        try:
            m = R_SEG.match(line)
            if m and "SEGMENT" in line:
                segnames.append(m.group(1))
                rows.append((ln, "other", line, len(img)))
                continue
            m = R_LABELB.match(line)
            if m:
                labels[m.group(1)] = None if desync_at else len(img)
                rows.append((ln, "label", m.group(1), len(img)))
                continue
            m = R_LABEL.match(line)
            if m:
                labels[m.group(1)] = None if desync_at else len(img)
                rows.append((ln, "label", m.group(1), len(img)))
                continue
            m = R_PUB.match(line)
            if m:
                publics += [x.strip() for x in m.group(1).split(",") if x.strip()]
                rows.append((ln, "public", line, len(img)))
                continue
            m = R_EXTRN.match(line)
            if m:
                for item in m.group(1).split(","):
                    nm = item.split(":")[0].strip()
                    if nm:
                        extrns.append(nm)
                rows.append((ln, "extrn", line, len(img)))
                continue
            m = R_DB.match(line)
            if m:
                data = parse_db_operands(m.group(1))
                if not desync_at:
                    rows.append((ln, "db", (tuple(data), raw.rstrip("\n")), len(img)))
                    collect_markers(raw, markers, len(img), "db", len(img),
                                    len(img) + len(data), bytes(data))
                    img += bytearray(data)
                continue
            m = R_CALL.match(line)
            if m:
                if not desync_at:
                    rows.append((ln, "call", (m.group(1).upper(), m.group(2)), len(img)))
                    collect_markers(raw, markers, cell_lo + len(img) + 1, "call")
                    img += bytearray([0x9A, 0, 0, 0, 0])
                continue
            m = R_DD.match(line)
            if m:
                if not desync_at:
                    rows.append((ln, "dd", m.group(1), len(img)))
                    collect_markers(raw, markers, cell_lo + len(img), "dd")
                    img += bytearray([0, 0, 0, 0])
                continue
            m = R_DW.match(line)
            if m:
                if not desync_at:
                    rows.append((ln, "dw", (m.group(1).upper(), m.group(2)), len(img)))
                    img += bytearray([0, 0])
                continue
            # s2b spelling (probe s2b boot-3 EMITTABLE; 002-s2bconv):
            # `MOV WORD PTR ES:[BX+d], SEG name` renders 26 c7 47 d 00 00
            # with a base16 fixup whose record site is start+4; `PUSH SEG
            # name` renders 68 00 00, site start+1. Image bytes equal the
            # parked DB bytes, so image identity is preserved.
            m = R_MOVSEG.match(line)
            if m:
                if not desync_at:
                    d = (int(m.group(1)) if m.group(1) is not None
                         else int(m.group(2), 16))
                    rows.append((ln, "movseg", (d, m.group(3)), len(img)))
                    collect_markers(raw, markers, cell_lo + len(img) + 4,
                                    "movseg")
                    img += bytearray([0x26, 0xC7, 0x47, d, 0, 0])
                continue
            m = R_PUSHSEG.match(line)
            if m:
                if not desync_at:
                    rows.append((ln, "pushseg", m.group(1), len(img)))
                    collect_markers(raw, markers, cell_lo + len(img) + 1,
                                    "pushseg")
                    img += bytearray([0x68, 0, 0])
                continue
            if re.match(r"^([\w@$]+)\s+(ENDS?\b|GROUP\b)", line, re.I) and not re.match(
                    r"^DB\b", line, re.I):
                rows.append((ln, "other", line, len(img)))
                continue
            if re.match(r"^(\.286|\.386|\.MODEL|END\b|NAME\b|ASSUME\b|GROUP\b|\.\w+)", line, re.I):
                rows.append((ln, "other", line, len(img)))
                continue
            # a real mnemonic (non-DB-verbatim cell): byte offsets desync here
            if desync_at is None:
                desync_at = (ln, len(img))
            rows.append((ln, "desync", line, len(img)))
            continue
        except ValueError:
            if desync_at is None:
                desync_at = (ln, len(img))
            rows.append((ln, "desync", line, len(img)))
            continue
    return {"path": path, "img": bytes(img), "markers": markers,
            "labels": labels, "publics": publics, "extrns": extrns,
            "segnames": segnames, "rows": rows, "desync_at": desync_at}

# ---- OMF walker for CWL member OBJs + IMPORT.LIB --------------------
def omf_names(data):
    """returns (segname_of_idx, [(segidx, offset, name)] publics, theadr)"""
    pos = 0
    lnames = [None]  # index from 1; slot0 special
    segdefs = []     # (segname)
    pubs = []
    theadr = ""
    while pos + 3 <= len(data):
        rectype = data[pos]
        reclen = struct.unpack_from("<H", data, pos + 1)[0]
        body = data[pos + 3:pos + 3 + reclen]
        p = 0

        def idx():
            nonlocal p
            b = body[p]
            if b & 0x80:
                v = ((b & 0x7F) << 8) | body[p + 1]
                p += 2
                return v
            p += 1
            return b

        def nstr():
            nonlocal p
            n = body[p]
            p += 1
            s = body[p:p + n].decode("latin1")
            p += n
            return s

        if rectype == 0x8A:  # LNAMES
            try:
                while p < len(body):
                    lnames.append(nstr())
            except IndexError:
                pass
        elif rectype in (0x88, 0x98, 0x99):  # SEGDEF(+32)
            try:
                p += 1  # ACB
                struct.unpack_from("<H", body, p)
                p += 2
                sn = idx()
                segdefs.append(lnames[sn] if sn < len(lnames) else f"?{sn}")
            except IndexError:
                segdefs.append(None)
        elif rectype == 0x90:  # PUBDEF
            try:
                gi = idx()
                si = idx()
                if si == 0:
                    p += 2  # frame
                while p < len(body):
                    nm = nstr()
                    off = struct.unpack_from("<H", body, p)[0]
                    p += 2 + 1  # + type idx
                    pubs.append((si, off, nm))
            except IndexError:
                pass
        elif rectype == 0x80:  # THEADR
            try:
                theadr = nstr() if p < len(body) else theadr
            except IndexError:
                pass
        elif rectype == 0x8C or rectype == 0xB0:  # COMENT / LIDATA skip
            pass
        pos += 3 + reclen
        if rectype == 0x4E:  # MODEND
            break
    return segdefs, pubs, theadr

def lib_members(path):
    d = open(path, "rb").read()
    assert d[:8] == b"\xF0\x0A" + b"".ljust(6) or True
    pos = 0
    out = []
    while pos + 3 <= len(d):
        rectype = d[pos]
        reclen = struct.unpack_from("<H", d, pos + 1)[0]
        if rectype == 0xF0:  # library header
            pos += 3 + reclen
            continue
        if rectype == 0x80:  # THEADR = member boundary
            member = d[pos:pos + 3 + reclen]
            end = d.find(b"\x8a\x00\x00\x00\x4e", pos)  # lazy MODEND probe
            # walk records until MODEND (0x4E)
            q = pos
            bodyb = b""
            while q + 3 <= len(d):
                rt = d[q]
                rl = struct.unpack_from("<H", d, q + 1)[0]
                bodyb += d[q:q + 3 + rl]
                q += 3 + rl
                if rt == 0x4E:
                    break
            out.append(bodyb)
            pos = q
            continue
        pos += 3 + reclen
    return out

def segname_to_ord(segname, theadr=""):
    if not segname:
        return None
    s = segname.upper()
    m = re.match(r"^SEG(\d+)", s)
    if m:
        return int(m.group(1))
    if s == "_TEXT":
        return 1
    if s in ("_DATA", "FAR_DATA") or s.startswith("DG"):
        return 57
    return None

# ---- main -----------------------------------------------------------
def main():
    ords = wired_ords_from_rsp()
    print(f"wired wave ords ({len(ords)}): {ords}")
    segs, modrefs = load_ne(TARGET)
    print(f"NE cseg={len(segs)} modrefs={modrefs}")

    # target st3 truth
    tgt = {}   # (ord, soff) -> rec
    for o, sd in segs.items():
        for r in sd["recs"]:
            if r["st"] == 3:
                tgt[(o, r["soff"])] = r
    st3_by_ord = {}
    for (o, soff), r in tgt.items():
        st3_by_ord.setdefault(o, []).append(r)
    pop = {o: len(v) for o, v in sorted(st3_by_ord.items())}
    print("target st3 per ord:", pop)
    in_scope = {o: pop.get(o, 0) for o in ords}
    print(f"in-scope (wired wave ords) st3 total: {sum(in_scope.values())}")

    # parse cells
    cells = {}
    for o in ords:
        for path in sorted(glob.glob(os.path.join(SKEL, f"O{o}_*.ASM"))):
            try:
                c = parse_cell(path)
            except ValueError as e:
                print(f"PARSE FAIL {e}")
                sys.exit(1)
            key = os.path.basename(path)
            c["ord"] = o
            cells[key] = c

    # resolve siteless (PROV_DEBT-form) st3 markers within their row spans
    resolved, unresolved = 0, 0
    for key, c in cells.items():
        o = c["ord"]
        want = {(r["soff"]): r for r in st3_by_ord.get(o, [])}
        bytuple = {}
        for soff, r in want.items():
            bytuple.setdefault((r["t1"], r["t2"]), []).append(soff)
        bound = set()
        for mi, (cls, kind, t1, t2, soff, state, rs, re_, rb, _raw) in \
                enumerate(c["markers"]):
            if cls != "st3" or soff is not None:
                continue
            cands = sorted(s for s in bytuple.get((t1, t2), [])
                           if rs <= s < re_ and s not in bound
                           and rb[s - rs:s - rs + 4] == b"\xff\xff\x00\x00")
            if cands:
                c["markers"][mi] = (cls, kind, t1, t2, cands[0], "park",
                                    rs, re_, rb, _raw)
                bound.add(cands[0])
                resolved += 1
            else:
                unresolved += 1
    print(f"siteless markers resolved: {resolved}, unresolved: {unresolved}")

    # validate markers vs target records (st3 1:1 per cell span)
    mism = 0
    emitted_ops = {}  # (ord, soff) -> provider name from call/dd op rows
    for key, c in cells.items():
        o = c["ord"]
        for ln, kind, payload, off in c["rows"]:
            if kind == "call":
                emitted_ops[(o, off + 1)] = payload[1]
            elif kind == "dd":
                emitted_ops[(o, off)] = payload
        m = re.search(r"cell\s*\[0x([0-9a-f]+),0x([0-9a-f]+)\)",
                      open(c["path"], encoding="latin1").read(400), re.I)
        if not m:
            print(f"NO-SPAN {key}")
            mism += 1
            continue
        lo, hi = int(m.group(1), 16), int(m.group(2), 16)
        c["span"] = (lo, hi)
        want = {(o, r["soff"]): r for r in st3_by_ord.get(o, [])
                if lo <= r["soff"] < hi}
        got = {}
        for cls, kind, t1, t2, soff, state, rs, re_, rb, _raw in c["markers"]:
            if cls != "st3":
                continue
            assert soff is not None, f"{key}: unresolved marker {t1},{t2:#x}"
            got[soff] = (kind, t1, t2, state)
        unmarked = 0
        for (wo, wsoff), r in want.items():
            if wsoff not in got:
                # ledger gap: the raw placeholder bytes sit unmarked in-cell
                c["markers"].append(("st3", "internal" if r["alg"] == 0
                                     else "import", r["t1"], r["t2"], wsoff,
                                     "park", wsoff, wsoff + 4, b"", 
                                     "st3@ LEDGER-GAP (004-st3-scale)"))
                unmarked += 1
        if unmarked:
            c["unmarked"] = unmarked
        for soff, (kind, t1, t2, state) in got.items():
            r = want.get((o, soff))
            if r is None:
                print(f"LEDGER-EXTRA {key} st3 site 0x{soff:04x} not in target")
                mism += 1
            elif kind == "import":
                if r["alg"] == 0 or r["t1"] != t1 or r["t2"] != t2:
                    print(f"LEDGER-IMPORT-MISMATCH {key} 0x{soff:04x} "
                          f"mr/ord {t1}/{t2} vs {r}")
                    mism += 1
            else:
                if r["alg"] != 0 or r["t1"] != t1 or r["t2"] != t2:
                    print(f"LEDGER-MISMATCH {key} 0x{soff:04x} tgt "
                          f"({t1},0x{t2:x}) vs {r}")
                    mism += 1
            if state == "emitted" and (o, soff) not in emitted_ops:
                print(f"EMITTED-NO-OP {key} 0x{soff:04x}")
                mism += 1
        for (wo, wsoff), r in want.items():
            if wsoff not in got:
                print(f"LEDGER-MISSING {key} target st3 @0x{wsoff:04x} "
                      f"t1={r['t1']} t2=0x{r['t2']:x} alg={r['alg']} unmarked")
                mism += 1
    print(f"ledger validation: {mism} mismatches; "
          f"{len(emitted_ops)} emitted op sites")

    # ---------------- provider inventory ----------------
    # A. @Op-pinned publics: tuple encoded in the name (cell-source truth;
    #    includes the DClass mint union landed 03:00-03:20 + W3C cells).
    # B. plain-name publics: address oracle = the linked MAP.
    # C. imports: IMPORT.LIB.
    rsp = open(os.path.join(SKEL, "S27CUT-A.RSP")).read()
    stems = sorted(set(re.findall(r"SKEL27.OBJ.([A-Z0-9_]+)\.OBJ", rsp)))
    providers = {}   # (ord, off) -> true OMF name
    prov_src = {}
    for st in stems:
        ap = os.path.join(SKEL, st + ".ASM")
        if not os.path.exists(ap):
            continue
        try:
            c = parse_cell(ap)
        except ValueError as e:
            print(f"PROVIDER-PARSE-FAIL {st}: {e}")
            continue
        for pub in c["publics"]:
            mp = re.match(r"@Op(\d+)_([0-9a-fA-F]+)", pub)
            if mp:
                tup = (int(mp.group(1)), int(mp.group(2), 16))
                providers.setdefault(tup, pub)
                prov_src.setdefault(tup, st)
    # B. MAP oracle for plain names
    mappath = os.path.join(REPO, ".vm/work/SKEL27/MAIN16.MAP")
    mapseg = {}
    for ln in open(mappath, encoding="latin1", errors="replace"):
        m = re.match(r"\s*([0-9A-Fa-f]{4}):([0-9A-Fa-f]{4})\s+([0-9A-Fa-f]+H)\s+"
                     r"(\S+)\s+(\S+)\s*$", ln)
        if m:
            name = m.group(4).upper()
            mo = re.match(r"SEG(\d+)", name)
            if mo:
                mapseg[int(m.group(1), 16)] = int(mo.group(1))
            elif name == "_TEXT":
                mapseg[int(m.group(1), 16)] = 1
            elif name in ("DGROUP", "_DATA", "_BSS", "NULL", "_INIT_",
                          "_EXIT_", "_CVTSEG", "_SCNSEG", "_FPSEG",
                          "_CONST", "_FARDATA", "_FARBSS", "_INITEND_",
                          "_EXITEND_", "_BSSEND", "BEGDATA", "DATA", "BSS",
                          "INITDATA", "EXITDATA", "FAR_DATA", "FAR_BSS"):
                mapseg[int(m.group(1), 16)] = 57
    map_by_name = {}
    seg53_pubs = set()
    for ln in open(mappath, encoding="latin1", errors="replace"):
        m = re.match(r"\s*([0-9A-Fa-f]{4}):([0-9A-Fa-f]{4})\s+(\S+)\s*$", ln)
        if not m:
            continue
        si = int(m.group(1), 16)
        o = mapseg.get(si)
        if o is None:
            continue
        nm = m.group(3)
        if o == 53:
            seg53_pubs.add((o, int(m.group(2), 16)))
        map_by_name.setdefault(nm, (o, int(m.group(2), 16)))
        map_by_name.setdefault(nm.lower(), (o, int(m.group(2), 16)))
    for st in stems:
        ap = os.path.join(SKEL, st + ".ASM")
        if not os.path.exists(ap):
            continue
        for ln in open(ap, encoding="latin1"):
            m = re.match(r"\s*PUBLIC\s+(.+)", ln, re.I)
            if not m:
                continue
            for pub in m.group(1).split(";")[0].split(","):
                pub = pub.strip()
                if not pub or re.match(r"@Op\d+_", pub):
                    continue
                tup = map_by_name.get(pub) or map_by_name.get(pub.lower())
                if tup is None and pub.startswith("@"):
                    # TLINK demangles @Name$... to "name(signature)"
                    core = pub[1:].split("$")[0].lower()
                    hits = {t for n, t in map_by_name.items()
                            if n.startswith(core + "(")}
                    if len(hits) == 1:
                        tup = next(iter(hits))
                    elif len(hits) > 1:
                        print(f"PROVIDER-PLAIN-AMBIG {st}: {pub} -> "
                              f"{sorted(hits)}")
                if tup is None:
                    print(f"PROVIDER-PLAIN-UNMAPPED {st}: {pub}")
                    continue
                providers.setdefault(tup, pub)
                prov_src.setdefault(tup, st + ":MAP")
    print(f"providers: {len(providers)} tuples "
          f"(pinned+MAP; SEG53C lot: {len(seg53_pubs)})")

    import json as _json
    _json.dump({f"{o}:{x:04x}": n for (o, x), n in sorted(providers.items())},
               open("/private/tmp/st3/providers.json", "w"), indent=0)

    # ---------------- classification ----------------
    import_names = _json.load(open("/private/tmp/st3/importlib.json"))
    imp_by_key = {}
    for k, v in import_names.items():
        mo_, or_ = k.split("!")
        key = (mo_, int(or_))
        cur = imp_by_key.get(key)
        # prefer plain API-looking names over __MOD_/__A_ aliases
        def bad(s):
            return s.startswith("__MOD_") or s.startswith("__A_")
        if cur is None or (bad(cur) and not bad(v)) or (
                not bad(cur) and not bad(v) and len(v) < len(cur)):
            imp_by_key[key] = v
    modrefs = [m.upper() for m in modrefs]

    conv, mint, perm, impfree = [], [], [], []
    for key, c in sorted(cells.items()):
        o = c["ord"]
        lo, hi = c.get("span", (0, 0))
        for (cls, kind, t1, t2, soff, state, rs, re_, rb, _raw) in c["markers"]:
            if cls != "st3" or state != "park":
                continue
            # call vs DD from the cell image (cell-relative offset!)
            rel = soff - lo
            form = "call" if 0 < rel < len(c["img"]) and \
                c["img"][rel - 1] == 0x9A else "dd"
            # sanity: a true dd slot must sit on ff ff 00 00
            if form == "dd" and 0 <= rel <= len(c["img"]) - 4 and \
                    c["img"][rel:rel + 4] != b"\xff\xff\x00\x00":
                form = "ODD"
            rec = tgt.get((o, soff))
            if rec is None:
                print(f"CLASS-NO-REC {key} 0x{soff:04x}")
                continue
            if rec["alg"] != 0:
                nm = imp_by_key.get((modrefs[rec["t1"] - 1], rec["t2"]))
                row = (key, soff, form, f"{modrefs[rec['t1'] - 1]}!{rec['t2']}",
                       nm)
                (impfree if nm else mint).append(row + ("import",))
                continue
            selfseg = (rec["t1"] == o)
            tup = (rec["t1"], rec["t2"])
            if form == "ODD":
                mint.append((key, soff, form, tup,
                             f"non-placeholder st3 form rel={rel:#x}"))
                continue
            if form == "call" and selfseg:
                perm.append((key, soff, form, tup, providers.get(tup)))
            elif tup in providers and tup not in seg53_pubs:
                conv.append((key, soff, form, tup, providers[tup]))
            elif tup in providers:  # provider in the SEG53C parking lot
                mint.append((key, soff, form, tup,
                             providers[tup] + " [SEG53C-vacate-coupled]"))
            else:
                mint.append((key, soff, form, tup, None))
    print(f"\nCLASSIFICATION: convert(zero-mint) {len(conv)}, "
          f"import-free {len(impfree)}, mint-needed {len(mint)}, "
          f"self-seg-call permanent {len(perm)}")
    _json.dump({"convert": [list(map(str, r)) for r in conv],
                "import": [list(map(str, r)) for r in impfree],
                "mint": [list(map(str, r)) for r in mint],
                "perm": [list(map(str, r)) for r in perm]},
               open("/private/tmp/st3/classify.json", "w"), indent=0)
    from collections import Counter
    print("\nconvert by ord:",
          dict(sorted(Counter(int(k.split('_')[0][1:]) for k, *_ in conv)
                      .items())))
    print("mint by target ord:",
          dict(sorted(Counter(t[3][0] for t in mint).items())))
    sys.exit(0)

if __name__ == "__main__":
    main()
