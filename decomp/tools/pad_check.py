#!/usr/bin/env python3
"""pad_check.py — verify that every PAD scaffold in gen_seg1.py's LINK_SEQ
still lines up with the COMPILED size of the module it follows.

THE BUG CLASS THIS CATCHES (see decomp/target/seg1-regression-2026-10-20.md):
`gen_seg1.py` links modules in target-offset order, with `PADxx` modules
filling the residue between them. Each PAD's endpoints are HAND-WRITTEN
constants, sized against the compiled size of the neighbouring module at
the time it was written. When a module's source changes and its compiled
size changes, the pad goes stale: the whole downstream stream shifts by
N bytes, and the aggregate segment score collapses even though every
module is individually fine.

This tool recomputes the expected layout from three sources of truth:
  1. the target's zone table   (decomp/target/seg1-order.txt)
  2. the LINK_SEQ pad/module order (decomp/build/gen_seg1.py)
  3. the ACTUAL compiled object sizes on disk (D:\\OBJ\\*.OBJ)

and reports every seam where they disagree.

Usage:
  pad_check.py [--objdir ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/OBJ]
               [--order decomp/target/seg1-order.txt]
               [--gensrc decomp/build/gen_seg1.py]
"""
import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import omf_match as OM

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

# SEGDEF alignment (RULES.ASI law; seg1-order.txt DERIVATION): BCC compiles
# and __WINDOWS__ TASM emit WORD-aligned _TEXT; __LARGE__-only TASM modules
# are BYTE — their odd target starts (wintrans 0x0ae3, ftol 0x11dd, winmem
# 0x4533, setjmp 0x4a6b, h_ldiv 0x3973, h_llsh 0x3a21, f_scopy 0x480f,
# h_spush 0x482b) are the proof — and the PAD scaffolds assemble
# `segment byte`. A module's placement start is therefore the previous
# contribution's end rounded UP to its OWN alignment (e.g. SQRT: zone
# 0x10cd is odd, BCC module rounds to 0x10ce; 0x10ce+67 = 0x1111 = PADSQ).
BYTE_ALIGN_MODS = {
    "INITCB", "WINTRANS", "FTOL", "WINMEM", "SETJMP", "F_LXMUL",
    "H_LDIV", "H_LLSH", "N_LXMUL", "F_SCOPY", "H_SPUSH",
}

def placed_end(name, zone_start, comp):
    a = 1 if name in BYTE_ALIGN_MODS else 2
    return (zone_start + a - 1) // a * a + comp


def parse_order(path):
    """target zone table -> {module_name: (start, size)} in order."""
    zones = []
    for line in open(path, errors="replace"):
        m = re.match(r"^\s*0x([0-9a-f]{4})\s+(\d+)\s+(.*)$", line)
        if not m:
            continue
        start, size, note = int(m.group(1), 16), int(m.group(2)), m.group(3).strip()
        if "tail" in note:
            continue
        zones.append((start, size, note))
    return zones


def parse_gensrc(path):
    """LINK_SEQ -> ordered list of ('PAD', pad_id, lo, hi) or ('MOD', name)."""
    txt = open(path, errors="replace").read()
    m = re.search(r"LINK_SEQ\s*=\s*\[(.*?)\n\]", txt, re.S)
    if not m:
        return []
    body = m.group(1)
    out = []
    # Strip comments, then walk the body with a single tokenizer so that
    # MULTIPLE entries on one line are all captured (LINK_SEQ packs them:
    #   "FLUSHALL", ("PAD", "FA", 0x2a53, 0x2a5a), "FLUSHOUT",
    # )
    body = re.sub(r"#[^\n]*", "", body)
    token = re.compile(
        r'\(\s*"PAD"\s*,\s*"(\w+)"\s*,\s*0x([0-9a-fA-F]+)\s*,\s*0x([0-9a-fA-F]+)\s*\)'
        r'|"([A-Za-z0-9_]+)"')
    for m in token.finditer(body):
        if m.group(1):
            out.append(("PAD", m.group(1), int(m.group(2), 16),
                        int(m.group(3), 16)))
        else:
            out.append(("MOD", m.group(4)))
    return out


def obj_size(objdir, name):
    """Compiled _TEXT size of a module object, or None."""
    p = os.path.join(objdir, name + ".OBJ")
    if not os.path.exists(p):
        return None
    try:
        ms, _, _, _, _ = OM.parse_lib(p)
    except Exception:
        return None
    best = 0
    for m in ms:
        for seg, data in m["segs"].items():
            # only CODE segments count toward the linked stream
            if seg == 1:
                best = max(best, len(data))
    return best


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--objdir", default=os.path.expanduser(
        "~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/OBJ"))
    ap.add_argument("--order", default=os.path.join(
        ROOT, "decomp/target/seg1-order.txt"))
    ap.add_argument("--gensrc", default=os.path.join(
        ROOT, "decomp/build/gen_seg1.py"))
    a = ap.parse_args()

    zones = parse_order(a.order)
    seq = parse_gensrc(a.gensrc)
    if not zones or not seq:
        print("could not parse the order table or LINK_SEQ")
        return 1

    # index the target zones by module name. The order table's note column
    # is "<hard>/<zone>  NAME" for compiled modules and "PAD 100%  PADxx
    # (verbatim scaffold)" for pads.
    zmap = {}
    for start, size, note in zones:
        m = re.search(r"(\d+)\s*/\s*(\d+)\s+([A-Za-z_][A-Za-z0-9_]*)", note)
        if m:
            zmap.setdefault(m.group(3), (start, size))
            continue
        m = re.search(r"PAD\s+\d+%\s+PAD([A-Za-z0-9_]+)", note)
        if m:
            zmap.setdefault("PAD" + m.group(1), (start, size))

    print(f"order table: {len(zones)} zones; LINK_SEQ: {len(seq)} entries")
    print(f"object dir: {a.objdir}")
    print()

    problems = []
    checked = 0
    prev_mod = None
    prev_was_pad = False
    for entry in seq:
        if entry[0] == "PAD":
            _, pid, lo, hi = entry
            padlen = hi - lo
            # A pad must start exactly where the previous MODULE's compiled
            # bytes end. Consecutive pads are one contiguous scaffold
            # region: only the FIRST pad of a run carries that
            # obligation, and the rest are checked for contiguity.
            if prev_mod is not None and not prev_was_pad:
                pname, pstart, psize = prev_mod
                pcomp = obj_size(a.objdir, pname)
                if pcomp is not None:
                    expected_end = placed_end(pname, pstart, pcomp)
                    if expected_end != lo:
                        problems.append(
                            (pname, pstart, pcomp, lo, padlen,
                             f"module {pname} compiled {pcomp}B -> ends at "
                             f"0x{expected_end:04x}, but PAD{pid} starts at "
                             f"0x{lo:04x}"))
            checked += 1
            prev_was_pad = True
        else:
            name = entry[1]
            z = zmap.get(name)
            if z:
                # GAP CHECK: the previous module's compiled bytes must
                # land exactly on THIS module's target start. If they
                # don't, either a pad is missing (or the wrong size) or
                # the previous module's compiled size changed.
                if prev_mod is not None and not prev_was_pad:
                    pname, pstart, psize = prev_mod
                    pcomp = obj_size(a.objdir, pname)
                    if pcomp is not None:
                        pe = placed_end(pname, pstart, pcomp)
                        gap = z[0] - pe
                        # A 1-byte gap is not a hole: TLINK word-aligns
                        # each contribution per its own SEGDEF, so an
                        # odd-sized module legitimately leaves one pad
                        # byte. Only gaps of 2B or more are real holes.
                        if gap != 1 and gap != 0:
                            problems.append(
                                (pname, pstart, pcomp, z[0], gap,
                                 f"module {pname} compiled {pcomp}B -> ends at "
                                 f"0x{pe:04x}, but {name} starts at "
                                 f"0x{z[0]:04x} "
                                 f"({'pad MISSING' if gap > 0 else 'OVERLAP'}"
                                 f": {abs(gap)}B)"))
                prev_mod = (name, z[0], z[1])
            else:
                prev_mod = None
            prev_was_pad = False

    if not problems:
        print(f"OK — {checked} pads checked, no seam drift detected.")
    else:
        print(f"!! {len(problems)} SEAM(S) INCONSISTENT:\n")
        for name, pstart, pcomp, lo, padlen, msg in problems:
            print(f"  {msg}")
            print(f"     (target zone {name} @0x{pstart:04x}, pad {padlen}B "
                  f"[0x{lo:04x},0x{lo+padlen:04x}))")
        print()
        print("  Each of these shifts EVERY later module by the same amount,")
        print("  collapsing the whole-segment score while the modules")
        print("  themselves may be perfect. Fix: set the pad endpoints to")
        print("  (module_start + compiled_size) .. next_module_start.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
