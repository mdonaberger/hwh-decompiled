#!/usr/bin/env python3
"""appc_zone.py — Phase-D APPC measurement driver (host-side).

Aligned-union measurement of one .OBJ against a zone of MAIN16.DLL seg 27,
using the SAME convention as the recorded probe numbers (102/108 = 94.44%):
  - anchor = the placement whose target start == zone start;
  - walk-forward resyncing byte compare over [zlo, zhi);
  - comparable = bytes masked on NEITHER side (both target NE fixups and
    module FIXUPP/holes are excluded from the denominator);
  - hard = comparable bytes that are equal;
  - divergences = comparable bytes that differ, with resync skips recorded.

Usage: python3 appc_zone.py  (table in-file, prints one line per function)
"""
import os
import sys

sys.path.insert(0, "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/src2/tools")
import omf_match as OM

WORK = os.path.expanduser("~/.cache/hh-borland/work/APPC")
TPATH, TORD = "iso_extract/MAIN16.DLL", 27

# file, zone-lo, zone-hi  (spans from src2/app/DRAFT-10d0.md)
FUNCS = [
    ("MNE075A", 0x075a, 0x07e5),
    ("MTC0C6A", 0x0c6a, 0x0cc2),
    ("MCI0CC2", 0x0cc2, 0x0cda),
    ("MID12DA", 0x12da, 0x131f),
    ("PSC1594", 0x1594, 0x160c),
    ("PSR1698", 0x1698, 0x1706),
    ("PSD1706", 0x1706, 0x17a3),
    ("MA18B2",  0x18b2, 0x1944),
    ("MCD1968", 0x1968, 0x1a18),
    ("MTL1A18", 0x1a18, 0x1a68),
    ("MM1A68",  0x1a68, 0x1ae2),
    ("POP1AE2", 0x1ae2, 0x1c36),
    ("MO1C36",  0x1c36, 0x1c99),
    ("FS1C99",  0x1c99, 0x1ce0),
    ("MF1CE0",  0x1ce0, 0x1d7b),
    ("SC1D7B",  0x1d7b, 0x1e2f),
]

# app-window2 2026-10-20: MA on the EXTENDED extent (its EH block head
# chains from 0x188e); rows are EH2 cell names (work/EH2 OBJs).
MAIN16X_FUNCS = [
    ("MA_BASE",   0x188e, 0x1944),
    ("MA_NPV",    0x188e, 0x1944),
    ("MA_OPDEL",  0x188e, 0x1944),
    ("MA_DPV",    0x188e, 0x1944),
    ("MA_GUARD",  0x188e, 0x1944),
    ("MA_WE",     0x188e, 0x1944),
    ("MA_WDE",    0x188e, 0x1944),
    ("MCD_BASE",  0x1968, 0x1a18),
    ("MCD_BDEL",  0x1968, 0x1a18),
    ("MCD_VB",    0x1968, 0x1a18),
    ("MA_O1",     0x188e, 0x1944),
    ("MCD_O1",    0x1968, 0x1a18),
    ("MA18B2",    0x188e, 0x1944),
    ("MCD1968",   0x1968, 0x1a18),
]

# HH16 (EXE) P3-promoted drafts (p3-drafts-2026-10-20.md). Rows carry
# their OWN NE ordinal: 1010 -> ord 3, 10d8 -> ord 28, 1140 -> ord 41.
# The two contiguous two-function files measure as one walk:
# GSP4DEE = the six 1140 stubs [0xa2d,0xae4), PDP09C1 = hub + callee
# [0x09c1,0x0a9a).
HH16_FUNCS = [
    ("PDP09C1", 3, 0x09c1, 0x0a9a),
    ("LSD10D8", 28, 0x0000, 0x0090),
    ("LSD0090", 28, 0x0090, 0x00d9),
    ("LSD00D9", 28, 0x00d9, 0x00fa),
    ("LSD00FA", 28, 0x00fa, 0x011a),
    ("LSD011A", 28, 0x011a, 0x015a),
    ("GSP4DEE", 41, 0x0a2d, 0x0ae4),
]

# app-compile3 2026-10-20: the seg-27 completion drafts. MEI1380.OBJ is
# ONE module (MenuId + shared EH block + Z1 + Z2 + Z3); its _TEXT run
# [0x1380,0x1594) = Z1 + Z2-table + Z2 + Z3-table + Z3 is contiguous in
# the target, so the Z-run measures as one walk; MenuId's own zone row
# reads the same OBJ through the in/pre anchor. MAA17C7 gets two rows:
# the full extent (EH table [0x17a3,0x17c7) + function) and a
# function-only fallback in case BCC emits function-first.
SEG27Z_FUNCS = [
    ("MEI1380", 0x1380, 0x1594),
    ("MEI1380", 0x12da, 0x131f),
    ("MAA17C7", 0x17a3, 0x188e),
    ("MAA17C7", 0x17c7, 0x188e),
]

# app-window4 2026-10-20: HH16.EXE seg 12 (gid 0x1058, 6693 B), the
# token family (p1-draft-1058-2026-10-20.md wiring notes). Two OBJs for
# the same ordinal: M0.CPP = the 18 HH16-owned Module* fns
# [0x0000,0x03a0) and MC3A0.CPP = the 20 crosswalk token fns
# [0x03a0,0x1a25); the 1-byte 0x00 gap at 0x039f is the TU boundary.
# Row spans are the PROLOGUE-STUB offsets (the span table's
# segment-relative starts; the decomp FUN_ offsets are +4 post-stub).
SEG12_FUNCS = [
    ("M0", 12, 0x0000, 0x002b),
    ("M0", 12, 0x002b, 0x0056),
    ("M0", 12, 0x0056, 0x007f),
    ("M0", 12, 0x007f, 0x00aa),
    ("M0", 12, 0x00aa, 0x00e8),
    ("M0", 12, 0x00e8, 0x0134),
    ("M0", 12, 0x0134, 0x016e),
    ("M0", 12, 0x016e, 0x01a0),
    ("M0", 12, 0x01a0, 0x01d0),
    ("M0", 12, 0x01d0, 0x01fc),
    ("M0", 12, 0x01fc, 0x025b),
    ("M0", 12, 0x025b, 0x0283),
    ("M0", 12, 0x0283, 0x029d),
    ("M0", 12, 0x029d, 0x02c9),
    ("M0", 12, 0x02c9, 0x02fb),
    ("M0", 12, 0x02fb, 0x0331),
    ("M0", 12, 0x0331, 0x036f),
    ("M0", 12, 0x036f, 0x039f),
    ("MC3A0", 12, 0x03a0, 0x03c8),
    ("MC3A0", 12, 0x03c8, 0x041d),
    ("MC3A0", 12, 0x041d, 0x0447),
    ("MC3A0", 12, 0x0447, 0x068c),
    ("MC3A0", 12, 0x068c, 0x06bc),
    ("MC3A0", 12, 0x06bc, 0x086e),
    ("MC3A0", 12, 0x086e, 0x0a8d),
    ("MC3A0", 12, 0x0a8d, 0x0ad2),
    ("MC3A0", 12, 0x0ad2, 0x0afd),
    ("MC3A0", 12, 0x0afd, 0x0c7c),
    ("MC3A0", 12, 0x0c7c, 0x0ccc),
    ("MC3A0", 12, 0x0ccc, 0x0dcb),
    ("MC3A0", 12, 0x0dcb, 0x0e8a),
    ("MC3A0", 12, 0x0e8a, 0x0ed7),
    ("MC3A0", 12, 0x0ed7, 0x0f2f),
    ("MC3A0", 12, 0x0f2f, 0x0f43),
    ("MC3A0", 12, 0x0f43, 0x1781),
    ("MC3A0", 12, 0x1781, 0x1869),
    ("MC3A0", 12, 0x1869, 0x1911),
    ("MC3A0", 12, 0x1911, 0x1a25),
]

PRESETS = {
    "main16":  (TPATH, TORD, FUNCS),
    "main16x": (TPATH, TORD, MAIN16X_FUNCS),
    "hh16":    ("iso_extract/HH16.EXE", None, HH16_FUNCS),
    "main16z": (TPATH, TORD, SEG27Z_FUNCS),
    "hh16s12": ("iso_extract/HH16.EXE", None, SEG12_FUNCS),
}

# app-window4 follow-up 2026-10-20: the BC 3.1 A/B probes. ACTR10D0 =
# the seg-27 family viability cell (MenuEntryCtor [0x06d8,0x075a));
# MTC0C6A rides its main16 row. The M0 probe decodes against hh16s12.
BC31AB_FUNCS = [
    ("ACTR10D0", 0x06d8, 0x075a),
    ("MTC0C6A",  0x0c6a, 0x0cc2),
]

PRESETS["bc31ab"] = (TPATH, TORD, BC31AB_FUNCS)

# closer-compile 2026-10-21: MAIN16 ord 24 (gid 0x10b8, the RefArray
# family; DRAFT-10b8.md census + the 12 P1 drafts). -WD band (the
# b8-DGROUP MAIN16 head class). Spans = the census prologue-walk
# bounds; RF0575/RD06BB/RR0727 abut (FindItem's users follow it).
ORD24_FUNCS = [
    ("RF0575", 0x0575, 0x06bb),
    ("RD06BB", 0x06bb, 0x0727),
    ("RR0727", 0x0727, 0x0781),
    ("RR07A5", 0x07a5, 0x07e9),
    ("RF0AD0", 0x0ad0, 0x0b12),
    ("RF0C20", 0x0c20, 0x0c62),
    ("SC0C62", 0x0c62, 0x0cba),
    ("SD0CBA", 0x0cba, 0x0d20),
    ("LC0D20", 0x0d20, 0x0d78),
    ("LD0D78", 0x0d78, 0x0de4),
    ("RG0EC1", 0x0ec1, 0x0f0e),
    ("RG0F0E", 0x0f0e, 0x0f6b),
]

PRESETS["ord24"] = (TPATH, 24, ORD24_FUNCS)

# probe-compile 2026-10-21: the ord-24 EXTENSION (p1-roll2 §4.1, the 16
# corrected-bounds rows for the 14 new drafts; the ZA0048 trio is one
# module = three rows). The original 12 rows above stay; stems not in
# the workdir print NO OBJ (use work/O24/OBJ for the full 28-row table).
ORD24X_FUNCS = ORD24_FUNCS + [
    ("ZA0048", 0x0048, 0x00de),
    ("ZA0048", 0x011a, 0x019d),
    ("ZA0048", 0x01d9, 0x025c),
    ("TT025C", 0x025c, 0x048d),
    ("TD048D", 0x048d, 0x0551),
    ("SA0781", 0x0781, 0x07a5),
    ("SF07E9", 0x07e9, 0x080c),
    ("DR080C", 0x080c, 0x0878),
    ("EN08EA", 0x08ea, 0x08ff),
    ("DD0947", 0x0947, 0x09e9),
    ("DC09E9", 0x09e9, 0x0ad0),
    ("EN0B12", 0x0b12, 0x0b27),
    ("PD0B27", 0x0b27, 0x0b93),
    ("PC0B93", 0x0b93, 0x0c20),
    ("CA0DE4", 0x0de4, 0x0e62),
    ("CD0E62", 0x0e62, 0x0ec1),
]

PRESETS["ord24x"] = (TPATH, 24, ORD24X_FUNCS)

# probe-compile 2026-10-21: MAIN16 ord 25 (gid 0x10c0; p1-roll2 §2.1/§4.1
# — the 19 function-span rows; inter-function data runs emit from the EH
# modules and are not measured rows).
ORD25_FUNCS = [
    ("ZB0048", 0x0048, 0x00de),
    ("ZB0048", 0x011a, 0x019d),
    ("ZB0048", 0x01d9, 0x025c),
    ("MI025C", 0x025c, 0x02d8),
    ("MI02D8", 0x02d8, 0x0331),
    ("MI0331", 0x0331, 0x03cb),
    ("MD03EF", 0x03ef, 0x04b7),
    ("RP0667", 0x0667, 0x0b5c),
    ("RB0BC8", 0x0bc8, 0x0c55),
    ("BU0C55", 0x0c55, 0x0ced),
    ("BF0D11", 0x0d11, 0x0dd0),
    ("OB0DD0", 0x0dd0, 0x0e7f),
    ("BS0E7F", 0x0e7f, 0x0ed7),
    ("PL0FF3", 0x0ff3, 0x1365),
    ("RS136D", 0x136d, 0x13fe),
    ("BU1422", 0x1422, 0x14c8),
    ("SF1510", 0x1510, 0x1616),
    ("SC163A", 0x163a, 0x1730),
    ("AD1730", 0x1730, 0x177a),
]

PRESETS["ord25"] = (TPATH, 25, ORD25_FUNCS)

# gate-window 2026-10-21: the 31 seg-27 gap functions (gap-tickets §2.2
# coverage map) + the two staged-TU-merge include bodies measured through
# their hosts (GA04C4 includes MNE075A; GC0CDA includes MCI0CC2 — the
# merged module carries both, so the payload spans read from the host
# OBJ). Row names = the compile-window OBJ stems in work/GAP/OBJ.
GAP27_FUNCS = [
    ("GA0048", 0x0048, 0x00de),   # MenuEntryInit1 (unit 1)
    ("GA0048", 0x011a, 0x019d),   # MenuEntryInitList1
    ("GA0048", 0x01d9, 0x025c),   # MenuEntryInitKey1
    ("GA025C", 0x025c, 0x036c),   # PoseCreate
    ("GA025C", 0x036c, 0x03d9),   # PoseDestroy
    ("GA025C", 0x03d9, 0x042f),   # PoseReset1
    ("GA025C", 0x042f, 0x044a),   # PoseQuery99
    ("GA025C", 0x044a, 0x045f),   # PoseNoop
    ("GA04C4", 0x04c4, 0x055a),   # MenuEntryInit2 (unit 2)
    ("GA04C4", 0x0596, 0x0619),   # MenuEntryInitList2
    ("GA04C4", 0x0655, 0x06d8),   # MenuEntryInitKey2
    ("GA04C4", 0x075a, 0x07e5),   # MNE075A body via the GA04C4 merge
    ("GA04C4", 0x0871, 0x091c),   # MenuEntryDup
    ("GA04C4", 0x0982, 0x0ab2),   # MenuEntryBuild
    ("GA04C4", 0x0afa, 0x0be1),   # MenuEntryFormat
    ("GB07E5", 0x07e5, 0x084d),   # MenuEntryDtor
    ("GB0BE1", 0x0be1, 0x0c18),   # MenuEntryUnlink
    ("GB0C18", 0x0c18, 0x0c6a),   # MenuEntryUnlinkHide
    ("GC0CDA", 0x0cc2, 0x0cda),   # MCI0CC2 body via the GC0CDA merge
    ("GC0CDA", 0x0cda, 0x0dd4),   # MenuEntryCreate
    ("GD0E90", 0x0e90, 0x0f26),   # MenuEntryInit3 (unit 3)
    ("GD0E90", 0x0f62, 0x0fe5),   # MenuEntryInitList3
    ("GD0E90", 0x1021, 0x10a4),   # MenuEntryInitKey3
    ("GD10A4", 0x10a4, 0x1105),   # PoseRecCreate
    ("GD10A4", 0x1105, 0x115e),   # PoseRecDestroy
    ("GD10A4", 0x115e, 0x120c),   # PoseRecSetup
    ("GD10A4", 0x120c, 0x1221),   # PoseRecNoop
    ("GD10A4", 0x1221, 0x123c),   # PoseRecGetMinus1
    ("GD10A4", 0x123c, 0x12ae),   # PoseRecCount
    ("GD10A4", 0x12ae, 0x12da),   # PoseRecDrop8
    ("GE160C", 0x160c, 0x1698),   # PoseCreateE
    ("GF1DA8", 0x1da8, 0x1dcb),   # CommitForward
    ("GF1DCB", 0x1dcb, 0x1e1f),   # CommitDispatch
]

PRESETS["gap27"] = (TPATH, TORD, GAP27_FUNCS)

# probe-compile 2026-10-21: MC3A0 R4 measure (owner-shapes §4/§8) — the
# SEG12 rows with the Span merge applied (TokenSpanTail retired; the
# target [0x0ed7,0x0f43) is ONE 108-B function). TokenQuery rides its
# own row [0x1781,0x1869) — the fresh measure after the broken-OBJ
# falsification.
S12R4_FUNCS = [r for r in SEG12_FUNCS if not (r[0] == "MC3A0" and r[2] in (0x0ed7, 0x0f2f))]
S12R4_FUNCS.append(("MC3A0", 12, 0x0ed7, 0x0f43))

PRESETS["s12r4"] = ("iso_extract/HH16.EXE", None, S12R4_FUNCS)

RESYNC = 8   # clean-run length that certifies a resync
MAXSKIP = 40


def resync(data, tmask, img, mmask, t, m, zhi):
    """Try to recover alignment after a divergence. Returns (dt, dm) skips,
    or (1, 1) if nothing certifies (treat as 1:1 garbage)."""
    for k in range(1, MAXSKIP + 1):          # module-only bytes (skip in m)
        if m + k >= len(img):
            break
        if all(t + j < zhi and m + k + j < len(img)
               and not tmask[t + j] and not mmask[m + k + j]
               and data[t + j] == img[m + k + j] for j in range(RESYNC)):
            return 0, k
    for k in range(1, MAXSKIP + 1):          # target-only bytes (skip in t)
        if t + k >= zhi:
            break
        if all(t + k + j < zhi and m + j < len(img)
               and not tmask[t + k + j] and not mmask[m + j]
               and data[t + k + j] == img[m + j] for j in range(RESYNC)):
            return k, 0
    return 1, 1


def measure(data, tmask, img, mmask, zlo, zhi, m0, lead=0):
    # lead = target bytes at zone start with NO module counterpart:
    # comparable, hard-missed, walked past (app-window2 extension).
    t, m = zlo + lead, m0
    hard = comp = lead
    tmaskd = mmaskd = 0
    divs = []          # (toff, tbyte, mbyte)
    skips = []         # (toff, 'module+2B' | 'target+3B') resync events
    while t < zhi and m < len(img):
        if tmask[t] or mmask[m]:
            if tmask[t]:
                tmaskd += 1
            if mmask[m]:
                mmaskd += 1
            t += 1
            m += 1
            continue
        comp += 1
        if data[t] == img[m]:
            hard += 1
            t += 1
            m += 1
        else:
            divs.append((t, data[t], img[m]))
            dt, dm = resync(data, tmask, img, mmask, t, m, zhi)
            if (dt, dm) != (1, 1):
                skips.append((t, f"m+{dm}" if dm else f"t+{dt}"))
            t += dt
            m += dm
    return hard, comp, tmaskd, mmaskd, divs, skips


def main():
    # app-window2 2026-10-20: preset + optional work dir override.
    #   python3 appc_zone.py [main16|main16x|hh16] [workdir]
    preset = sys.argv[1] if len(sys.argv) > 1 else "main16"
    workdir = sys.argv[2] if len(sys.argv) > 2 else WORK
    tpath, tdef_ord, funcs = PRESETS[preset]
    segs = {}   # tord -> (data, tmask, index)

    print(f"== appc_zone preset={preset} target={tpath} work={workdir}")
    print(f"{'func':9s} {'span':8s} {'msz':>4s} {'plc':>3s} {'anch':>4s} "
          f"{'hard':>5s} {'comp':>5s} {'pct':>7s} {'Tmsk':>4s} {'Mmsk':>4s} "
          f"{'div':>3s} {'skips'}")
    for row in funcs:
        if len(row) == 4:
            name, tord, zlo, zhi = row
        else:
            name, zlo, zhi = row
            tord = tdef_ord
        if tord not in segs:
            data, fixups, _ = OM.ne_seg_with_fixups(tpath, tord)
            n = len(data)
            tmask = bytearray(n)
            for off, span in fixups:
                for k in range(off, min(off + span, n)):
                    tmask[k] = 1
            segs[tord] = (data, tmask, OM.build_index(data, tmask))
        data, tmask, index = segs[tord]
        path = os.path.join(workdir, name + ".OBJ")
        if not os.path.exists(path):
            print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} ---- NO OBJ IN WORK DIR")
            continue
        ms, _, _, _, _ = OM.parse_lib(path)
        rows = []
        for mod in ms:
            for si in sorted(mod["segs"]):
                img = mod["segs"][si]
                if len(img) < OM.NG:
                    continue
                mmask = bytearray(len(img))
                for pos in mod["wild"].get(si, set()):
                    if pos < len(img):
                        mmask[pos] = 1
                for pos in mod["holes"].get(si, set()):
                    if pos < len(img):
                        mmask[pos] = 1
                pls = OM.match_module_seg(data, tmask, index, img, mmask)
                if not pls:
                    continue
                merged = OM.merge_placements([pl + (1,) for pl in pls])
                rows.append((len(img), len(pls), merged, img, mmask, si, mod))
        if not rows:
            print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} ---- NO PLACEMENT ANYWHERE")
            continue
        # prefer a placement anchored at zlo; else a merged range that
        # CONTAINS zlo (module offset mapped through the range); else a
        # range that starts RIGHT of zlo — the zone head then has no
        # module counterpart and counts as comparable-but-missed (lead).
        pick = None
        for mlen, npls, merged, img, mmask, si, mod in rows:
            for tl, tr, ql, qr, hard_, seg in merged:
                if tl == zlo:
                    pick = (mlen, npls, img, mmask, si, ql, tl, "on")
                    break
            if pick:
                break
        if pick is None:
            for mlen, npls, merged, img, mmask, si, mod in rows:
                for tl, tr, ql, qr, hard_, seg in merged:
                    if tl < zlo < tr:
                        pick = (mlen, npls, img, mmask, si,
                                ql + (zlo - tl), tl, "in")
                        break
                if pick:
                    break
        if pick is None:
            for mlen, npls, merged, img, mmask, si, mod in rows:
                for tl, tr, ql, qr, hard_, seg in merged:
                    if zlo < tl:
                        pick = (mlen, npls, img, mmask, si, ql, tl, "pre")
                        break
                if pick:
                    break
        if pick is None:
            mlen, npls, merged, img, mmask, si, mod = rows[0]
            tl0 = merged[0][0] if merged else -1
            print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} {mlen:4d} {npls:3d} "
                  f"0x{tl0:04x} ---- NO ON-TARGET ANCHOR (placements elsewhere)")
            continue
        mlen, npls, img, mmask, si, ql, tl, tag = pick
        m0 = ql - (tl - zlo) if tag == "pre" else ql
        lead = 0
        if m0 < 0:
            lead, m0 = -m0, 0
        hard, comp, tmaskd, mmaskd, divs, skips = measure(
            data, tmask, img, mmask, zlo, zhi, m0, lead)
        pct = 100.0 * hard / comp if comp else 0.0
        sk = ",".join(f"0x{t:04x}:{s}" for t, s in skips) or "-"
        print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} {mlen:4d} {npls:3d}  {tag:4s} "
              f"{hard:5d} {comp:5d} {pct:6.2f}% {tmaskd:4d} {mmaskd:4d} "
              f"{len(divs):3d} {sk}")
        for t, tb, mb in divs:
            print(f"          div 0x{t:04x}  T:{tb:02x} M:{mb:02x}")


if __name__ == "__main__":
    main()
