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
  python3 decomp/skel27/ledger_gen.py --ord 44 [--ord 30 ...]
      [--iso iso_extract/MAIN16.DLL] [--base /tmp/m16base/MAIN16.DLL]
      [--objdir .vm/work/SKEL27/OBJ] [--outdir decomp/skel27]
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
DG_ANCHORS = {
              # FMWave (20261031, probe-arbitrated): 0x38CC is the STABLE
              # post-stub anchor for 5/7/9/13/21/22/23/34/43/54 across
              # boot-32 (fd3c2331), boot-33 (ab7727b6) AND the FMWave
              # probe link - the fm deltas (+0x56E off the 0x3E3A
              # default, +1/-0x0add off the TQ2 cell values) are
              # identical in all three links.  An interim "boot-33
              # re-measure" (0x38CE/0x38CD/0x43A9) was a self-referential
              # artifact (it divided the canon renders by the NEW regen
              # disps instead of the disps the canon actually consumed)
              # and was falsified by the window-6 probe: the product
              # rendered exactly -2/-1/-0x0add, the negated assumed
              # deltas.  The original 392/392 DG-rows-all-fm safety
              # argument stands.
              5: 0x38CC, 9: 0x38CC, 21: 0x38CC, 22: 0x38CC,
              23: 0x38CC, 34: 0x38CC, 43: 0x38CC, 54: 0x38CC,
              7: 0x38CC, 13: 0x38CC,
              18: 0x3E3A, 26: 0x38CC,
              # TQ1 (readout 026): the SEG27/28C early region and
              # SEG52C/SEG19C mid blocks measure 0x38CC (sim)
              27: 0x38CC, 28: 0x38CC, 19: 0x38CC, 52: 0x38CC,
              # TQ5B (readout 028): uniform fm delta 0x56E on every DG
              # cell of 38/39/46/49 on the boot-31 probe link (round-1,
              # G_assumed 0x3E3A) -> 0x3E3A - 0x56E = the TQ1/TQ3
              # region anchor 0x38CC, uniform (no per-block split).
              38: 0x38CC, 39: 0x38CC, 46: 0x38CC, 49: 0x38CC,
              # TQ4 (probe 20261030): SEG41C/16C/45C/33C all measure
              # 0x38CC (pass-1 fm delta uniform -0x56E on 214 DG rows,
              # zero non-DG fm)
              41: 0x38CC, 16: 0x38CC, 45: 0x38CC, 33: 0x38CC,
              # T6 (probe round-2, 20261030): the word-consumed render
              # law t2 = word + G + disp closes EVERY DG/FM row of
              # 10/20/25/48 at G = 0x38CC (42/22/19/42 rows, 0 misses;
              # round-1's -0x52E reading was polluted by the seat-map
              # carnage upstream in seg 48) - the standard post-stub
              # region anchor, same as TQ1/TQ3/TQ4/TQ5B
              10: 0x38CC, 20: 0x38CC, 25: 0x38CC, 48: 0x38CC,
              # T7 (probe 20261030): SEG06C/SEG24C/SEG32C/SEG02C sit
              # after the DG38CBT stub in the RSP - the same post-stub
              # region as TQ1/TQ3/TQ4/TQ5B; G = 0x38CC assumed (round-1
              # prior; calibrated on the /tmp/tq7probe link)
              6: 0x38CC, 24: 0x38CC, 32: 0x38CC, 2: 0x38CC,
              # S53 surgery (lane S53Surg, probe vD 20261030): the 8
              # st2_dgroup_fd10 rows of ledger_53 measure G = 0x38CC
              # (0x3E3A - 0x56E; disp 0xfec3 -> 0x0431)
              53: 0x38CC,
              # T9 (probe 20261030): SEG31C/SEG36C/SEG03C DG rows ride
              # the standard post-stub region anchor (assumed 0x38CC,
              # calibrated on the /tmp/tq9probe round-1 link)
              31: 0x38CC, 36: 0x38CC, 3: 0x38CC}
DG_ANCHOR_DEFAULT = 0x3E3A
# Per-CELL DG anchors (TQ2 readout 027 generalization): a stub's _DATA
# merge position is the running end AT THE MODULE'S LINK POSITION; a
# cell block straddling a _DATA-allocating module jumps. fm delta =
# G_block - G_assumed, uniform per carrier cell. FMWave probe verdict
# (20261031): the boot-32 uniform measure HOLDS on boot-33 and the
# probe link - every O7_*/O13_* cell anchors at 0x38CC (the TQ2 sim
# values 0x2DEF/0x38CB stay falsified; the interim boot-33 split was
# the self-referential artifact noted at DG_ANCHORS).
DG_ANCHORS_CELL = {}
for _c in ("O7_0DA3", "O7_0F37", "O7_115E", "O7_12DC", "O7_1406"):
    DG_ANCHORS_CELL[(7, _c)] = 0x38CC
for _c in ("O7_0000", "O7_025C", "O7_03AE", "O7_0584", "O7_070C",
           "O7_0876", "O7_0A23", "O7_0BE9"):
    DG_ANCHORS_CELL[(7, _c)] = 0x38CC
for _c in ("O13_0000", "O13_023E", "O13_046C", "O13_06AA", "O13_0940",
           "O13_0B87", "O13_0DD0", "O13_1015", "O13_1259", "O13_1483",
           "O13_16BE", "O13_18F8", "O13_1B3B"):
    DG_ANCHORS_CELL[(13, _c)] = 0x38CC


def dg_anchor_for(ordn, cell):
    return DG_ANCHORS_CELL.get((ordn, cell),
                               DG_ANCHORS.get(ordn, DG_ANCHOR_DEFAULT))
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
    8:  {"seg": "SEG08C", "n_t": 431, "t": 3, "eq": 407, "fm": 21},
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
    #   FMWave fresh-tree refresh (boot-33 regen): 14 stub-byte seats
    #   retired from TASM by the TQ1 wave re-classify keep -> inject.
    18: {"seg": "SEG18C", "n_t": 387, "t": 1, "eq": 386},
    13: {"seg": "SEG13C", "n_t": 392, "t": 39, "eq": 353},
    26: {"seg": "SEG26C", "n_t": 380, "t": 9, "eq": 369, "fm": 2},
    # TQ1 (readout 026): non-● tail-queue ords (multi-keep ledgers)
    27: {"seg": "SEG27",  "n_t": 429, "t": 223, "eq": 201, "fm": 5},
    28: {"seg": "SEG28C", "n_t": 309, "t": 207, "eq": 102, "fm": 0},
    19: {"seg": "SEG19C", "n_t": 386, "t": 197, "eq": 189, "fm": 0},
    52: {"seg": "SEG52C", "n_t": 333, "t": 193, "eq": 140, "fm": 0},
    # CEO-direct (dev2 census, 015 §4): ord-53 big-table ledger
    53: {"seg": "SEG53C", "n_t": 402, "t": 2, "eq": 400, "fm": 0},
    # TQ3 (CEO tranche T3 = boot-29; REBUILD.md:3560): non-● tail-queue
    # ords.  Counts = the fresh-TASM phase-1 OBJ vintage of
    # /tmp/tailband16/census.json canon (the boot-28 census vintage law,
    # REBUILD.md:3549), base DLL md5 35b52799, re-verified on a fresh
    # phase-1 OBJ pass (2026-10-30 17:11, 764 OBJs): the OBJ-side FIXUPP
    # record counts 248/122/103/171 == canon n_c exactly.
    # The CEO's tranche row bill 672/666/545/498 (Σ 2,381) is the dev2
    # row-count axis of REBUILD.md:3560; the census n_t axis below sums
    # to 1,309 iso rows = 665 t + 644 keep + 1 fm-restamp (ord 23).
    21: {"seg": "SEG21C", "n_t": 422, "t": 174, "eq": 248, "fm": 0},
    34: {"seg": "SEG34C", "n_t": 287, "t": 165, "eq": 122, "fm": 0},
    23: {"seg": "SEG23C", "n_t": 268, "t": 165, "eq": 103, "fm": 0},
    #   FMWave fresh-tree refresh: the FMi/DRAWMENUBAR restamp seat ties
    #   in the boot-32 canon (keep, not fm-restamp).
    9:  {"seg": "SEG09C", "n_t": 332, "t": 161, "eq": 171, "fm": 0},
    # TQ5B (CEO tranche T5 = boot-31; dev2 tail-of-queue band): counts =
    # /tmp/tailband16/census.json canon VERBATIM (no pinning needed —
    # fixdiff vs boot-28 base 35b52799 agrees 5/5: 66/97, 155/189,
    # 113/100, 78/21, 152/195 t/eq).
    55: {"seg": "SEG55C", "n_t": 163, "t": 66,  "eq": 97},
    49: {"seg": "SEG49C", "n_t": 344, "t": 155, "eq": 189},
    46: {"seg": "SEG46C", "n_t": 213, "t": 113, "eq": 100},
    39: {"seg": "SEG39C", "n_t": 99,  "t": 78,  "eq": 21},
    38: {"seg": "SEG38C", "n_t": 347, "t": 152, "eq": 195},
    # TQ4 (dev2 tail-of-queue band, fresh-phase-1 census 20261030):
    # n_t = iso records (015 sec-4 axis; the steering's ~482/467/464/449
    # = the CEO's tranche row bill, REBUILD.md:3562 - not the census
    # axis; the gate = the census.json reconciliation, all four green)
    41: {"seg": "SEG41C", "n_t": 293, "t": 107, "eq": 186, "fm": 0},
    16: {"seg": "SEG16C", "n_t": 183, "t": 104, "eq": 79, "fm": 0},
    45: {"seg": "SEG45C", "n_t": 289, "t": 148, "eq": 132, "fm": 9},
    33: {"seg": "SEG33C", "n_t": 356, "t": 157, "eq": 199, "fm": 0},
    # T7 (tranche boot-32 target; fresh-phase-1 census 20261030, rig
    # /tmp/tq7, 764 OBJs): counts == /tmp/tailband16/census.json canon
    # (fixdiff vs boot-29/30 canon 3cc204da agrees 4/4; fm 0)
    6:  {"seg": "SEG06C", "n_t": 316, "t": 137, "eq": 179, "fm": 0},
    24: {"seg": "SEG24C", "n_t": 196, "t": 114, "eq": 82,  "fm": 0},
    32: {"seg": "SEG32C", "n_t": 270, "t": 116, "eq": 154, "fm": 0},
    2:  {"seg": "SEG02C", "n_t": 263, "t": 112, "eq": 151, "fm": 0},
    # T8 (boot-32 target band, rig /tmp/tq8; fresh-phase-1 census
    # 20261030): counts = /tmp/tailband16/census.json canon (t/eq axis
    # 109/89, 92/73, 81/58, 64/64; fm 0 all four) - pending the phase-1
    # OBJ-vintage reconciliation gate below.
    54: {"seg": "SEG54C", "n_t": 198, "t": 109, "eq": 89},
    22: {"seg": "SEG22C", "n_t": 165, "t": 92,  "eq": 73},
    43: {"seg": "SEG43C", "n_t": 139, "t": 81,  "eq": 58},
    5:  {"seg": "SEG05C", "n_t": 128, "t": 64,  "eq": 64},
    # T6 (boot-31 band, rig /tmp/tq6): the four unlanded big bands.
    # Counts = /tmp/tailband16/census.json canon, re-verified against
    # the boot-29 canon /tmp/m16base/MAIN16.DLL md5 3cc204da (575,440 B,
    # 54/57, tail 976/976): 48 = 403t/14c/3fm/10eq, 20 = 143/194,
    # 25 = 134/151, 10 = 139/126 - no pinning needed (canon == tree).
    # ord 48 carries two stated (not closed) permanents:
    #   seg_extra 18 - the BCC cutover module O48TW9N (fn9 tween fpu14,
    #   cand [0x624,0x820) = 0x1fc B vs the iso slice [0x624,0x80e) =
    #   0x1ea B) is +18 B: chain end = iso seglen + 18, and the NE entry
    #   carries size == minalloc == 7,684 on both axes (no unclosed
    #   minalloc delta).  seat_delta - the +18 B shifts CONTENT and
    #   LABEL HOMES only: an
    #   iso seat S >= 0x80e renders its NE row AT seat S (identity; the
    #   sub sits at cand cellrel S - cand_base, reading the cand word
    #   at content S - 0x12), and additive mints sit at cand position =
    #   the numeric iso t2 (the fd56 render law).  Probe round-1
    #   falsified mapping the ROW seat +0x12 (t+326/c+319); rounds 2-3
    #   prove the identity law (t=22/c=14 exact designed floors).
    #   The 14 cand-only rows = the seat-absorption class (ord-53's 52
    #   law): O48TW9N renders its OWN 17 WIN87EM FP_PATCH alg3 imports +
    #   2 _TEXT far pointers at BCC codegen seats (0x69b..0x710) that
    #   differ from the iso seats (0x695..0x710); 13 alg3 + 1 st3 sit at
    #   seats the iso table does not carry -> c=14.  A sidecar injector
    #   can only ADD records, so they are the designed c floor until the
    #   parked BCC -f cutover kit lands (o48_objhints PREDICT table).
    48: {"seg": "SEG48C", "n_t": 416, "t": 403, "eq": 12, "fm": 1,
         "seg_extra": 18, "seat_delta": {"from": 0x80e, "delta": 0x12}},
    20: {"seg": "SEG20C", "n_t": 337, "t": 143, "eq": 194},
    25: {"seg": "SEG25C", "n_t": 285, "t": 134, "eq": 151},
    10: {"seg": "SEG10C", "n_t": 265, "t": 139, "eq": 126},
    # T9 (boot-33 target band, rig /tmp/tq9; fresh-phase-1 census
    # 20261030, 764 OBJs): the final four non-perm bands + ord-1 (the
    # _TEXT entry segment).  Counts = /tmp/tailband16/census.json canon
    # (31: 109/63/46, 56: 112/49/63, 36: 89/33/56, 3: 28/13/15, all
    # c=0 fm=0; 1: 267/35/227 fm=5 - the five FM seats = WIN87EM-vs-
    # USER import re-binds, S1CTYPE x4 + S1EXITC x1).
    31: {"seg": "SEG31C", "n_t": 109, "t": 63, "eq": 46, "fm": 0},
    56: {"seg": "SEG56C", "n_t": 112, "t": 49, "eq": 63, "fm": 0},
    36: {"seg": "SEG36C", "n_t": 89, "t": 33, "eq": 56, "fm": 0},
    3:  {"seg": "SEG03C", "n_t": 28, "t": 13, "eq": 15, "fm": 0},
    # ord 1 = _TEXT (SEAT_SEGNAME; the entry segment).  Its +1 B linked
    # seglen (cand 24582 vs iso 24581) is the M16PermDiag trailing-00
    # permanent: the OBJ chain end == iso seglen EXACTLY (seg_extra 0;
    # last cell S1TIMEB ends 0x6005) and no fixup seat reaches the pad
    # (max iso seat 0x526f) - every ledger row closes independently of
    # it (T9 pad note).
    1:  {"seg": "_TEXT", "n_t": 267, "t": 35, "eq": 227, "fm": 5},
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


_MODREF_DLL = {1: "KERNEL", 2: "USER", 3: "WIN87EM"}
               # 3 = WIN87EM (T9: ord-1 iso import rows bind modref 3)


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


def walk_subs_bytes(body):
    """(p0, loc, fd, pend, mpo) per FIXUPP subrecord - the 015 sec-3
    form table (identical law to ext8fix.walk_subs; mirrored here so
    the generator never imports the injector): frame datum iff frame
    method in (0,1,2); target datum iff T=0 (1-B idx, method 3 = 2 B);
    disp16 iff targ <= 2."""
    p = 0
    while p < len(body):
        b0 = body[p]
        if not (b0 & 0x80) or p + 3 > len(body):
            p += 1
            continue
        p0 = p
        loc = (b0 >> 2) & 0xF
        mpo = ((b0 & 3) << 8) | body[p + 1]
        fd = body[p + 2]
        F, frame = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        p += 3
        try:
            if frame in (0, 1, 2):
                x = body[p]
                p += 2 if x & 0x80 else 1
            elif F == 0 and frame == 3:
                p += 2
            if T == 0:
                x = body[p]
                p += 2 if x & 0x80 else 1
            elif (targ & 3) == 3:
                p += 2
            else:
                x = body[p]
                p += 2 if x & 0x80 else 1
            if targ <= 2:
                p += 2
        except IndexError:
            return
        if p > len(body):
            return
        yield p0, loc, fd, p, mpo


def anchored_subs(stems, ch, segname, objdir):
    """{(stem, absoff): (led_off, mpo, loc, fd)} for every FIXUPP
    subrecord the seg's staged OBJs carry FOR segname - the
    FIXUPP-agnostic form-exact walk (obj_gate's inverted-F reader
    desyncs on the fd10/fd14 forms these cells carry, readout 022; and
    the fm restamp law needs the cand sub's exact form+seat, not just
    its existence).  Only LEDATAs declaring segname's SEGDEF index
    count: multi-segment modules (BCC cells carry _DATA + the code
    seg) would otherwise pollute the seat map with foreign fixups."""
    out = {}
    for stem, base, _end in ch:
        p = _obj_path(stem, objdir)
        if not os.path.exists(p):
            continue
        data = open(p, "rb").read()
        segs, _pubs = module_facts(p)
        want = next((i for i, sd in segs.items()
                     if sd.get("name", "") == segname), None)
        if want is None:
            continue
        i, led, led_seg = 0, None, None
        while i + 3 <= len(data):
            t = data[i]
            ln = struct.unpack_from("<H", data[i + 1:i + 3])[0]
            if ln < 1 or i + 3 + ln > len(data):
                break
            b = data[i + 3:i + 3 + ln - 1]
            if t in (0xA0, 0xA2):
                x = b[0]
                if x & 0x80:
                    led_seg = ((x & 0x7F) << 8) | b[1]
                    led = struct.unpack_from("<H", b, 2)[0]
                else:
                    led_seg = x
                    led = struct.unpack_from("<H", b, 1)[0]
            elif t == 0x9C and led is not None and led_seg == want:
                for p0, loc, fd, _pend, mpo in walk_subs_bytes(b):
                    out[(stem, base + led + mpo)] = (led, mpo, loc, fd)
            i += 3 + ln
    return out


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


def led_images(stems, ch, segname, objdir):
    """{stem: bytes} - the cell's merged LEDATA image for segname
    (target-seg chunks only).  THE RENDER-WORD TRUTH: TLINK's fixup
    equation consumes the LEDATA bytes at the seat, which on the BCC
    fd54-self seats are 00 00 while the linked image is forced ff ff
    (the M-law, 012 boots #68/#71; GD0E90T measured this run: the cand
    row rendered t2 = base + 0 with LEDATA word 0)."""
    out = {}
    for stem, _base, _end in ch:
        p = _obj_path(stem, objdir)
        if not os.path.exists(p):
            continue
        data = open(p, "rb").read()
        segs, _pubs = module_facts(p)
        want = next((i for i, sd in segs.items()
                     if sd.get("name", "") == segname), None)
        if want is None:
            continue
        img = bytearray()
        i = 0
        while i + 3 <= len(data):
            t = data[i]
            ln = struct.unpack_from("<H", data[i + 1:i + 3])[0]
            if ln < 1 or i + 3 + ln > len(data):
                break
            b = data[i + 3:i + 3 + ln - 1]
            if t in (0xA0, 0xA2):
                x = b[0]
                if x & 0x80:
                    si = ((x & 0x7F) << 8) | b[1]
                    off = struct.unpack_from("<H", b, 2)[0]
                    d = b[4:]
                else:
                    si = x
                    off = struct.unpack_from("<H", b, 1)[0]
                    d = b[3:]
                if si == want:
                    if len(img) < off + len(d):
                        img.extend(bytes(off + len(d) - len(img)))
                    img[off:off + len(d)] = d
            i += 3 + ln
        out[stem] = bytes(img)
    return out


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
                        load_ne(iso_path, ordn)["recs"]
                        if r["t1"] != 57 and not r["alg"]} \
        | {"_DATA"}
    chains = {nm: build_chain(stems, nm, objdir) for nm in sorted(need)}
    if not chains.get(segname):
        raise Refuse(f"empty chain for {segname}")
    ch = chains[segname]
    # T6: an ord whose band carries a module-length permanent states it
    # (ORD_SPEC seg_extra; ord 48's O48TW9N +18 B class): the chain end
    # must equal iso seglen + seg_extra == the base canon seglen (the
    # tree's-own-truth law below, applied to the OWN segment).
    seg_extra = spec.get("seg_extra", 0)
    if ch[-1][2] != load_ne(iso_path, ordn)["seglen"] + seg_extra:
        raise Refuse(f"chain {segname} end {ch[-1][2]:#x} != iso seglen "
                     f"+ {seg_extra}")
    # T6 seat map (ORD_SPEC seat_delta; ord 48): iso seats at/after
    # `from` sit at cand seat + delta inside the same logical cell (the
    # +18 B permanent: CONTENT/LABEL law only - the NE row seat is the
    # iso seat NUMBER (probe round-1 correction: mapping seats +delta
    # rendered every post-junction row 0x12 seats high, t+326/c+319).
    # The sub sits at cand cellrel soff - cand_base; on post-junction
    # cells that reads the cand content at iso_seat - delta (the word
    # the render law consumes); label/mint homes sit at cand position
    # = numeric iso t2.  No row carries a `seat` field.
    sdm = spec.get("seat_delta")

    def cand_seat(soff):
        return soff

    uni = pub_universe(stems, chains, objdir)
    for t1, nm in ((r["t1"], segname_for(r["t1"])) for r in
                   load_ne(iso_path, ordn)["recs"]
                   if r["t1"] not in (ordn, 57) and not r["alg"]):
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
    subs_map = anchored_subs(stems, ch, segname, objdir)
    anchored = {off for _s, off in subs_map}
    led_img = led_images(stems, ch, segname, objdir)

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
        cseat = cand_seat(r["soff"])
        cell = next((s for s, b, e in ch if b <= cseat < e), None)
        if cell is None:
            raise Refuse(f"iso site {r['soff']:#x} (cand {cseat:#x}) owns "
                         "to no staged cell")
        cell_start = next(b for s, b, e in ch if s == cell)
        cellrel = cseat - cell_start
        span = SPAN.get(r["stn"], 2)
        seam = next((off for off, dlen in ledata_seams(cell, objdir)
                     if off < cellrel + span and cellrel < off), None)
        cell_len = next(e - b for s2, b, e in ch if s2 == cell)
        # cell-end straddle: the seat word crosses into the next cell -
        # the per-OBJ image cannot carry it (sim EC1354L rel 119/120,
        # readout 027) - same park class as the chunk seam
        if (seam is not None or cellrel + span > cell_len) \
                and cseat not in anchored:
            row = {"idx": r["idx"], "soff": f"0x{r['soff']:04x}",
                   "f1": f"0x{r['f1']:02x}", "f2": f"0x{r['f2']:02x}",
                   "t1": r["t1"], "t2": f"0x{r['t2']:04x}",
                   "img": r["img"], "cell": cell,
                   "family": "seam", "route": "park", "foldsafe": False,
                   "probe": None, "mints": [],
                   "word": "0xffff"}
            if cseat != r["soff"]:
                row["seat"] = f"0x{cseat:04x}"
            parked.append(row)
            rows.append(row)
            continue
        row = {"idx": r["idx"], "soff": f"0x{r['soff']:04x}",
               "f1": f"0x{r['f1']:02x}", "f2": f"0x{r['f2']:02x}",
               "t1": r["t1"], "t2": f"0x{r['t2']:04x}",
               "img": r["img"], "cell": cell}
        if cseat != r["soff"]:
            row["seat"] = f"0x{cseat:04x}"
        if cseat in anchored:
            crec = cand_by.get(cseat)
            if crec and (crec["f1"], crec["f2"], crec["t1"], crec["t2"]) != \
                    (r["f1"], r["f2"], r["t1"], r["t2"]) and r["alg"] == 1:
                # FMi (TQ4, ord-45): an anchored import-by-ordinal pair
                # whose cell EXTDEF binds the WRONG IMPORT.LIB entry
                # (measured: __MOD_TOOLHELP/__MOD_MMEDIA/__MOD_COMMDLG
                # -> KERNEL 0x212/0x213/0x214 vs iso GLOBALLOCK/
                # GLOBALUNLOCK/GLOBALSIZE 0x12/0x13/0x14, 9 seats in
                # O45_0D24/O45_112E/O45_133D).  Closure = the T10 law
                # restamp: re-point the fd56 sub's EXTDEF datum to the
                # iso (modref, ordinal) entry name - in place, the seat
                # keeps its stream position (the 026 fm law).
                _led, _mpo, _loc, fd_old = subs_map[(cell, cseat)]
                if fd_old != 0x56:
                    raise Refuse(f"FMi seat {r['soff']:#x}: cand sub fd "
                                 f"{fd_old:#04x} is not the fd56 import "
                                 "form - park it (unmeasured class)")
                word = int.from_bytes(
                    led_img[cell][cellrel:cellrel + 2], "little")
                row.update(family="FMi",
                           route="st3_imp_fd56",
                           restamp=True, sym=imp_name(r["t1"], r["t2"]),
                           replace={"led": _led, "mpo": _mpo,
                                    "old_fd": f"0x{fd_old:02x}"},
                           disp="0x0000", foldsafe=True,
                           probe=None, mints=[],
                           word=f"0x{word:04x}")
                n_fm += 1
                rows.append(row)
                continue
            if crec and (crec["f1"], crec["f2"], crec["t1"], crec["t2"]) != \
                    (r["f1"], r["f2"], r["t1"], r["t2"]) \
                    and r["stn"] == 2 and not r["alg"] and not int(r["add"]):
                # a form-mismatch pair at a live seat (OFFSET-non-add
                # both sides).  Closure routes by the MEASURED cand sub
                # form (anchored_subs; readout 026):
                #   fd54 targ4 (SEGDEF-self, renders the cell base; the
                #     LEDATA word does not feed it) -> FM FORM SWAP to
                #     fd50-T0 + disp16 (fd55 = the boot-74 falsifier)
                #   fd14 (GRPDEF-frame) -> FM form swap to the R-DG fd10
                #   fd50 (disp-based) -> FM park (TQ2 TU11F6: the
                #     word-edit law falsified on this class)
                #   anything else -> FMr park (the datum-carry class)
                _led, _mpo, _loc, fd_old = subs_map[(cell, cseat)]
                word = int.from_bytes(
                    led_img[cell][cellrel:cellrel + 2], "little")
                common = {"word": f"0x{word:04x}", "mints": []}
                if fd_old == 0x54 and (fd_old & 7) == 4:
                    d = (r["t2"] - word - cell_start) & 0xFFFF
                    row.update(family="FM", route="st2_self_T0",
                               restamp=True,
                               replace={"led": _led, "mpo": _mpo,
                                        "old_fd": f"0x{fd_old:02x}"},
                               disp=f"0x{d:04x}", foldsafe=True,
                               probe=None, **common)
                    n_fm += 1
                elif fd_old == 0x14:
                    g = dg_anchor_for(ordn, row.get("cell"))
                    d = (r["t2"] - word - g) & 0xFFFF
                    row.update(family="FM", route="st2_dgroup_fd10",
                               restamp=True,
                               replace={"led": _led, "mpo": _mpo,
                                        "old_fd": f"0x{fd_old:02x}"},
                               disp=f"0x{d:04x}", foldsafe=True,
                               probe=None, **common)
                    n_fm += 1
                else:
                    row.update(family="FMr", route="park",
                               cand_t2=f"0x{crec['t2']:04x}",
                               foldsafe=False, probe="R-FMr",
                               **common)
                    parked.append(row)
                rows.append(row)
                continue
            if crec and (crec["f1"], crec["f2"], crec["t1"], crec["t2"]) != \
                    (r["f1"], r["f2"], r["t1"], r["t2"]):
                # FMr (T6, ord 48 @0x710): an anchored st3/st5 seat whose
                # cand sub targets the WRONG symbol (cand 1:0ce7 vs iso
                # self 48:080e - the O48TW9N codegen far-call seat).  No
                # measured restamp law re-points a foreign fd52 EXTDEF
                # in place (the 026 fm law covers fd54/fd14 only); park
                # (TQ2's FMr class) - the fm-park rides `parked`, so
                # inj + parked + n_fm still reconciles t + fm.
                # FMWave probe verdict (20261031): the self-target
                # re-point IS closable in the plan but TLINK FOLDS a
                # same-segment self fixup at this 9A site (the P2 fold
                # law) - the window-6 st3_self_T0 restamp rendered NO NE
                # row (t +1).  No public exists at SEG48C:0x80e (the L3b
                # re-point is unavailable), so the seat stays PARKED:
                # the designed closure remains the parked O48 BCC -f
                # cutover kit (o48_objhints PREDICT).
                word = int.from_bytes(
                    led_img[cell][cellrel:cellrel + 2], "little")
                row.update(family="FMr", route="park",
                           cand_t2=f"0x{crec['t2']:04x}",
                           foldsafe=False, probe="R-FMr", mints=[],
                           word=f"0x{word:04x}")
                parked.append(row)
                rows.append(row)
                continue
            row.update(family="W4A", route="keep", foldsafe=True,
                       probe=None, mints=[])
            n_eq += 1
            rows.append(row)
            continue
        st, alg, add = r["stn"], r["alg"], int(r["add"])
        # the render word = the seat's LEDATA word (LE, the low word of
        # the operand) - TLINK's fixup equation consumes the LEDATA
        # bytes; on the TASM cells they equal the iso image bytes (DB-
        # verbatim), on the BCC fd54-self seats the linked image is
        # forced ff ff while the LEDATA stays 00 00 (the M-law,
        # 012 boots #68/#71; GD0E90T measured, readout 026)
        if add:
            word = 0
        else:
            word = int.from_bytes(
                led_img[cell][cellrel:cellrel + 2], "little")
        common = {"word": f"0x{word:04x}", "mints": []}
        if alg == 3:
            # FIP (T6, ord 48): the st5/alg3/add1 rows - the WIN87EM
            # FP_PATCH import class (13 t-rows @0x695..0x6fa inside the
            # O48TW9N fn9 window, plus 3 more in the O48F3N fn3 span
            # that ride the eq/cand side).  No injector render law is
            # measured for the alg-3 import form (the FI fd52 law is
            # alg-1 only; t1 is a MODREF here, not a segment); the
            # designed closure is the parked BCC -f cutover kit
            # (o48_objhints PREDICT).  Park = the t floor.
            row.update(family="FIP", route="park", foldsafe=False,
                       probe="R-FIP", **common)
            parked.append(row)
            rows.append(row)
            continue
        if alg == 1:
            nm = imp_name(r["t1"], r["t2"])
            row.update(family="FI", route=f"st{st}_fi_fd52", sym=nm,
                       anchor_pos=0, disp="0x0001", foldsafe=True,
                       probe=None, **common)
            rows.append(row)
            continue
        if r["t1"] == 57 and st == 2 and not add:
            g = dg_anchor_for(ordn, row.get("cell"))
            d = (r["t2"] - word - g) & 0xFFFF
            row.update(family="DG", route="st2_dgroup_fd10",
                       disp=f"0x{d:04x}", foldsafe=True,
                       probe=None if PROBE_GATES["R-DG"] == "green"
                       else "R-DG", dga=f"0x{g:04x}", **common)
        elif st == 2 and add:
            nm = f"@Op{r['t1']}_{r['t2']:04x}$qnv"
            if nm not in uni and not any(x["name"] == nm for x in mints):
                # the fd56 render is t2 = public offset EXACT (no disp),
                # so the mint sits at the NUMERIC iso t2 - on a
                # seat-mapped band (ord 48) that is the iso NUMBER, not
                # the +delta structure home: the byte-tie law is the
                # table plane, and the image-plane shift is the band's
                # standing permanent (M16PermDiag), not ours.
                home = r["t2"]
                tgt = next((s for s, b, e in
                            chains.get(segname_for(r["t1"]), [])
                            if b <= home < e), None)
                if tgt is None:
                    raise Refuse(f"additive home {nm}: no cell")
                mints.append({"name": nm, "cell": tgt, "kind": "additive",
                              "off": f"0x{home:04x}"})
            row.update(family="F2", route="st2_add_fd56", sym=nm,
                       foldsafe=True, probe=None, **common)
        elif st == 2 and not add and r["t1"] != ordn:
            # T9 (ord 56): cross-seg OFFSET plain rows - s2x was 0 on
            # every ord through boot-32 (015 sec 2.2 fact 1); the o56
            # band carries 15 -> _TEXT.  Round-1 (/tmp/tq9probe)
            # FALSIFIED loc2 fd52-EXTDEF for the plain form: TLINK
            # renders (02,04,soff,seg,pub+disp) - the additive flag is
            # baked in and the word is not consumed.  Round-2 MEASURED
            # the fd54 stub law: fd54 + a zero-len _TEXT stub SEGDEF
            # (class CODE) merges into ord 1 and renders (02,00,soff,1,
            # datum + stub_base) with img ff ff kept - stub_base = the
            # target segment's CAND seglen (0x6006 = 0x6005 content end
            # + the ord-1 +1 pad; uniform 15/15).  datum := t2 -
            # stub_base closes the row EXACT (the 147 sec-1 T05 law at
            # a stubbed target).
            sbase = load_ne(base_path, r["t1"])["seglen"]
            row.update(family="F3x", route="st2_cross_fd54",
                       tseg=segname_for(r["t1"]),
                       datum=f"0x{(r['t2'] - sbase) & 0xFFFF:04x}",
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

    # census reconciliation (the 015 sec-4 laws; fm rows close by
    # restamp - neither injectable nor parked nor eq)
    n_inj = sum(1 for x in rows if x["route"] not in ("keep", "park")
                and not x.get("restamp")
                and x["route"] != "st2_datum_restamp")
    # n_fm counts RESTAMPS only; fm-parks ride in parked (TQ2's
    # arithmetic, generalized: inj + parks_t == t, restamps + parks_fm
    # == fm  =>  inj + parked + n_fm == t + fm)
    if n_inj + len(parked) + n_fm != census["t"] + census.get("fm", 0) \
            or n_eq != census["eq"]:
        raise Refuse(f"row census mismatch: inj {n_inj} + parked "
                     f"{len(parked)} + fm-restamps {n_fm} != "
                     f"t {census['t']} + fm {census.get('fm', 0)} "
                     f"or eq {n_eq} != {census['eq']}")
    eqrow = next(x for x in rows if x["route"] == "keep")
    man = {
        "ord": ordn, "dgroup": 57, "seg": segname,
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
                             "FIP: the st5/alg3 WIN87EM FP_PATCH import "
                             "form has no measured injector law (FI is "
                             "alg-1); the parked O48 BCC -f cutover kit "
                             "is the designed closure" if p.get("family")
                             == "FIP" else
                             "FMr: anchored seat whose cand sub targets a "
                             "foreign symbol (no measured fd52 EXTDEF "
                             "re-point law; the 026 fm law covers fd54/"
                             "fd14 only)" if p.get("family") == "FMr" else
                             "LEDATA chunk-seam straddle: the seat word "
                             "crosses the chunk boundary and renders "
                             "+0x100-corrupted (sim O44_0F4A 0x132d, "
                             "readout 021)"))
                   for p in parked],
        "probe_gates": PROBE_GATES,
        "dg_anchor": DG_ANCHORS.get(ordn, DG_ANCHOR_DEFAULT),
        "seat_delta": sdm,
        "seg_extra": seg_extra,
        # c > 0 = the seat-absorption permanent: a stream byte-tie is
        # impossible (cand-only rows interleave), so the injector's
        # sandwich barriers foreign subs instead of refusing (T6, 48)
        "c_floor": bool(census.get("c", 0)),
        "emission": "iso-sequence",
    }
    out = os.path.join(outdir, f"ledger_{ordn}.json")
    json.dump(man, open(out, "w"), indent=1)
    fam = collections.Counter(x["family"] for x in rows)
    print(f"ledger_{ordn}.json: {len(rows)} rows ({n_inj} injectable, "
          f"{len(parked)} parked, {n_eq} keep, {n_fm} fm-restamp); "
          f"families {dict(fam)}; mints {len(mints)}")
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
