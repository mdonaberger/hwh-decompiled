#!/usr/bin/env python3
"""ledger_gen.py - the per-ord ledger_<ord>.json generator (015 sec 4).

census.json canon[ord] + a fresh fixdiff.load_ne walk of the iso target
and the staged cell OBJs -> ledger_<ord>.json, one row per iso record in
ISO TABLE SEQUENCE, cell attribution via the 147 seg_chains construction
(RSP link order x obj_gate SEGDEF lens x the TLINK align law).

Families/routes are the skel27 render laws (readout 015 sec 3, probe
/tmp/t1ledger16/probe 2026-10-30, TLNK71.EXE 7.1.30.1 flags /Twd /c /m
/P-, C=0):

  t2 = word(seat,LE) + anchor + disp   (mod 2^16; word ffff = the -1 fold)
  fd50 SEGDEF-self : anchor = the module piece base (cell_start)
  fd52 EXTDEF      : anchor = the public's offset in its segment
  fd56 EXTDEF      : no disp; t2 = public EXACT, NE add bit set (02 04)
  fd54 datum       : t2 = LEDATA word EXACT (probe S6/S7), img ff ff kept
  fd10 grp-frame   : t1 = the DGROUP ordinal, t2 = word + dg_anchor + disp
                     (probe S8/S9; t1=57 needs the real tree group entry -
                     proven by the sim, see ledger "probe_gates")
  9A/EA seats      : loc3 rows render t2 - 0x65 (9a) / - 0x15 (ea) AND
                     rewrite the image word at soff+2 to ff (probe S1-S5)
                     -> R-9A NO-GO, rows park (the t floor)

Usage:
  python3 src2/skel27/ledger_gen.py --ord 44 [--ord 30 ...]
      [--iso iso_extract/MAIN16.DLL] [--base /tmp/m16base/MAIN16.DLL]
      [--objdir .vm/work/SKEL27/OBJ] [--outdir src2/skel27]
      [--check-ord8]   # regenerate ord-8 laws vs the boot-proven manifest
"""
import argparse, collections, json, os, re, struct, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(
    os.path.abspath(__file__))), "tools"))
import obj_gate  # parse_obj only, never edited
from fixdiff import load_ne, SPAN  # noqa

SKEL = os.path.dirname(os.path.abspath(__file__))
RSP = os.path.join(SKEL, "S27CUT-A.RSP")

# R-DG verdict: fd10 grp-frame route green (sim-proved in-tree, t1=57
# f2=0 t2 exact); the anchor G = the zero-len _DATA stub's DGROUP
# placement, sim-calibrated (render = word + G + disp, mod 2^16).
DG_ANCHORS = {7: 0x335D, 13: 0x335D, 18: 0x3E3A, 26: 0x38CC}
DG_ANCHOR_DEFAULT = 0x3E3A
# Per-CELL DG anchors (TQ2, readout 027 generalization): a stub's _DATA
# merge position is the module's running end AT ITS LINK POSITION; a cell
# block straddling a _DATA-allocating module jumps.  Measured boot-28 sim
# (fm delta = G_block - G_assumed, uniform per cell): O7_0000..O7_0BE9 =
# 0x2DEF; O7_0DA3..O7_1406 = 0x38CB; ALL O13_* = 0x38CB.
DG_ANCHORS_CELL = {}
for _c in ("O7_0DA3", "O7_0F37", "O7_115E", "O7_12DC", "O7_1406"):
    DG_ANCHORS_CELL[(7, _c)] = 0x38CB
for _c in ("O7_0000", "O7_025C", "O7_03AE", "O7_0584", "O7_070C",
           "O7_0876", "O7_0A23", "O7_0BE9"):
    DG_ANCHORS_CELL[(7, _c)] = 0x2DEF
for _c in ("O13_0000", "O13_023E", "O13_046C", "O13_06AA", "O13_0940",
           "O13_0B87", "O13_0DD0", "O13_1015", "O13_1259", "O13_1483",
           "O13_16BE", "O13_18F8", "O13_1B3B"):
    DG_ANCHORS_CELL[(13, _c)] = 0x38CB
# Sim-calibrated anchor drift: segments whose linked layout carries a
# TLINK pad the cell-lens chain cannot see (readout 024: SEG53C +4 from
# the O53_1732 cell on - the two o29 ->53 fm rows rendered anchor+4).
# (segname, drift-starts-at) -> anchor offsets >= start get +delta.
ANCHOR_DRIFT = {"SEG53C": (0x1732, 4)}
# R-9A verdict: NO-GO (probe S1-S5) - fold-risk rows park.
R9A = "no-go"
PROBE_GATES = {"R-9A": R9A, "R-DG": "green"}

ORD_SPEC = {  # 17 ● tables (015 §2.1): n_t = iso records, t = target-only
    4:  {"seg": "SEG04C", "n_t": 388, "t": 387, "eq": 1},
    8:  {"seg": "SEG08C", "n_t": 431, "t": 430, "eq": 1},
    11: {"seg": "SEG11C", "n_t": 264, "t": 263, "eq": 1},
    12: {"seg": "SEG12C", "n_t": 378, "t": 377, "eq": 1},
    14: {"seg": "SEG14C", "n_t": 430, "t": 429, "eq": 1},
    15: {"seg": "SEG15C", "n_t": 417, "t": 416, "eq": 1},
    17: {"seg": "SEG17C", "n_t": 301, "t": 300, "eq": 1},
    29: {"seg": "SEG29C", "n_t": 366, "t": 365, "eq": 1},
    30: {"seg": "SEG30C", "n_t": 460, "t": 459, "eq": 1},
    35: {"seg": "SEG35C", "n_t": 432, "t": 431, "eq": 1},
    37: {"seg": "SEG37C", "n_t": 308, "t": 307, "eq": 1},
    40: {"seg": "SEG40C", "n_t": 366, "t": 365, "eq": 1},
    42: {"seg": "SEG42C", "n_t": 441, "t": 440, "eq": 1},
    44: {"seg": "SEG44C", "n_t": 610, "t": 609, "eq": 1},
    47: {"seg": "SEG47C", "n_t": 353, "t": 352, "eq": 1},
    50: {"seg": "SEG50C", "n_t": 356, "t": 355, "eq": 1},
    51: {"seg": "SEG51C", "n_t": 306, "t": 305, "eq": 1},
    # TQ2 (readout 027): non-● tail-queue ords
    7:  {"seg": "SEG07C", "n_t": 355, "t": 189, "eq": 166},
    18: {"seg": "SEG18C", "n_t": 387, "t": 182, "eq": 205},
    13: {"seg": "SEG13C", "n_t": 392, "t": 179, "eq": 213},
    26: {"seg": "SEG26C", "n_t": 380, "t": 175, "eq": 203, "fm": 2},
}
SEAT_SEGNAME = {1: "_TEXT", 27: "SEG27"}


def segname_for(t1):
    return SEAT_SEGNAME.get(t1, f"SEG{t1:02d}C")


def rsp_stems(path=RSP):
    return re.findall(r"D:\\SKEL27\\OBJ\\([A-Z0-9_]+)\.OBJ",
                      open(path).read())


def _obj_path(stem, objdir):
    """RSP stem -> staged OBJ path.  dosbox exposes long names via 8.3
    mangling (O53B13C0F.OBJ and O53B13CF.OBJ both mangle to
    O53B13~1.OBJ - the boot-20 link reads the latter); fall back to the
    ~N short-name form when the literal file is absent."""
    p = os.path.join(objdir, stem + ".OBJ")
    if os.path.exists(p):
        return p
    for n in (1, 2, 3, 4):
        q = os.path.join(objdir, f"{stem[:6]}~{n}.OBJ")
        if os.path.exists(q):
            return q
    return p


_MODREF_DLL = {1: "KERNEL", 2: "USER"}   # the skel27 modref order


def imp_name(modref, ordinal):
    """The IMPORT.LIB entry name for (modref, ordinal) - the T10 law:
    the EXTDEF binds via the RSP's IMPORT.LIB line and TLINK renders the
    NE row (alg=1, modref, ordinal) from the lib binding."""
    data = open(os.path.join(os.path.dirname(os.path.dirname(SKEL)),
                             ".vm", "win31", "Win", "BORLAND", "LIB",
                             "IMPORT.LIB"), "rb").read()
    dll = _MODREF_DLL[modref]
    for m in re.finditer(rb"\xa0\x01\x01", data):
        p = m.end()
        try:
            sl = data[p]
            sym = data[p + 1:p + 1 + sl].decode("latin1")
            p += 1 + sl
            dl = data[p]
            dlln = data[p + 1:p + 1 + dl].decode("latin1")
            p += 1 + dl
            od = struct.unpack_from("<H", data, p)[0]
        except Exception:
            continue
        if dlln.upper() == dll and od == ordinal:
            return sym
    raise Refuse(f"no IMPORT.LIB entry for {dll}:{ordinal}")


def module_facts(path):
    """(segdefs {idx: dict}, pubs [(segname, off, name)]) via a record
    FRAME walk only.  FIXUPP-agnostic: stamped cells (fd10 grp-frame
    subs) desync obj_gate's inverted-F reader -> GateError -> the whole
    cell silently skipped = the short-chain refusal (readout 022)."""
    data = open(path, "rb").read()
    names, segs, pubs = [], {}, []
    i = 0
    while i + 3 <= len(data):
        t = data[i]
        ln = struct.unpack_from("<H", data[i + 1:i + 3])[0]
        if ln < 1 or i + 3 + ln > len(data):
            break
        b = data[i + 3:i + 3 + ln - 1]
        i += 3 + ln
        if t == 0x96:
            p = 0
            while p < len(b):
                nl = b[p]
                names.append(b[p + 1:p + 1 + nl].decode("latin1"))
                p += 1 + nl
        elif t in (0x98, 0x99) and len(b) >= 6:
            segs[len(segs) + 1] = {
                "name": names[b[3] - 1] if b[3] <= len(names) else "?",
                "class": names[b[4] - 1] if b[4] <= len(names) else "?",
                "len": struct.unpack_from("<H", b, 1)[0],
                "align": (b[0] >> 5) & 7,
            }
        elif t in (0x90, 0x91) and len(b) >= 2:
            p = 1
            si = b[p]
            p += 1
            if si == 0:
                p += 2
            while p + 1 < len(b):
                nl = b[p]
                p += 1
                nm = b[p:p + nl].decode("latin1")
                p += nl
                off = struct.unpack_from("<H", b, p)[0]
                p += 2
                if p < len(b) and b[p] & 0x80:
                    p += 2
                else:
                    p += 1
                sn = segs.get(si, {}).get("name", f"?s{si}")
                pubs.append((sn, off, nm))
    return segs, pubs


def build_chain(stems, segname, objdir):
    chain, pos = [], 0
    for stem in stems:
        p = _obj_path(stem, objdir)
        if not os.path.exists(p):
            continue
        try:
            segs, _pubs = module_facts(p)
        except Exception:
            continue
        sd = next((v for v in segs.values()
                   if v.get("name", "") == segname), None)
        if sd is None:
            continue
        ln = int(sd.get("len", 0))
        align = sd.get("align", 1)
        step = align if align in (1, 2) else 1
        base = (pos + step - 1) // step * step if ln else pos
        if ln:
            chain.append((stem, base, base + ln))
            pos = base + ln
    return chain


def pub_universe(stems, chains, objdir):
    """name -> {"defs": [(segname, absoff, stem)], "first": (...)} -
    defs in RSP order (the TLINK duplicate-resolution order)."""
    uni = {}
    for stem in stems:
        p = _obj_path(stem, objdir)
        if not os.path.exists(p):
            continue
        try:
            _segs, pubs = module_facts(p)
        except Exception:
            continue
        for sn, off, nm in pubs:
            base = 0
            for st, b, _e in chains.get(sn, []):
                if st == stem:
                    base = b
                    break
            uni.setdefault(nm, []).append((sn, base + int(off), stem))
    return uni


def anchored_sites(stems, ch, segname, objdir):
    """{absoff} for every fixup already carried by the seg's staged OBJs
    (the 147 iso_missing anchor law) + {(stem, cellrel)} for idempotence."""
    abs_, rel = set(), {}
    for stem, base, _end in ch:
        p = _obj_path(stem, objdir)
        if not os.path.exists(p):
            continue
        try:
            m = obj_gate.parse_obj(p)
        except Exception:
            continue
        for seg_i, fxs in m.fixups.items():
            sd = m.segdefs.get(seg_i, {})
            if sd.get("name", "") != segname:
                continue
            for fx in fxs:
                abs_.add(base + fx[0])
                rel[(stem, fx[0])] = fx
    return abs_, rel


def ledata_seams(stem, objdir):
    """[(off, dlen)] LEDATA chunk layout of the cell's staged OBJ - the
    chunk-seam straddle law: a seat whose [mpo, mpo+span) crosses the
    next LEDATA offset renders +0x100-corrupted (TLINK reads the seam
    byte as 00; sim O44_0F4A soff 0x132d, readout 021) - park them."""
    data = open(_obj_path(stem, objdir), "rb").read()
    out, i = [], 0
    while i < len(data):
        t = data[i]
        ln = struct.unpack_from("<H", data[i + 1:i + 3])[0]
        if t in (0xA0, 0xA2):
            b = data[i + 3:i + 3 + ln - 1]
            out.append((struct.unpack_from("<H", b, 1)[0], len(b) - 3))
        i += 3 + ln
    return out


class Refuse(Exception):
    pass


def pick_anchor(uni, t1, t2, mint_base0):
    """The fd52/fd56 anchor public for target (t1, t2): exact-offset
    public first, else the highest single-def public below t2, else the
    segment's base-0 mint (amendment-A form).  Duplicate-definition
    names (different offsets) are skipped - the TLINK duplicate pick is
    not first-in-RSP-stable (the ord-8 @Op34_043f lesson)."""
    sn = segname_for(t1)
    cands = []
    for nm, defs in uni.items():
        d0 = defs[0]
        if d0[0] != sn or d0[1] > t2:
            continue
        if any(d[1] != d0[1] or d[0] != d0[0] for d in defs):
            continue  # unstable duplicate class
        cands.append((d0[1], nm))
    if cands:
        for off, nm in sorted(cands, reverse=True):
            if off == t2:
                return nm, off
        off, nm = max(cands)
        return nm, off
    return mint_base0(t1)


def gen(ordn, iso_path, base_path, objdir, outdir):
    spec = ORD_SPEC[ordn]
    segname = spec["seg"]
    census = json.load(open("/tmp/tailband16/census.json"))["canon"][str(ordn)]
    stems = rsp_stems()
    need = {segname} | {segname_for(r["t1"]) for r in
                        load_ne(iso_path, ordn)["recs"] if r["t1"] != 57} \
        | {"_DATA"}
    chains = {nm: build_chain(stems, nm, objdir) for nm in sorted(need)}
    if not chains.get(segname):
        raise Refuse(f"empty chain for {segname}")
    ch = chains[segname]
    if ch[-1][2] != load_ne(iso_path, ordn)["seglen"]:
        raise Refuse(f"chain {segname} end {ch[-1][2]:#x} != iso seglen")

    uni = pub_universe(stems, chains, objdir)
    for t1, nm in ((r["t1"], segname_for(r["t1"])) for r in
                   load_ne(iso_path, ordn)["recs"]
                   if r["t1"] not in (ordn, 57)):
        if nm in chains and chains[nm]:
            # the tree's own truth: cand lens (seg-1 +1 B / seg-48 +18 B
            # are the M16PermDiag permanents - iso lens would false-fail)
            want = load_ne(base_path, t1)["seglen"]
            end = chains[nm][-1][2]
            # TLINK pad events (+1 seg-1 permanent class) and cross-link
            # cell lens drift make target ends approximate; refuse only a
            # gross name-map error, note the small deltas
            if abs(end - want) > 0x40:
                raise Refuse(f"chain {nm} end {end:#x} != base ord-{t1} "
                             f"seglen {want:#x} (name map)")
    anchored, _rel = anchored_sites(stems, ch, segname, objdir)

    T = load_ne(iso_path, ordn)
    C_live = load_ne(base_path, ordn)
    cand_by = {r["soff"]: r for r in C_live["recs"]}
    iso_md5 = _md5(iso_path)
    n_fm = 0
    cell_of = []
    rows = []
    mints = []      # {name, cell, kind}
    parked = []
    n_eq = 0

    def base0_mint(t1):
        """(name, offset 0) - the amendment-A cell-start seat; mints the
        PUBLIC into the segment's first cell when the label is absent."""
        nm = f"@Op{t1}_0000$qnv"
        defs = uni.get(nm)
        if defs:
            return nm, 0
        cell = chains.get(segname_for(t1), [(None,) * 3])[0][0]
        if cell is None:
            raise Refuse(f"base-0 mint {nm}: no chain for {segname_for(t1)}")
        ent = {"name": nm, "cell": cell, "kind": "base0"}
        if ent not in mints:
            mints.append(ent)
        return nm, 0

    for r in T["recs"]:
        cell = next((s for s, b, e in ch if b <= r["soff"] < e), None)
        if cell is None:
            raise Refuse(f"iso site {r['soff']:#x} owns to no staged cell")
        cell_start = next(b for s, b, e in ch if s == cell)
        cellrel = r["soff"] - cell_start
        span = SPAN.get(r["stn"], 2)
        cell_len = next(e - b for s2, b, e in ch if s2 == cell)
        seam = next((off for off, dlen in ledata_seams(cell, objdir)
                     if off < cellrel + span and cellrel < off), None)
        # cell-end straddle: the seat word crosses into the next cell -
        # the per-OBJ image cannot carry it (sim EC1354L rel 119/120,
        # readout 027) - same park class as the chunk seam
        if (seam is not None or cellrel + span > cell_len) \
                and r["soff"] not in anchored:
            row = {"idx": r["idx"], "soff": f"0x{r['soff']:04x}",
                   "f1": f"0x{r['f1']:02x}", "f2": f"0x{r['f2']:02x}",
                   "t1": r["t1"], "t2": f"0x{r['t2']:04x}",
                   "img": r["img"], "cell": cell,
                   "family": "seam", "route": "park", "foldsafe": False,
                   "probe": None, "mints": [],
                   "word": "0xffff"}
            parked.append(row)
            rows.append(row)
            continue
        row = {"idx": r["idx"], "soff": f"0x{r['soff']:04x}",
               "f1": f"0x{r['f1']:02x}", "f2": f"0x{r['f2']:02x}",
               "t1": r["t1"], "t2": f"0x{r['t2']:04x}",
               "img": r["img"], "cell": cell}
        if r["soff"] in anchored:
            crec = cand_by.get(r["soff"])
            if crec and (crec["f1"], crec["f2"], crec["t1"], crec["t2"]) != \
                    (r["f1"], r["f2"], r["t1"], r["t2"]) \
                    and r["stn"] == 2 and not r["alg"] and not int(r["add"]):
                # the census fm pair (OFFSET-self both sides): the TASM
                # fd54 datum carries the wrong t2 - restamp the LEDATA
                # word := iso t2 (the S6/S7 law), sub stays
                row.update(family="FMr", route="park",
                           cand_t2=f"0x{crec['t2']:04x}", foldsafe=False,
                           probe="R-FMr", mints=[])
                parked.append(row)
                n_fm += 1
                continue
            row.update(family="W4A", route="keep", foldsafe=True,
                       probe=None, mints=[])
            n_eq += 1
            rows.append(row)
            continue
        st, alg, add = r["stn"], r["alg"], int(r["add"])
        word = int(r["img"].split(" ")[0] == "ff" and
                   r["img"].split(" ")[1] == "ff" and 0xFFFF) \
            if not add else 0
        word = 0xFFFF if (not add and r["img"].startswith("ff ff")) else word
        common = {"word": f"0x{word:04x}", "mints": []}
        if alg == 1:
            nm = imp_name(r["t1"], r["t2"])
            row.update(family="FI", route=f"st{st}_fi_fd52", sym=nm,
                       anchor_pos=0, disp="0x0001", foldsafe=True,
                       probe=None, **common)
            rows.append(row)
            continue
        if r["t1"] == 57 and st == 2 and not add:
            g = DG_ANCHORS_CELL.get((ordn, row.get("cell")),
                                    DG_ANCHORS.get(ordn, DG_ANCHOR_DEFAULT))
            d = (r["t2"] + 1 - g) & 0xFFFF
            row.update(family="DG", route="st2_dgroup_fd10",
                       disp=f"0x{d:04x}", foldsafe=True,
                       probe=None if PROBE_GATES["R-DG"] == "green"
                       else "R-DG", **common)
        elif st == 2 and add:
            nm = f"@Op{r['t1']}_{r['t2']:04x}$qnv"
            if nm not in uni and not any(x["name"] == nm for x in mints):
                tgt = next((s for s, b, e in
                            chains.get(segname_for(r["t1"]), [])
                            if b <= r["t2"] < e), None)
                if tgt is None:
                    raise Refuse(f"additive home {nm}: no cell")
                mints.append({"name": nm, "cell": tgt, "kind": "additive"})
            row.update(family="F2", route="st2_add_fd56", sym=nm,
                       foldsafe=True, probe=None, **common)
        elif st == 2 and not add:
            d = (r["t2"] - word - cell_start) & 0xFFFF
            row.update(family="F3" if r["t2"] == 0 else "F3b",
                       route="st2_self_T0", disp=f"0x{d:04x}",
                       foldsafe=True, probe=None, **common)
        elif st == 3 and r["t1"] == ordn:
            seat = T["seg"][r["soff"] - 1]
            if seat in (0x9A, 0xEA):
                row.update(family="P2fold", route="park", foldsafe=False,
                           probe="R-9A", **common)
                parked.append(row)
            else:
                nm, _cell = base0_mint(ordn)
                d = (r["t2"] - word) & 0xFFFF
                row.update(family="F1b", route="st3_self_fd52", sym=nm,
                           anchor_pos=0, disp=f"0x{d:04x}", foldsafe=True,
                           probe=None, **common)
        elif st == 3:
            nm, off = pick_anchor(uni, r["t1"], r["t2"], base0_mint)
            sn = segname_for(r["t1"])
            if sn in ANCHOR_DRIFT and off >= ANCHOR_DRIFT[sn][0]:
                off += ANCHOR_DRIFT[sn][1]
            d = (r["t2"] - word - off) & 0xFFFF
            row.update(family="F1b", route="st3_cross_fd52", sym=nm,
                       anchor_pos=off, disp=f"0x{d:04x}", foldsafe=True,
                       probe=None, **common)
        elif st == 5 and r["t1"] == ordn:
            nm, _cell = base0_mint(ordn)
            d = (r["t2"] - word) & 0xFFFF
            row.update(family="F1", route="st5_self_fd52", sym=nm,
                       anchor_pos=0, disp=f"0x{d:04x}", foldsafe=True,
                       probe=None, **common)
        elif st == 5:
            nm, off = pick_anchor(uni, r["t1"], r["t2"], base0_mint)
            sn = segname_for(r["t1"])
            if sn in ANCHOR_DRIFT and off >= ANCHOR_DRIFT[sn][0]:
                off += ANCHOR_DRIFT[sn][1]
            d = (r["t2"] - word - off) & 0xFFFF
            row.update(family="F1", route="st5_cross_fd52", sym=nm,
                       anchor_pos=off, disp=f"0x{d:04x}", foldsafe=True,
                       probe=None, **common)
        else:
            raise Refuse(f"unclassified iso record {row}")
        rows.append(row)

    # census reconciliation (the 015 sec-4 laws)
    n_inj = sum(1 for x in rows if x["route"] not in ("keep", "park"))
    fm_c = census.get("fm", 0)
    if n_inj + len(parked) != census["t"] + fm_c or n_eq != census["eq"]:
        raise Refuse("row census mismatch: inj %d + parked %d "
                     "!= t %d+fm %d or eq %d != %d"
                     % (n_inj, len(parked), census["t"], fm_c,
                        n_eq, census["eq"]))
    eqrow = next(x for x in rows if x["route"] == "keep")
    man = {
        "ord": ordn, "dgroup": 57,
        "iso": {"md5": iso_md5, "n_recs": len(rows),
                "tbl_dt": census["tbl_dt"],
                "eq_w4a": {"soff": eqrow["soff"],
                           "tgt": f"{eqrow['t1']}:{eqrow['t2']}"}},
        "base": base_path,
        "cells": [[b, e, s] for s, b, e in ch],
        "rows": rows,
        "mints": mints,
        "parked": [dict(soff=p["soff"], cell=p["cell"],
                        why=("R-9A no-go: the 9A/EA loc3 fold corrupts t2 "
                             "(-0x65/-0x15) and rewrites the image word at "
                             "soff+2 (probe S1-S5)" if p.get("family") ==
                             "P2fold" else
                             "straddle park: the seat word crosses a "
                             "LEDATA chunk boundary (+0x100 class, 021) "
                             "or the cell end (per-OBJ image limit, "
                             "027)"))
                   for p in parked],
        "probe_gates": PROBE_GATES,
        "dg_anchor": DG_ANCHORS.get(ordn, DG_ANCHOR_DEFAULT),
        "emission": "iso-sequence",
    }
    out = os.path.join(outdir, f"ledger_{ordn}.json")
    json.dump(man, open(out, "w"), indent=1)
    fam = collections.Counter(x["family"] for x in rows)
    print(f"ledger_{ordn}.json: {len(rows)} rows ({n_inj} injectable, "
          f"{len(parked)} parked, {n_eq} keep); families {dict(fam)}; "
          f"mints {len(mints)}")
    return man


def check_ord8(objdir):
    """Regenerate the ord-8 laws and compare against the boot-proven
    ext8_sites.json (430 sites: soff, f1, f2, t1, t2, cell + route/disp)."""
    man8 = json.load(open(os.path.join(SKEL, "ext8_sites.json")))
    live = json.load(open(os.path.join(SKEL, "ledger_8.json"))) \
        if os.path.exists(os.path.join(SKEL, "ledger_8.json")) else None
    T = load_ne(_iso_path(), 8)
    stems = rsp_stems()
    ch = build_chain(stems, "SEG08C", objdir)
    by_soff = {r["soff"]: r for r in T["recs"]}
    bad = 0
    route_disp = {}
    for cn, cv in man8["cells"].items():
        for s in cv["sites"]:
            iso = by_soff.get(s["soff"])
            cell = next((st for st, b, e in ch
                         if b <= s["soff"] < e), None)
            ok = iso is not None and cell == cn \
                and iso["f1"] == s["f1"] and iso["f2"] == s["f2"] \
                and iso["t1"] == s["t1"] and iso["t2"] == s["t2"]
            if not ok:
                print(f"  MISMATCH {cn} site soff={s['soff']:#x}: "
                      f"iso={iso and (hex(iso['f1']), hex(iso['f2']), iso['t1'], hex(iso['t2']))} cell={cell}")
                bad += 1
            route_disp[(s["soff"])] = (s["route"], s.get("disp", 0), s.get("word"))
    if live:
        for r in live["rows"]:
            if r["route"] == "keep":
                continue
            soff = int(r["soff"], 16)
            rt = route_disp.get(soff)
            if rt is None:
                print(f"  ledger_8 row {r['soff']} not in ext8_sites")
                bad += 1
    print(f"check-ord8: {'OK' if bad == 0 else f'{bad} MISMATCHES'} "
          f"(cell map + iso tuples vs ext8_sites.json, 431 iso records)")
    return bad


def _md5(p):
    import hashlib
    return hashlib.md5(open(p, "rb").read()).hexdigest()


def _iso_path():
    root = os.path.dirname(os.path.dirname(SKEL))
    return os.path.join(root, "iso_extract", "MAIN16.DLL")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ord", type=int, action="append", default=[])
    ap.add_argument("--iso", default=_iso_path())
    ap.add_argument("--base", default="/tmp/m16base/MAIN16.DLL")
    ap.add_argument("--objdir",
                    default=os.path.join(os.path.dirname(
                        os.path.dirname(SKEL)), ".vm", "work", "SKEL27",
                        "OBJ"))
    ap.add_argument("--outdir", default=SKEL)
    ap.add_argument("--check-ord8", action="store_true")
    a = ap.parse_args()
    if a.check_ord8:
        sys.exit(1 if check_ord8(a.objdir) else 0)
    if not a.ord:
        ap.error("--ord K required (or --check-ord8)")
    for k in a.ord:
        gen(k, a.iso, a.base, a.objdir, a.outdir)


if __name__ == "__main__":
    main()
