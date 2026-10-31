#!/usr/bin/env python3
"""gen_m16tail.py — the 002-m16-tail record program (org run 20261024-1400).

Priority A: seg-57 DGROUP's 22 missing st3 POINTER rows
  - DG2C90T  x13 -> ord-47 method-dispatch ladder (mints @Op47_114c..132e)
  - DG4EB8AT x5  -> CRT SE-table head  (mints @Op1_376c/37ea/3fec/4a40/4a9a)
  - DG4EB8BT x3  -> CRT SE-table tail  (mints @Op1_5d1c/3843/4000)
  - DG4F06XT x1  -> CRT 14th SE entry  (mint  @Op1_4bc0)
Priority B1: ord-53's 138 target-only st3 DD rows (fixdiff --ord 53)
  - conversions in the ten O53_* cells (site -> DD FAR PTR provider)
  - 30 provider mints at exact iso offsets in the owning target cells,
    plus 11 zero-mint conversions through existing publics.

LAWS (decomp/REBUILD.md sessions 36-41):
  - image-neutral mints = cross-seg DD slots ONLY; DD FAR PTR is the
    fold-proof st3 emission (fixpar-2026-10-23 record law).
  - mints at exact iso offsets; generators refuse overwrite (every edit
    re-verifies the touched rows' placeholder bytes against this plan).
  - same-cell targets need no EXTRN (TASM resolves in-module; the
    DG3D28T sDOMAIN law); cross-cell targets get EXTRN name:FAR housed
    after .286 / before SEGMENT.
  - parked marker clauses survive row splits with their owning segment;
    converted sites flip to EMITTED (m16tail).

Every edit is byte-count-neutral; obj_gate --asm + pad_check + fixdiff
are the gates.  Usage: `python3 gen_m16tail.py` (dry) | `--apply`.
"""
import os
import re
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SKEL = os.path.join(REPO, "src2", "skel27")
ISO = os.path.join(REPO, "iso_extract", "MAIN16.DLL")
CAND = os.path.join(REPO, ".vm", "work", "SKEL27", "MAIN16.DLL")
DRY = "--apply" not in sys.argv
B2ONLY = "--b2only" in sys.argv

# --------------------------------------------------------------------------
# Priority A plans (hand-derived from fixdiff --ord 57; verified vs iso).
A_MINTS = [
    ("O47_10EE.ASM", 47, 0x114C, "@Op47_114c$qnv"),
    ("O47_10EE.ASM", 47, 0x1175, "@Op47_1175$qnv"),
    ("O47_10EE.ASM", 47, 0x119E, "@Op47_119e$qnv"),
    ("O47_10EE.ASM", 47, 0x11C7, "@Op47_11c7$qnv"),
    ("O47_10EE.ASM", 47, 0x11F0, "@Op47_11f0$qnv"),
    ("O47_10EE.ASM", 47, 0x1219, "@Op47_1219$qnv"),
    ("O47_10EE.ASM", 47, 0x1242, "@Op47_1242$qnv"),
    ("O47_10EE.ASM", 47, 0x126B, "@Op47_126b$qnv"),
    ("O47_10EE.ASM", 47, 0x1292, "@Op47_1292$qnv"),
    ("O47_10EE.ASM", 47, 0x12B9, "@Op47_12b9$qnv"),
    ("O47_12E0.ASM", 47, 0x12E0, "@Op47_12e0$qnv"),
    ("O47_12E0.ASM", 47, 0x1307, "@Op47_1307$qnv"),
    ("O47_12E0.ASM", 47, 0x132E, "@Op47_132e$qnv"),
    ("S1REAL.ASM",   1, 0x376C, "@Op1_376c$qnv"),
    ("S1REAL.ASM",   1, 0x37EA, "@Op1_37ea$qnv"),
    ("S1REAL.ASM",   1, 0x3843, "@Op1_3843$qnv"),
    ("S1HEAPA.ASM",  1, 0x3FEC, "@Op1_3fec$qnv"),
    ("S1HEAPA.ASM",  1, 0x4000, "@Op1_4000$qnv"),
    ("S1EXITB.ASM",  1, 0x4A40, "@Op1_4a40$qnv"),
    ("S1EXITB.ASM",  1, 0x4A7B, "@Op1_4a7b$qnv"),
    ("S1EXITB.ASM",  1, 0x4A9A, "@Op1_4a9a$qnv"),
    ("S1EXITC.ASM",  1, 0x4AE8, "@Op1_4ae8$qnv"),
    ("S1EXITC.ASM",  1, 0x4BC0, "@Op1_4bc0$qnv"),
    ("S1TIMEB.ASM",  1, 0x5D1C, "@Op1_5d1c$qnv"),
]
A_CONV = (
    [("DG2C90T.ASM", 0x2C90 + 4 * i, nm, 47, off)
     for i, (off, nm) in enumerate([
        (0x114C, "@Op47_114c$qnv"), (0x1175, "@Op47_1175$qnv"),
        (0x119E, "@Op47_119e$qnv"), (0x11C7, "@Op47_11c7$qnv"),
        (0x11F0, "@Op47_11f0$qnv"), (0x1219, "@Op47_1219$qnv"),
        (0x1242, "@Op47_1242$qnv"), (0x126B, "@Op47_126b$qnv"),
        (0x1292, "@Op47_1292$qnv"), (0x12B9, "@Op47_12b9$qnv"),
        (0x12E0, "@Op47_12e0$qnv"), (0x1307, "@Op47_1307$qnv"),
        (0x132E, "@Op47_132e$qnv")])]
    + [("DG4EB8AT.ASM", 0x4EC0, "@Op1_376c$qnv", 1, 0x376C),
       ("DG4EB8AT.ASM", 0x4EC6, "@Op1_37ea$qnv", 1, 0x37EA),
       ("DG4EB8AT.ASM", 0x4ECC, "@Op1_3fec$qnv", 1, 0x3FEC),
       ("DG4EB8AT.ASM", 0x4ED2, "@Op1_4a40$qnv", 1, 0x4A40),
       ("DG4EB8AT.ASM", 0x4ED8, "@Op1_4a9a$qnv", 1, 0x4A9A),
       ("DG4EB8BT.ASM", 0x4EE4, "@Op1_5d1c$qnv", 1, 0x5D1C),
       ("DG4EB8BT.ASM", 0x4EF6, "@Op1_3843$qnv", 1, 0x3843),
       ("DG4EB8BT.ASM", 0x4EFC, "@Op1_4000$qnv", 1, 0x4000),
       ("DG4F06XT.ASM", 0x4F08, "@Op1_4bc0$qnv", 1, 0x4BC0)]
)
# Zero-mint conversions through existing landed publics (cand-MAP verified):
# (t2, t1) -> provider name as it reads in the owning cell.
B1_PROVIDED = {
    (0x47C9, 1): "SCOPY@",
    (0x18FA, 21): "@Op21_18fa$qnv",
    (0x1962, 21): "@Op21_1962$qnv",
    (0x19CE, 21): "@Op21_19ce$qnv",
    (0x2C2B, 44): "@Op44_2c2b$qnv",
    (0x1821, 51): "@Op51_1821$qnv",
    (0x1849, 51): "@Op51_1849$qnv",
    (0x1871, 51): "@Op51_1871$qnv",
    (0x1E72, 51): "@Op51_1e72$qnv",
    (0x0CB2, 53): "@Op53_0cb2$qnv",
}
# Priority B2: the target-only st2 add=1 rows (S2B class, boot-proven
# spellings; img 00 00). SESSION-41 FOLD LAW: same-module SEG targets fold
# at TLINK — only the cross-cell EXTDEF spelling emits. Landed = the 12
# cross-cell rows; the 8 same-module rows (O53_06FB x4 -> own mints,
# O53_13C0 x2 -> own 0x1676, O53_19B9 x2 -> own 0x1cbb) stay PARKED.
# (cell, operand site, spelling, name, t1, t2)
B2_MINTS = [
    ("O53_06FB.ASM", 53, 0x09A7, "@Op53_09a7$qnv"),
    ("O53_06FB.ASM", 53, 0x0947, "@Op53_0947$qnv"),
    ("O53_13C0.ASM", 53, 0x1676, "@Op53_1676$qnv"),
    ("O8_190F.ASM",   8, 0x19D1, "@Op8_19d1$qnv"),
    ("O8_190F.ASM",   8, 0x1A05, "@Op8_1a05$qnv"),
    ("O8_1A20.ASM",   8, 0x1BBF, "@Op8_1bbf$qnv"),
    ("O8_1A20.ASM",   8, 0x1BF3, "@Op8_1bf3$qnv"),
]
B2_CONV = [
    ("O53_025C.ASM", 0x0319, "store", "@Op53_09a7$qnv", 53, 0x09A7),
    ("O53_025C.ASM", 0x02AE, "store", "@Op53_09a7$qnv", 53, 0x09A7),
    ("O53_04D4.ASM", 0x053A, "store", "@Op53_0947$qnv", 53, 0x0947),
    ("O53_04D4.ASM", 0x059B, "store", "@Op53_0947$qnv", 53, 0x0947),
    ("O53_0A00.ASM", 0x0C60, "store", "@Op53_1676$qnv", 53, 0x1676),
    ("O53_0A00.ASM", 0x0C6E, "store", "@Op53_1676$qnv", 53, 0x1676),
    ("O53_0CB2.ASM", 0x0CDB, "store", "@Op53_1676$qnv", 53, 0x1676),
    ("O53_0CB2.ASM", 0x0CE9, "store", "@Op53_1676$qnv", 53, 0x1676),
    ("O53_10A5.ASM", 0x11CC, "push",  "@Op8_1bf3$qnv",   8, 0x1BF3),
    ("O53_10A5.ASM", 0x11E7, "push",  "@Op8_1bbf$qnv",   8, 0x1BBF),
    ("O53_13C0.ASM", 0x152A, "push",  "@Op8_1a05$qnv",   8, 0x1A05),
    ("O53_13C0.ASM", 0x1545, "push",  "@Op8_19d1$qnv",   8, 0x19D1),
]
# PARKED (fold law): (0x0669,0x6cb,0x7a0,0x844 -> own-cell @Op53_08e7/08d7),
# (0x14a2,0x14b0 -> own-cell @Op53_1676), (0x1990,0x19e2 -> own-cell
# @Op53_1cbb); mints @Op53_08d7/08e7/1cbb intentionally NOT minted.
# site -> (disp, spelling) for the s2b rows (measured off the iso image),
# keyed by OPERAND site; B2_CUTS = the same keyed by INSTRUCTION start.
B2_DISP = {0x0319: (2, "store"), 0x02AE: (2, "store"), 0x053A: (2, "store"),
           0x059B: (2, "store"), 0x0669: (2, "store"), 0x06CB: (2, "store"),
           0x07A0: (2, "store"), 0x0844: (2, "store"), 0x0C60: (2, "store"),
           0x0C6E: (0x1A, "store"), 0x0CDB: (2, "store"), 0x0CE9: (0x1A, "store"),
           0x11CC: (0, "push"), 0x11E7: (0, "push"), 0x14A2: (2, "store"),
           0x14B0: (0x1A, "store"), 0x152A: (0, "push"), 0x1545: (0, "push"),
           0x1990: (2, "store"), 0x19E2: (2, "store")}
B2_CUTS = {s - (4 if sp == "store" else 1): (s,) + B2_DISP[s]
           for s, sp in ((x[1], x[2]) for x in B2_CONV)}
s2b_target = {}  # filled in run_b2(): operand site -> (t1, t2)

# --------------------------------------------------------------------------
R_ROW = re.compile(r"^(?P<indent>\s*)DB\s+(?P<ops>.*?)(?:\s*;\s*(?P<rest>.*))?$",
                   re.I)
R_ADDR = re.compile(r";\s*0x([0-9a-f]+)")
R_MARK = re.compile(r"(?:st\d\+add|st\d|lob|off|sel)@\s*\([^)]*\)"
                    r"(?:\s*IMPORT\s+mr\d+\s+ord\d+)?"
                    r"(?:\s*(?:park\s+@0x[0-9a-f]+|EMITTED(?:\s*\([^)]*\))?"
                    r"(?:\s*->\s*\([^)]*\))?))?", re.I)
R_LABEL = re.compile(r"^([A-Za-z_@?$][\w@?$]*):")
R_PUB = re.compile(r"^\s*PUBLIC\s+(.*)$", re.I)
R_EXTRN = re.compile(r"^\s*EXTRN\s+(.*)$", re.I)
R_SEGDIR = re.compile(r"(?m)^([A-Za-z_][\w]*)\s+SEGMENT\b")
R_CELLSPAN = re.compile(r"cell \[0x([0-9a-f]+),0x([0-9a-f]+)\)")


def opbytes(ops):
    out = []
    toks, cur, q = [], "", False
    for ch in ops:
        if ch == "'" and not cur.endswith("''"):
            q = not q
        if ch == "," and not q:
            toks.append(cur)
            cur = ""
        else:
            cur += ch
    toks.append(cur)
    for tok in toks:
        tok = tok.strip()
        m = re.match(r"^'(.*)'$", tok, re.S)
        if m:
            out += [ord(c) for c in m.group(1).replace("''", "'")]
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


def fmt(b):
    return "DB      " + ", ".join("0%02Xh" % c for c in b)


class DBRow:
    def __init__(self, idx, line):
        self.idx = idx
        self.line = line
        m = R_ROW.match(line)
        self.is_db = bool(m)
        am = R_ADDR.search(line)
        self.start = int(am.group(1), 16) if am else None
        if not m:
            self.n = 0
            self.ops = None
            return
        self.indent = line[:len(line) - len(line.lstrip())]
        self.ops = m.group("ops").strip()
        self.rest = (m.group("rest") or "").rstrip()
        self.n = len(opbytes(self.ops)) if self.start is not None else 0

    @property
    def end(self):
        return None if self.start is None else self.start + self.n


def parse_cell(path):
    lines = open(path).read().split("\n")
    rows = [DBRow(i, ln) for i, ln in enumerate(lines)]
    labels, pubs, extrns = set(), set(), set()
    for ln in lines:
        lm = R_LABEL.match(ln.strip())
        if lm:
            labels.add(lm.group(1))
        pm = R_PUB.match(ln)
        if pm:
            pubs.update(x.strip() for x in pm.group(1).split(","))
        em = R_EXTRN.match(ln)
        if em:
            extrns.update(x.strip().split(":")[0].strip()
                          for x in em.group(1).split(","))
    return lines, rows, labels, pubs, extrns


def split_comment(row):
    if not row.rest:
        return []
    body = row.rest
    am = re.match(r"\s*;?\s*", body)
    body = body[am.end():]
    return [p.strip() for p in re.split(r";", body) if p.strip()]


def clause_site(cl):
    m = re.search(r"park\s+@0x([0-9a-f]+)", cl, re.I)
    return int(m.group(1), 16) if m else None


def apply_edits(path, edits, actions):
    """Rebuild every DB row group touched by edits (site, span, kind,
    name, t1, t2); kind 'dd' span 4, kind 'label' span 0. Splices bottom-
    up so original row indexes stay valid."""
    lines, rows, labels, pubs, extrns = parse_cell(path)
    dbs = [r for r in rows if r.is_db and r.start is not None]
    # ---- group rows per edit, extending across boundary-crossing cuts ---
    rowgroups = []   # list of dict(rows=[DBRow...], cuts=[...])
    for site, span, kind, name, t1, t2 in sorted(edits):
        base = [r for r in dbs if r.start <= site < r.end]
        if not base:
            raise SystemExit(f"{path}: site {site:#06x} inside no DB row")
        while base[-1].end < site + span:
            nxt = [r for r in dbs if r.start == base[-1].end]
            if not nxt:
                raise SystemExit(f"{path}: {site:#06x}+{span} crosses a gap")
            base.append(nxt[0])
        # merge with an existing group sharing any row
        grp = None
        for g in rowgroups:
            if set(g["rows"]) & set(base):
                grp = g
                break
        if grp is None:
            grp = {"rows": list(base), "cuts": []}
            rowgroups.append(grp)
        else:
            for r in base:
                if r not in grp["rows"]:
                    grp["rows"].append(r)
        grp["cuts"].append((site, span, kind, name, t1, t2))
        grp["rows"].sort(key=lambda r: r.start)
        grp["cuts"].sort()
    # ---- rebuild each group ---------------------------------------------
    rebuilds = []
    for grp in rowgroups:
        rowsg = grp["rows"]
        lo, hi = rowsg[0].start, rowsg[-1].end
        blob = b"".join(bytes(opbytes(r.ops)) for r in rowsg)
        for s, sp, k, nm, a1, a2 in grp["cuts"]:
            if k == "dd" and blob[s - lo:s - lo + 4] != b"\xff\xff\x00\x00":
                raise SystemExit(f"{path}: site {s:#06x} placeholder "
                                 f"{blob[s - lo:s - lo + 4].hex(' ')} "
                                 f"!= ff ff 00 00")
            if k == "s2b":
                opsite, disp, spell = B2_CUTS[s]
                want = (bytes([0x26, 0xC7, 0x47, disp, 0, 0]) if spell == "store"
                        else bytes([0x68, 0, 0]))
                if blob[s - lo:s - lo + sp] != want:
                    raise SystemExit(f"{path}: s2b site {s:#06x} bytes "
                                     f"{blob[s - lo:s - lo + sp].hex(' ')} != "
                                     f"{want.hex(' ')}")
        clauses = [(cl, clause_site(cl)) for r in rowsg for cl in split_comment(r)]
        dd_sites = {s for s, sp, k, _, _, _ in grp["cuts"] if k == "dd"}
        s2b_sites = {s for s, sp, k, _, _, _ in grp["cuts"] if k == "s2b"}
        pieces = []
        cur = lo
        for s, sp, k, nm, a1, a2 in grp["cuts"]:
            if s > cur:
                pieces.append(("db", blob[cur - lo:s - lo], cur))
            pieces.append((k, nm, s) if k in ("s2b", "label")
                          else ("dd", (nm, a1, a2), s))
            cur = s + sp
        if cur < hi:
            pieces.append(("db", blob[cur - lo:], cur))
        outl = []
        loose = [cl for cl, cs in clauses if cs is None]
        for kind, data, addr in pieces:
            if kind == "label":
                outl.append(f"{data}:")
            elif kind == "s2b":
                nm = data
                a1, a2 = s2b_target[B2_CUTS[addr][0]]
                disp, spell = B2_CUTS[addr][1], B2_CUTS[addr][2]
                dslot = f"BX+{disp}" if disp < 10 else f"BX+{disp:X}H"
                tag = (f"    ; {addr:#06x} EMITTED (m16tail)"
                       f" -> ({a1},{a2:#06x})")
                if spell == "store":
                    outl.append(f"        MOV     WORD PTR ES:[{dslot}],"
                                f" SEG {nm}" + tag)
                else:
                    outl.append(f"        PUSH    SEG {nm}" + tag)
            elif kind == "dd":
                nm, a1, a2 = data
                outl.append(f"        DD      FAR PTR {nm}"
                            f"    ; {addr:#06x} EMITTED (m16tail)"
                            f" -> ({a1},{a2:#06x})")
            else:
                if not len(data):
                    continue
                keep = [cl for cl, cs in clauses
                        if cs is not None and addr <= cs < addr + len(data)
                        and cs not in dd_sites]
                cmt = f"; {addr:#06x}"
                if keep:
                    cmt += " | " + "; ".join(keep)
                if loose and addr == lo:
                    cmt += " | " + "; ".join(loose)
                    loose = []
                outl.append("        " + fmt(data) + "  " + cmt)
        rebuilds.append((rowsg[0].idx, rowsg[-1].idx, outl,
                         rowsg[0].start, hi, len(grp["cuts"])))
    # ---- splice bottom-up -------------------------------------------------
    for first_idx, last_idx, repl, lo, hi, ncut in rebuilds:
        actions.append(f"  {os.path.basename(path)}: rows {lo:#06x}-{hi:#06x}"
                       f" rebuilt ({ncut} cut(s), "
                       f"{last_idx - first_idx + 1} -> {len(repl)} lines)")
    if rebuilds and not DRY:
        out = list(lines)
        for first_idx, last_idx, repl, _, _, _ in sorted(
                rebuilds, key=lambda r: -r[0]):
            out[first_idx:last_idx + 1] = repl
        open(path, "w").write("\n".join(out))


def add_label(path, off, name, actions):
    """Mint `name` at off (label rows emit zero bytes) + PUBLIC row."""
    lines, rows, labels, pubs, extrns = parse_cell(path)
    if name in pubs:
        actions.append(f"  {os.path.basename(path)}: PUBLIC {name} stands")
        return
    # exact row start (DB or DD/converted row)?  -> label above, no split
    for r in rows:
        if r.start == off and not r.is_db and not r.line.strip().startswith(";"):
            out = list(lines)
            out.insert(r.idx, f"{name}:")
            if not DRY:
                open(path, "w").write("\n".join(out))
            _insert_public(path, name, actions)
            actions.append(f"  {os.path.basename(path)}: mint {name} @ "
                           f"{off:#06x} (label above row, no split)")
            return
    segrow = next((ln for ln in lines
                   if re.match(r"[A-Za-z_][\w]*\s+SEGMENT\b", ln)), None)
    if segrow is None:
        raise SystemExit(f"{path}: no SEGMENT directive")
    apply_edits(path, [(off, 0, "label", name, None, None)], actions)
    _insert_public(path, name, actions)
    actions.append(f"  {os.path.basename(path)}: mint {name} @ {off:#06x}"
                   f" (+PUBLIC before SEGMENT)")


def _insert_public(path, name, actions):
    if DRY:
        return
    cur = open(path).read().split("\n")
    for i, ln in enumerate(cur):
        if re.match(r"[A-Za-z_][\w]*\s+SEGMENT\b", ln):
            cur.insert(i, f"        PUBLIC  {name}")
            break
    open(path, "w").write("\n".join(cur))


def add_extrns(path, names, actions):
    lines, rows, labels, pubs, extrns = parse_cell(path)
    todo = [nm for nm in names if nm not in extrns]
    clash = [nm for nm in todo if nm in pubs or nm in labels]
    todo = [nm for nm in todo if nm not in clash]
    if not todo:
        return
    out = list(lines)
    last = None
    for i, ln in enumerate(out):
        if R_EXTRN.match(ln):
            last = i
    ins = [f"        EXTRN   {nm}:FAR" for nm in todo]
    if last is not None:
        for j, rowtext in enumerate(ins):
            out.insert(last + 1 + j, rowtext)
    else:
        for i, ln in enumerate(out):
            if re.match(r"[A-Za-z_][\w]*\s+SEGMENT\b", ln):
                for j, rowtext in enumerate(ins):
                    out.insert(i + j, rowtext)
                break
        else:
            raise SystemExit(f"{path}: no SEGMENT directive")
    if not DRY:
        open(path, "w").write("\n".join(out))
    note = ", ".join(todo)
    if clash:
        note += f"  (in-module, no EXTRN: {', '.join(clash)})"
    actions.append(f"  {os.path.basename(path)}: +EXTRN {note}")


# --------------------------------------------------------------------------
def ne_target_only_st3():
    def seg53(path):
        d = open(path, "rb").read()
        ne = struct.unpack_from("<I", d, 0x3C)[0]
        w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
        segtab = w(0x22)
        shift = 1 << (d[ne + 0x32] or 9)
        sfo, slen = struct.unpack_from("<HH", d, ne + segtab + 52 * 8)
        e = sfo * shift + slen
        cnt = struct.unpack_from("<H", d, e)[0]
        recs = set()
        for j in range(cnt):
            f1, f2, off, t1, t2 = struct.unpack_from("<BBHHH", d, e + 2 + j * 8)
            recs.add((f1 & 7, f2 & 3, bool(f2 & 4), off, t1, t2))
        return recs
    it, ct = seg53(ISO), seg53(CAND)
    rows = sorted([r for r in it - ct if r[0] == 3], key=lambda r: r[3])
    return [(off, t1, t2) for _, _, _, off, t1, t2 in rows]


def cell_spans():
    spans = {}
    for f in sorted(os.listdir(SKEL)):
        m = re.match(r"(O53_[0-9A-F]{4})\.ASM", f)
        if m:
            hdr = open(os.path.join(SKEL, f)).readline()
            mm = R_CELLSPAN.search(hdr)
            spans[m.group(1)] = (int(mm.group(1), 16), int(mm.group(2), 16), f)
    return spans


def map_public_provider(t1, t2):
    best = None
    for ln in open(os.path.join(REPO, ".vm", "work", "SKEL27", "MAIN16.MAP")):
        m = re.match(r"\s*([0-9A-F]{4}):([0-9A-F]{4})\s+(\S.*)", ln)
        if m and int(m.group(1), 16) == t1 and int(m.group(2), 16) == t2:
            nm = m.group(3).strip()
            mo = re.match(r"op(\d+)_([0-9a-f]+)\(void far\*\)", nm)
            best = f"@Op{mo.group(1)}_{mo.group(2)}$qnv" if mo else nm
    return best


def owner_cell(spans, off):
    for stem, (lo, hi, f) in spans.items():
        if lo <= off < hi:
            return f
    raise SystemExit(f"no O53 cell owns {off:#06x}")


def seg_ord_map():
    seg_ord = {}
    for ln in open(os.path.join(REPO, ".vm", "work", "SKEL27", "MAIN16.MAP")):
        ms = re.match(r"\s*([0-9A-F]{4}):0000\s+([0-9A-F]+)H\s+(\S+)\s", ln)
        if ms:
            seg_ord[ms.group(3)] = int(ms.group(1), 16)
    return seg_ord


def find_owner(t1, t2, seg_ord):
    hits = []
    for f in sorted(os.listdir(SKEL)):
        if not f.endswith(".ASM"):
            continue
        body = open(os.path.join(SKEL, f)).read()
        sm = R_SEGDIR.search(body)
        if not sm or seg_ord.get(sm.group(1)) != t1:
            continue
        hdr = body.split("\n", 1)[0]
        mm = R_CELLSPAN.search(hdr)
        if mm and int(mm.group(1), 16) <= t2 < int(mm.group(2), 16):
            hits.append(f)
    if len(hits) != 1:
        raise SystemExit(f"mint target {t1}:{t2:#06x}: owner cells {hits}")
    return hits[0]


def run_b2(actions):
    """B2-only pass (the A/B1 program already applied and gated)."""
    print("== B2 s2b mints ==")
    for cell, seg, off, name in B2_MINTS:
        add_label(os.path.join(SKEL, cell), off, name, actions)
    print("== B2 s2b conversions ==")
    b2 = {}
    for cell, site, spell, name, t1, t2 in B2_CONV:
        s2b_target[site] = (t1, t2)
        start = site - (4 if spell == "store" else 1)
        span = 6 if spell == "store" else 3
        b2.setdefault(cell, []).append((start, span, "s2b", name, t1, t2))
    for cell in sorted(b2):
        apply_edits(os.path.join(SKEL, cell), b2[cell], actions)
    print("== B2 extrns ==")
    for cell in sorted({c for c, _, _, _, _, _ in B2_CONV}):
        lines, rows, labels, pubs, extrns = parse_cell(
            os.path.join(SKEL, cell))
        todo = sorted({nm for cc, site, spell, nm, t1, t2 in B2_CONV
                       if cc == cell and nm not in labels and nm not in pubs})
        add_extrns(os.path.join(SKEL, cell), todo, actions)


def main():
    actions = []
    if B2ONLY:
        run_b2(actions)
        print("\n".join(actions))
        if not DRY:
            open(os.path.join(SKEL, "gen_m16tail.log"), "w").write(
                "\n".join(actions) + "\n")
        print(f"\n{'DRY RUN' if DRY else 'APPLIED'}: {len(actions)} actions")
        return
    st3 = ne_target_only_st3()
    spans = cell_spans()
    seg_ord = seg_ord_map()
    need = {}
    for off, t1, t2 in st3:
        if B1_PROVIDED.get((t2, t1)) is None and \
                map_public_provider(t1, t2) is None:
            need[(t1, t2)] = need.get((t1, t2), 0) + 1
    b1_owner = {}
    for t1, t2 in sorted(need):
        b1_owner[(t1, t2)] = owner_cell(spans, t2) if t1 == 53 \
            else find_owner(t1, t2, seg_ord)
    print("== mints ==")
    for cell, seg, off, name in A_MINTS:
        add_label(os.path.join(SKEL, cell), off, name, actions)
    for t1, t2 in sorted(need):
        name = f"@Op{t1}_{t2:04x}$qnv"
        add_label(os.path.join(SKEL, b1_owner[(t1, t2)]), t2, name, actions)
    print("== conversions ==")
    percell = {}
    for cell, site, name, t1, t2 in A_CONV:
        percell.setdefault(cell, []).append((site, 4, "dd", name, t1, t2))
    b1 = {}
    for off, t1, t2 in st3:
        name = B1_PROVIDED.get((t2, t1)) or map_public_provider(t1, t2) \
            or f"@Op{t1}_{t2:04x}$qnv"
        cell = owner_cell(spans, off)
        b1.setdefault(cell, []).append((off, 4, "dd", name, t1, t2))
    for cell in sorted(set(percell) | set(b1)):
        edits = percell.get(cell, []) + b1.get(cell, [])
        apply_edits(os.path.join(SKEL, cell), edits, actions)
    print("== B2 s2b mints ==")
    for cell, seg, off, name in B2_MINTS:
        add_label(os.path.join(SKEL, cell), off, name, actions)
    print("== B2 s2b conversions ==")
    for cell, site, spell, name, t1, t2 in B2_CONV:
        s2b_target[site] = (t1, t2)
    b2 = {}
    for cell, site, spell, name, t1, t2 in B2_CONV:
        start = site - (4 if spell == "store" else 1)
        span = 6 if spell == "store" else 3
        b2.setdefault(cell, []).append((start, span, "s2b", name, t1, t2))
    for cell in sorted(b2):
        apply_edits(os.path.join(SKEL, cell), b2[cell], actions)
    print("== extrns ==")
    xnames = {}
    for cell, site, spell, name, t1, t2 in B2_CONV:
        xnames.setdefault(cell, set()).add((name, cell))
    for cell, site, name, t1, t2 in A_CONV:
        xnames.setdefault(cell, set()).add((name, None))
    for cell in sorted(b1):
        lines, rows, labels, pubs, extrns = parse_cell(
            os.path.join(SKEL, cell))
        for off, span, kind, name, t1, t2 in b1[cell]:
            if name not in labels and name not in pubs:
                xnames.setdefault(cell, set()).add((name, None))
    for cell, pairs in sorted(xnames.items()):
        lines, rows, labels, pubs, extrns = parse_cell(
            os.path.join(SKEL, cell))
        todo = sorted({nm for nm, home in pairs
                       if nm not in labels and nm not in pubs})
        add_extrns(os.path.join(SKEL, cell), todo, actions)
    print("\n".join(actions))
    if not DRY:
        open(os.path.join(SKEL, "gen_m16tail.log"), "w").write(
            "\n".join(actions) + "\n")
    print(f"\n{'DRY RUN' if DRY else 'APPLIED'}: {len(actions)} actions")


if __name__ == "__main__":
    main()
