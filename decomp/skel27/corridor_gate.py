#!/usr/bin/env python3
"""corridor_gate.py — host-side corridor truth for the RTL8 graft lanes
(ticket 002-task-rtl8-corridors, org run 20261022-2100).

The CEO runs this after each boot; it never touches the VM. Three modes:

  state  — measured DGROUP truth: ord-57 length of the boot DLL vs the
           target, byte-exact prefix, and a tail census (which member
           corridor fingerprints still ride the extracted-lib tail).
  gate   — per compiled member OBJ: place its _DATA contribution at the
           corridor span (rtl-3 doc §1 table), byte-compare vs the target
           with fixup sites masked and self-segment fixup OFFSET halves
           verified exactly (the pointer re-encode law, made precise from
           the OBJ's own FIXUPP records). _BSS sizes are reported (they
           count toward DGROUP length but not toward corridor bytes).
  plan   — project the S27CUT-A.RSP corridor-region chain from 0x4014
           (the G1 landing line) using the OBJ files present in the boot
           tree: per-contribution placement, corridor-span alignment,
           overlap/gap detection, projected post-boot length.

Paths default to the relocated VM tree (repo .vm/work = drive D:) and the
ISO reference extraction. Exit 0 only when every requested check passes.

Laws: obj_gate.py is cell truth for DB-verbatim cells (gate DG4462T.ASM
with `obj_gate --asm decomp/skel27/DG4462T.ASM=0x4462-0x4466 ...`); this
tool extends the same OMF parsing to BCC member OBJs. Corridor spans
(MAIN16.DLL ord 57, the measured target homes): FILES [0x4014,0x43fc) =
the full 50-entry _streams at _NFILE_=50 (1,000 B), FILES2
[0x43fc,0x4462) = 102 B (_nfile 2 + _openfd 100), IOERROR
[0x4466,0x44c2) 92 B (91 emitted + 1 TLINK WORD pad), PERROR
[0x45aa,0x487a) 720 B (r1 boot law: perror.c emits 720, vendor lib too;
the 6 B [0x487a,0x4880) = the DG487AT seam), WCFNCPTR
[0x4880,0x4888) 8 B, SETARGV0 [0x4a9c,0x4abc) 32 B (31 emitted + pad);
seams [0x4462,0x4466) = DG4462T and [0x487a,0x4880) = DG487AT.
(The rtl-3 doc's "94/42/400 B"
labels are the pre-full-array corridor-era sizes; the spans above are the
homes the graft must tile.)

G8 (2026-10-23): the three parked members land and six carriers retire
from the LINK. The close law, all measured: exit.c's _DATA 14 B (three
`dummy` fn ptrs + the `destructed` static) takes [0x4a6e,0x4a7c);
atexit.c's `int _atexitcnt = 0` (_DATA 2 B) takes [0x4a6c,0x4a6e); the
_DATA chain ends 0x4eb4 (DG4E8C4T re-cut), C0D's _FPSEG
(`__FPVector dd 001626h`, 4 B) lands [0x4eb4,0x4eb8); the SE zone
[0x4eb8,0x4f0c) = the INITDATA+EXITDATA class blocks (DG4EB8AT 36 +
SETARGV0's own entries 12 + DG4EB8BT 30 + DG4F06XT 6, merged in RSP
order); the BSS block [0x4f0c,0x5196) = ATEXIT._BSS 128 (_atexittbl) +
SUBALLOC._BSS 6 (_SubAllocClientData) + DG4F0CBT 516 = 650 zeros on
disk. DGROUP closes at 20,886 = minalloc, cseg 57, prefix FULL. The
flags row (0x0d21 vs the target's 0x0d61) is the NE PRELOAD bit 0x40:
present on every target segment; the cand's code ords carry it via
S27.DEF's `CODE PRELOAD MOVEABLE DISCARDABLE`, DGROUP has no PRELOAD
declaration - the lever is a DEF `SEGMENTS _DATA PRELOAD`-class line
(S27.DEF is another lane's; staged as a separate boot lens). The bit
lives in the NE segment table, not the segment image - byte-neutral.

G8-r1 (2026-10-23, after the 00:29 boot): four measured failure modes
fixed. (1) -WD PREDEFINEs __DLL__ and -U__DLL__ cannot undefine it - the
SUBALLOC TU compiled empty; the rtlvar variant source #undefs it. (2) The
/c case law: C0D.OBJ (TASM without /ml) emits CAPS publics/extdefs while
the BCC members emit mixed - the C0D cell gains /ml (the C0DG source
spellings ARE the BCC forms; __LockDLL retyped to the abs-0:0 __LOCKDLL
form it resolves against). (3) The pulled CWL putc.c member owns the
`0d`+pad seam head at [0x487a,0x487c) (`static char cr = '\\r'` - the
r1-era "content no member TU emits" is now identified); putc.c's
`static unsigned char c` (1-B _BSS) + pad, and the lib suballoc 6-B _BSS
(un-suppressed while the TU compiled empty), were the +2 _DATA and the +8
_BSS over the law.
(4) The remaining undefined `__CG_QUIET` = DOCUMENTED DEBT: the target's
own exit zone [0x4986,0x4a52) in ord 1 carries ZERO fixup records - the
vendor shipped the far-call unresolved (the t1-debt law); the site sits in
ord-1's unmatched-multiset zone, zero DGROUP impact. Predicted residual
undefined set: {__CG_QUIET} exactly.
"""
import argparse
import os
import struct
import sys

from obj_gate import GateError, eval_asm, expand_lidata, ne_segment, omf_records

REPO_TARGET = "iso_extract/MAIN16.DLL"
VM_DLL = ".vm/work/SKEL27/MAIN16.DLL"
VM_OBJ = ".vm/work/SKEL27/OBJ"
VM_RSP = "decomp/skel27/S27CUT-A.RSP"   # the staged intent (repo copy)

ORD57 = 57
CHAIN_ANCHOR = 0x4014          # G1 landed: prefix runs to the FILES corridor
TARGET_END = 0x5196            # 20,886: the closed DGROUP law

# corridor member -> (span start, span end exclusive)
CORRIDORS = {
    "FILES.OBJ": (0x4014, 0x43FC),
    "FILES2.OBJ": (0x43FC, 0x4462),
    "IOERROR.OBJ": (0x4466, 0x44C2),
    "PERROR.OBJ": (0x45AA, 0x487A),
    "WCFNCPTR.OBJ": (0x4880, 0x4888),
    "SETARGV0.OBJ": (0x4A9C, 0x4ABC),
    "ATEXIT.OBJ": (0x4A6C, 0x4A6E),   # _atexitcnt = 0 (explicit-zero _DATA)
    "EXIT.OBJ": (0x4A6E, 0x4A7C),     # 3x dummy fn ptr + destructed static
    "PUTC.OBJ": (0x487A, 0x487C),     # `static char cr = '\r'` 1 B + pad
}   # SUBALLOC.OBJ: no _DATA span (its 6 B are _BSS; see G8_LAW)
SEAM = ("DG4462T.OBJ", 0x4462, 0x4466)

# every chain contribution's target home (cells + H_CHKSTK's final slot);
# the corridor members' homes live in CORRIDORS above. G8 retirees
# DG4A6ET/DG4A32T/DG4A7AT/DG4E8CT/DG4EB8T/DG4F0CT are gone from the LINK
# (still compiled as gate artifacts); their zones now belong to the
# re-cuts/class cells + the members.
CELL_HOMES = {
    "DG4462T.OBJ": 0x4462,
    "DG487AT.OBJ": 0x487A,
    "DG44C2T.OBJ": 0x44C2,
    "DG4888T.OBJ": 0x4888,
    "DG4945T.OBJ": 0x4945,
    "DG49FET.OBJ": 0x49FE,
    "H_CHKSTK.OBJ": 0x4A14,
    "DG4A32CT.OBJ": 0x4A32,
    "DG4A7CT.OBJ": 0x4A7C,
    "DG4ABCT.OBJ": 0x4ABC,
    "DG4C9AT.OBJ": 0x4C9A,
    "DG4E5DT.OBJ": 0x4E5D,
    "DG4E84T.OBJ": 0x4E84,
    "DG4E8C4T.OBJ": 0x4E8C,
}

# S27CUT-A.RSP corridor-region order after the G1 cells (doc §6 order +
# the G8 close): DG4EB8AT links before SETARGV0 and DG4EB8BT/DG4F06XT/
# DG4F0CBT after it ONLY to fix the _INIT_/_EXIT_/_BSS merge order -
# they carry no _DATA and do not advance the _DATA chain.
CHAIN_ORDER = [
    "FILES.OBJ", "FILES2.OBJ", "DG4462T.OBJ", "IOERROR.OBJ", "DG44C2T.OBJ",
    "PERROR.OBJ", "PUTC.OBJ", "DG487CT.OBJ", "WCFNCPTR.OBJ", "DG4888T.OBJ",
    "DG4945T.OBJ", "DG49FET.OBJ", "H_CHKSTK.OBJ", "DG4A32CT.OBJ", "ATEXIT.OBJ",
    "SUBALLOC.OBJ", "EXIT.OBJ", "DG4A7CT.OBJ", "DG4EB8AT.OBJ", "SETARGV0.OBJ",
    "DG4ABCT.OBJ", "DG4C9AT.OBJ", "DG4E5DT.OBJ", "DG4E84T.OBJ",
    "DG4E8C4T.OBJ", "DG4EB8BT.OBJ", "DG4F06XT.OBJ", "DG4F0CBT.OBJ",
]

# G8/G8-r1 measured laws: per-OBJ contributions used ONLY while the OBJ is
# not yet in the boot tree (pending). Member sizes = the CWL.LIB SEGDEF
# truth for the same sources (atexit.c 50/2/128, exit.c 199/14/0,
# suballoc.cpp 10/0/6, putc.c 970/1/1) cross-checked on the boot MAPs;
# cell sizes = the gated ASM spans.
G8_LAW = {
    "ATEXIT.OBJ": {"_DATA": 2, "_BSS": 128},
    "EXIT.OBJ": {"_DATA": 14},
    "SUBALLOC.OBJ": {"_DATA": 0, "_BSS": 6},
    "PUTC.OBJ": {"_DATA": 1, "_BSS": 1},
    "DG4A32CT.OBJ": {"_DATA": 58},
    "DG4A7CT.OBJ": {"_DATA": 32},
    "DG4E8C4T.OBJ": {"_DATA": 40},
    "DG487CT.OBJ": {"_DATA": 4},
    "DG4EB8AT.OBJ": {"_INIT_": 36},
    "DG4EB8BT.OBJ": {"_INIT_": 30},
    "DG4F06XT.OBJ": {"_EXIT_": 6},
    "DG4F0CBT.OBJ": {"_BSS": 514},
}

# TLINK DGROUP class law (measured, 22:57 cand MAP): NULL 0x24 -> PARA
# pad to 0x30 -> _DATA contributions -> _FPSEG -> _INIT_ -> _EXIT_ ->
# _BSS. The G8 close: _DATA ends 0x4EB4, _FPSEG 4 B (C0D __FPVector,
# `dd 001626h` post-fix), INIT block 72 + EXIT block 12 = the SE zone
# [0x4eb8,0x4f0c), BSS block 650 = [0x4f0c,0x5196) zeros on disk.
TARGET_DATA_END = 0x4EB4
FPSEG_LEN = 4

LOC_SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 1, 5: 4}

KIT_DIR = os.path.dirname(os.path.abspath(__file__))


def asm_declared_len(objname):
    """Total DB bytes the sibling .ASM declares (TASM cells); None when no
    ASM sits beside the OBJ or it does not parse. The r1 freshness law:
    the ASM compiles at the next boot, so a stale OBJ defers to it."""
    path = os.path.join(KIT_DIR, objname[:-4] + ".ASM")
    if not os.path.exists(path):
        return None
    try:
        img, mask, labels, publics, extrns = eval_asm(path)
        return len(img)
    except Exception:
        return None


# ------------------------------------------------------------------ OMF

def parse_module(path):
    """Module dict: named-segment images, _DATA bytes, _BSS size, _DATA
    fixups [(site, span, tkind, tidx, disp)], publics, extdefs."""
    mod = {"path": path, "names": [""], "data": None, "bss": 0,
           "fixups": [], "pubs": [], "extdefs": [], "segdefs": {},
           "cur_seg": None, "notes": [], "min_align": 2}
    for t, c in omf_records(open(path, "rb").read(), path):
        if t == 0x96:                                   # LNAMES
            p = 0
            while p < len(c):
                nl = c[p]
                p += 1
                mod["names"].append(c[p:p + nl].decode("latin1"))
                p += nl
        elif t in (0x98, 0x99):                         # SEGDEF
            acbp = c[0]
            idx = len(mod["segdefs"]) + 1
            nm = mod["names"][c[3]] if c[3] < len(mod["names"]) else "?"
            mod["segdefs"][idx] = {
                "name": nm,
                "len": struct.unpack_from("<H", c, 1)[0],
                "align": (acbp >> 5) & 7,
                "img": bytearray(),
            }
        elif t == 0x8C:                                 # EXTDEF
            p = 0
            while p < len(c):
                nl = c[p]
                p += 1
                mod["extdefs"].append(c[p:p + nl].decode("latin1"))
                p += nl + 1
        elif t in (0x90, 0x91):                         # PUBDEF
            p = 1
            seg = c[p]
            p += 1
            if seg == 0:
                p += 2
            while p + 1 < len(c):
                nl = c[p]
                p += 1
                nm = c[p:p + nl].decode("latin1")
                p += nl
                off = struct.unpack_from("<H", c, p)[0]
                p += 3
                sn = mod["segdefs"].get(seg, {}).get("name", f"?s{seg}")
                mod["pubs"].append((sn, off, nm))
        elif t in (0xA0, 0xA2):                         # LEDATA / LIDATA
            seg = c[0]
            off = struct.unpack_from("<H", c, 1)[0]
            data = expand_lidata(c[3:], path) if t == 0xA2 else bytes(c[3:])
            sd = mod["segdefs"].setdefault(seg, {
                "name": "?", "len": 0, "align": 2, "img": bytearray()})
            img = sd["img"]
            if off > len(img):
                img.extend(b"\x00" * (off - len(img)))
            end = off + len(data)
            if end > len(img):
                img.extend(b"\x00" * (end - len(img)))
            img[off:end] = data
            mod["cur_seg"] = seg
        elif t == 0x9C:                                 # FIXUPP
            walk_fixupp(mod, c, path)
    for idx, sd in mod["segdefs"].items():
        if sd["name"] == "_DATA":
            mod["data"] = bytes(sd["img"])
        elif sd["name"] == "_BSS":
            mod["bss"] = max(sd["len"], len(sd["img"]))
        if sd["align"] == 1 and sd["name"] == "_DATA":
            mod["min_align"] = 1
    return mod


def walk_fixupp(mod, c, path):
    """FIXUPP subrecords, attributed to the most recent data record's
    segment (the obj_gate law: BCC emits LEDATA immediately before the
    FIXUPP record that patches it). Yields (site, span, tkind, tidx,
    disp)."""
    p = 0
    while p < len(c):
        b0 = c[p]
        if not (b0 & 0x80):
            mod["notes"].append("THREAD subrecord skipped "
                                f"(0x{b0:02x})")
            mod["threads"] = mod.get("threads", 0) + 1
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
                p += 1
        disp = 0
        if T == 0:
            tkind = {0: "seg", 1: "grp", 2: "ext", 3: "abs"}[targ & 3]
            tidx = c[p]
            p += 1
        else:
            tkind = {0: "seg", 1: "grp", 2: "ext"}[targ & 3]
            if (targ & 3) == 3:
                tidx = struct.unpack_from("<H", c, p)[0]
                p += 2
            else:
                tidx = c[p]
                p += 1
            if not (targ & 4):                # P=0: displacement follows
                disp = struct.unpack_from("<H", c, p)[0] if span == 4 \
                    else c[p]
                p += 2 if span == 4 else 1
        if span is None:
            mod["notes"].append(f"FIXUPP loc{loc} unspanned, skipped")
            continue
        mod["fixups"].append((mod["cur_seg"], mpo, span, tkind, tidx, disp))


def data_fixups(mod):
    idx = next((i for i, sd in mod["segdefs"].items()
                if sd["name"] == "_DATA"), None)
    return [fx for fx in mod["fixups"] if fx[0] == idx]


# ----------------------------------------------------------------- gate

def gate_obj(tgt, objpath, lo, hi=None):
    """Gate one member OBJ's _DATA vs the target span."""
    mod = parse_module(objpath)
    if mod["data"] is None:
        return False, [f"{objpath}: no _DATA contribution"]
    data = mod["data"]
    if hi is None:
        hi = lo + len(data)
    rows = [f"{os.path.basename(objpath)}: _DATA {len(data)} B, "
            f"_BSS {mod['bss']} B vs span [{lo:#06x},{hi:#06x}) "
            f"{hi - lo} B"]
    want = tgt[lo:lo + len(data)]
    if len(want) != len(data):
        return False, rows + ["  span past segment end -> FAIL"]
    pad = 0
    if len(data) != hi - lo:
        pad = (hi - lo) - len(data)
        # TLINK WORD-segdef pad law: an odd-length WORD contribution is
        # followed by 1 zero pad byte before the next even home (proved:
        # IOERROR 91->0x44c2, SETARGV0 31->0x4abc; the r1 boot tail).
        if pad != 1 or (lo + len(data)) % 2 != 1:
            return False, rows + [f"  LENGTH {len(data)} != {hi - lo} -> FAIL"]
        if tgt[lo + len(data)] != 0:
            return False, rows + ["  TLINK pad byte nonzero -> FAIL"]
    ok = True
    mask = bytearray(len(data))
    ledger = {}
    for site, span, tkind, tidx, disp in sorted(
            (fx[1:] for fx in data_fixups(mod))):
        for k in range(site, min(site + span, len(data))):
            mask[k] = 1
        name = mod["extdefs"][tidx - 1] if (
            tkind == "ext" and 0 < tidx <= len(mod["extdefs"])) \
            else f"{tkind}{tidx}"
        ledger[(span, name)] = ledger.get((span, name), 0) + 1
        if tkind in ("seg", "grp") and span in (2, 4) \
                and not mod.get("threads"):
            # pointer re-encode law: the offset half (low word) must be
            # span_lo + disp in the target image; the segment/frame half
            # is linker-supplied and masked. NOT asserted for THREAD-
            # based fixups (BCC emits frame/target threads whose datum
            # this walk does not resolve; the byte gate stays masked and
            # authoritative there — proved on FILES._streams).
            exp = struct.pack("<H", (lo + disp) & 0xFFFF)
            twant = bytes(want[site:site + 2])
            if twant != exp:
                ok = False
                rows.append(f"  OFFSET LAW FAIL @{site:#06x}: target "
                            f"{twant.hex(' ')} != span({lo:#06x})+disp"
                            f"({disp:#x}) = {exp.hex(' ')}")
    for (span, name), cnt in sorted(ledger.items()):
        rows.append(f"  fixup ledger: {cnt} x span{span} -> {name}")
    if pad:
        rows.append(f"  +{pad} TLINK WORD pad to {hi:#06x} "
                    f"(odd WORD segdef law)")
    if mod.get("threads"):
        rows.append("  OFFSET LAW not asserted (THREAD-based fixups)")
    drift = []
    for i in range(len(data)):
        if mask[i] or data[i] == want[i]:
            continue
        if drift and drift[-1][1] == i:
            drift[-1][1] = i + 1
        else:
            drift.append([i, i + 1])
    if drift:
        ok = False
        rows.append(f"  DRIFT {sum(e - s for s, e in drift)} B in "
                    f"{len(drift)} runs:")
        for s, e in drift[:20]:
            rows.append(f"    +{s:04x} [{e - s}B] obj="
                        f"{data[s:e].hex(' ')} tgt={want[s:e].hex(' ')}")
    else:
        rows.append(f"  GATED 0 drift outside {sum(mask)} fixup-masked B")
    for note in mod["notes"][:3]:
        rows.append(f"  note: {note}")
    return ok, rows


# ---------------------------------------------------------------- state

def do_state(args):
    tgt, tl = ne_segment(args.target, ORD57)
    cand, cl = ne_segment(args.dll, ORD57)
    p = 0
    while p < min(tl, cl) and tgt[p] == cand[p]:
        p += 1
    print(f"target ord{ORD57} len {tl} (0x{tl:x})  "
          f"[closed DGROUP law: {TARGET_END} (0x{TARGET_END:x})]")
    print(f"boot   ord{ORD57} len {cl} (0x{cl:x})")
    print(f"byte-exact prefix [0,0x{p:x}) = {p} B; divergent tail "
          f"{max(cl - p, 0)} B")
    if p >= TARGET_END:
        print("tail census: the byte-exact prefix covers the whole "
              "corridor - every member/cell fingerprint is verified "
              "in-place by 'gate', not here (the divergent tail holds "
              "no corridor content)")
    else:
        print("tail census (corridor fingerprints in the divergent tail "
              f"[0x{p:x},0x{cl:x}):")
        tail = cand[p:cl]
        for name, (lo, hi) in sorted(CORRIDORS.items(), key=lambda kv: kv[1]):
            span = tgt[lo:hi]
            if not any(span):
                print(f"  {name:14s} zeros-only span, census n/a")
                continue
            i = tail.find(span)
            if i >= 0:
                print(f"  {name:14s} PRESENT at 0x{p + i:x} (lib member "
                      f"still extracted; owner OBJ suppresses it)")
            else:
                print(f"  {name:14s} absent (suppressed, not yet compiled, "
                      f"or non-50-_NFILE_ variant layout)")
        if cand[SEAM[1]:SEAM[2]] == tgt[SEAM[1]:SEAM[2]]:
            print(f"  {SEAM[0]:14s} seam bytes present at 0x{SEAM[1]:x}")
        else:
            print(f"  {SEAM[0]:14s} seam bytes absent (cell pending/shifted)")
    if cl == TARGET_END and p == TARGET_END:
        print("STATE: CLOSED (len 20,886, full byte-exact prefix)")
    else:
        print(f"STATE: open — len delta {cl - TARGET_END:+d} B, prefix "
              f"to 0x{p:x} (next corridor home)")
    return 0


# ----------------------------------------------------------------- gate

def do_gate(args):
    tgt, tl = ne_segment(args.target, ORD57)
    pairs = []
    for spec in args.obj:
        path, _, rng = spec.rpartition("=")
        lo, hi = (int(x, 0) for x in rng.split("-"))
        pairs.append((path, lo, hi))
    if not pairs:
        for name, (lo, hi) in CORRIDORS.items():
            p = os.path.join(args.objdir, name)
            if os.path.exists(p):
                pairs.append((p, lo, hi))
            else:
                print(f"{name}: OBJ not compiled yet, skipped")
    rc = 0
    gated = 0
    for path, lo, hi in pairs:
        ok, rows = gate_obj(tgt, path, lo, hi)
        gated += 1
        for r in rows:
            print(r)
        if not ok:
            rc = 1
    if not gated:
        print("GATE: nothing to gate (no corridor OBJs compiled yet)")
    elif rc == 0:
        print(f"GATE: ALL PASS ({gated} corridor OBJs)")
    else:
        print("GATE: FAILURES (above)")
    return rc


# ----------------------------------------------------------------- plan

def rsp_chain(path):
    """Corridor-region OBJ basenames from the A.RSP (the FILES.OBJ line —
    the 0x4014 anchor — through the ,MAIN16.DLL terminator). Trailing '+'
    continuation markers are stripped."""
    names, inregion = [], False
    for line in open(path, encoding="latin1"):
        s = line.strip()
        if "FILES.OBJ" in s and "D:\\SKEL27\\OBJ\\FILES.OBJ" in s:
            inregion = True
        if inregion:
            for tok in s.replace("D:\\SKEL27\\OBJ\\", "").split():
                tok = tok.strip("+").split(",")[0]
                if tok.upper().endswith(".OBJ"):
                    names.append(tok)
        if inregion and ",D:" in s:
            break
    return names


def do_plan(args):
    tgt, tl = ne_segment(args.target, ORD57)
    cand, cl = ne_segment(args.dll, ORD57)
    pfx = 0
    while pfx < min(tl, cl) and tgt[pfx] == cand[pfx]:
        pfx += 1
    order = rsp_chain(args.rsp)
    print(f"RSP corridor region: {len(order)} OBJs; anchor 0x"
          f"{CHAIN_ANCHOR:x} (G1 line), current prefix 0x{pfx:x}")
    rc = 0
    base = CHAIN_ANCHOR
    pending = []
    any_pending = any(not os.path.exists(os.path.join(args.objdir, n))
                      for n in order)
    init_b = exit_b = bss_b = 0
    for name in order:
        p = os.path.join(args.objdir, name)
        home = CORRIDORS.get(name, (None, None))[0]
        if home is None:
            home = CELL_HOMES.get(name)
        law_note = ""
        if os.path.exists(p):
            mod = parse_module(p)
            dsize = len(mod["data"] or b"")
            segname = "_DATA" if dsize else ""
            cls = {}
            for sd in mod["segdefs"].values():
                if sd["name"] in ("_INIT_", "_EXIT_", "_BSS"):
                    cls[sd["name"]] = cls.get(sd["name"], 0) \
                        + max(sd["len"], len(sd["img"]))
            if not dsize:
                for cn in ("_INIT_", "_EXIT_", "_BSS"):
                    if cls.get(cn):
                        segname, dsize = cn, cls[cn]
                        break
            align2 = mod["min_align"] == 2
            # r1 freshness law (members): a BCC member OBJ defers to the
            # G8_LAW vendor truth when it contradicts it (the empty
            # SUBALLOC.OBJ of the 00:29 boot; the variant recompiles at
            # the boot). Never link-stale-truth.
            law = G8_LAW.get(name)
            if law:
                obj_tot = (len(mod["data"] or b"")) + sum(cls.values())
                law_tot = sum(law.values())
                if obj_tot != law_tot:
                    law_note = (f"  ** OBJ STALE vs LAW (OBJ {obj_tot} B vs "
                                f"law {law_tot} B; recompiles at the boot) - "
                                f"law sizes used")
                    dsize = law.get("_DATA", 0)
                    segname = "_DATA" if dsize else ""
                    if not dsize:
                        for cn in ("_INIT_", "_EXIT_", "_BSS"):
                            if law.get(cn):
                                segname, dsize = cn, law[cn]
                                break
                    cls = {k: v for k, v in law.items()
                           if k in ("_INIT_", "_EXIT_", "_BSS")}
                    align2 = True
            # r1 freshness law (TASM cells): the OBJ defers to its sibling
            # ASM (the ASM recompiles at the next boot)
            if not law_note:
                asm_len = asm_declared_len(name)
                if asm_len is not None:
                    obj_tot = sum(max(sd["len"], len(sd["img"]))
                                  for sd in mod["segdefs"].values())
                    if obj_tot != asm_len:
                        law_note = (f"  ** OBJ STALE (OBJ {obj_tot} B vs ASM "
                                    f"{asm_len} B; recompiles at the boot) - "
                                    f"ASM size used")
                        if segname == "_DATA":
                            dsize = asm_len
                        elif segname:
                            dsize = asm_len
                            cls[segname] = asm_len
        else:
            pending.append(name)
            law = G8_LAW.get(name, {})
            segname = "_DATA" if "_DATA" in law else ""
            dsize = law.get(segname, 0)
            if not dsize:
                for cn in ("_INIT_", "_EXIT_", "_BSS"):
                    if law.get(cn):
                        segname, dsize = cn, law[cn]
                        break
            cls = {k: v for k, v in law.items()
                   if k in ("_INIT_", "_EXIT_", "_BSS")}
            align2 = True
            law_note = " (G8 law; OBJ pending)"
        init_b += cls.get("_INIT_", 0)
        exit_b += cls.get("_EXIT_", 0)
        bss_b += cls.get("_BSS", 0)
        if segname == "_DATA":
            pad = 1 if (align2 and base & 1) else 0
            start, end = base + pad, base + pad + dsize
            tag = ""
            if home is not None and start != home:
                if any_pending:
                    tag = f"  (home {home:#06x} — informational while OBJs " \
                          f"are pending)"
                else:
                    tag = f"  ** SPAN MISMATCH: home {home:#06x}"
                    rc = 1
            print(f"  {name:14s} [{start:#06x},{end:#06x}) {dsize} B"
                  f"{' +pad' if pad else ''}{law_note}{tag}")
            base = end
        else:
            print(f"  {name:14s} {segname or 'zero'}-contribution "
                  f"{dsize} B -> class block{law_note}")
    fp_end = base + FPSEG_LEN
    init_end = fp_end + init_b
    exit_end = init_end + exit_b
    bss_pad = bss_b & 1          # the odd-WORD segdef law inside the block
    bss_tot = bss_b + bss_pad
    bss_end = exit_end + bss_tot
    print(f"  {'_FPSEG':14s} [{base:#06x},{fp_end:#06x}) {FPSEG_LEN} B "
          f"(C0D __FPVector dd 001626h)")
    print(f"  {'_INIT_':14s} [{fp_end:#06x},{init_end:#06x}) {init_b} B "
          f"(INITDATA class block: DG4EB8AT + SETARGV0 + DG4EB8BT)")
    print(f"  {'_EXIT_':14s} [{init_end:#06x},{exit_end:#06x}) {exit_b} B "
          f"(EXITDATA class block: SETARGV0 + DG4F06XT)")
    print(f"  {'_BSS':14s} [{exit_end:#06x},{bss_end:#06x}) {bss_tot} B "
          f"(BSS class block: PUTC + ATEXIT + SUBALLOC + DG4F0CBT; zeros "
          f"on disk{' + %d pad' % bss_pad if bss_pad else ''})")
    print(f"PLAN: _DATA chain [0x{CHAIN_ANCHOR:x},0x{base:x}) of the "
          f"{TARGET_DATA_END - CHAIN_ANCHOR} B the chain must tile; "
          f"DGROUP projection closes at {bss_end} ({bss_end:#x}) of the "
          f"{TARGET_END} law")
    if pending:
        print(f"PLAN: {len(pending)} OBJ pending "
              f"({', '.join(pending)}) - G8 law sizes used for the "
              f"projection")
    if base != TARGET_DATA_END:
        print(f"PLAN: ** _DATA chain does NOT tile to 0x{TARGET_DATA_END:x} "
              f"(ends 0x{base:x}, delta {base - TARGET_DATA_END:+d})")
        rc = 1
    if bss_end != TARGET_END:
        print(f"PLAN: ** DGROUP projection does NOT close at "
              f"{TARGET_END} (delta {bss_end - TARGET_END:+d}; check the "
              f"class blocks against the SE/BSS zone laws)")
        rc = 1
    elif not pending and base == TARGET_DATA_END:
        print(f"PLAN: G8 CLOSE predicted: DGROUP exactly {TARGET_END} / "
              f"minalloc {TARGET_END} (minalloc=len law) / prefix 0x"
              f"{TARGET_END:x} FULL / cseg 57; flags 0x0D61 staged as the "
              f"separate DEF PRELOAD boot lens (S27.DEF is another lane's)")
    else:
        print(f"PLAN: G8 CLOSE predicted {TARGET_END} on law sizes; "
              f"re-run after the boot OBJs land")
    print("PLAN: lib-pull watch: setupio.c/setvbuf.c must NOT extract "
          "(the C0DG `extrn __setupio` lib-pull line is deleted; their "
          "+6 INITDATA/+4 _DATA were the r2 deltas)")
    print(f"target ord{ORD57} end 0x{tl:x} (len {TARGET_END} law)")
    return rc


# ----------------------------------------------------------------- main

def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--target", default=REPO_TARGET)
    ap.add_argument("--dll", default=VM_DLL)
    ap.add_argument("--objdir", default=VM_OBJ)
    ap.add_argument("--rsp", default=VM_RSP)
    ap.add_argument("--obj", action="append", default=[],
                    help="PATH=0xLO-0xHI corridor gate (repeatable; "
                    "default gates every compiled corridor member)")
    ap.add_argument("mode", nargs="?", default="state",
                    choices=["state", "gate", "plan"])
    args = ap.parse_args()
    try:
        if args.mode == "gate":
            return do_gate(args)
        if args.mode == "plan":
            return do_plan(args)
        return do_state(args)
    except GateError as e:
        print(f"GATE ERROR: {e}")
        return 2


if __name__ == "__main__":
    sys.exit(main())
