#!/usr/bin/env python3
"""proven_forms.py — the session-26 method for the record-debt probe.

Walks EVERY cached kit OBJ (boot-proven TASM / BCC emissions) and
inventories each distinct OMF FIXUPP form as (loc, fixdata, F, T,
framedatum, ext-resolved-or-segidx), with counts + first example.
This is the evidence base for the probe prediction table: a probe cell
form that already appears here with a boot-green NE counterpart is
RANK-1 evidence; a form absent here is unproven and must ride the probe.

Usage:
  python3 decomp/tools/recprobe/proven_forms.py [--objs GLOB ...] [--md OUT]
Default OBJ set: .vm/work/SKEL27/OBJ/*.OBJ + .vm/work/SKEL43/OBJ/*.OBJ
"""
import glob
import os
import sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from omfrec import Obj, LOC_NAMES, TGT_NAMES


def default_objsets():
    root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(
        os.path.abspath(__file__)))))                 # repo root
    pats = [".vm/work/SKEL27/OBJ/*.OBJ", ".vm/work/SKEL43/OBJ/*.OBJ",
            ".vm/work/PROBE/*.OBJ", ".vm/work/PROBE/OBJ/*.OBJ"]
    out = []
    for p in pats:
        out += sorted(glob.glob(os.path.join(root, p)))
    return out


def main(argv):
    md = None
    if "--md" in argv:
        md = argv[argv.index("--md") + 1]
        argv = [a for a in argv if a != "--md" and a != md]
    paths = []
    for a in argv:
        if a.startswith("--"):
            continue
        paths += sorted(glob.glob(a)) if any(c in a for c in "*?") else [a]
    if not paths:
        paths = default_objsets()

    forms = Counter()
    example = {}
    per_file = {}
    errors = []
    f32files = []
    for p in paths:
        try:
            o = Obj(p)
        except Exception as e:                        # noqa: BLE001
            errors.append((p, f"open: {e}"))
            continue
        if o.fixupp32:
            f32files.append((p, o.fixupp32))
        if o.parse_errors:
            errors += [(p, e) for e in o.parse_errors]
        seen = set()
        for f in o.fixups:
            key = (f["locname"], f["fixdata"], f["F"], f["T"],
                   f["framedatum"] is not None)
            forms[key] += 1
            if key not in example:
                # resolve ext name for the example
                ename = ""
                if f["T"] in (5, 6, 9) and f["tgt"]:
                    e = int(f["tgt"].split()[0], 16)
                    if e <= len(o.extdefs):
                        ename = o.extdefs[e - 1]
                example[key] = (p, f, ename)
            if key not in seen:
                seen.add(key)
                per_file.setdefault(p, []).append(key)
    if md:
        out = open(md, "w")
    else:
        out = sys.stdout

    print(f"# Proven OMF emission forms — {len(paths)} kit OBJs walked",
          file=out)
    print(file=out)
    print("Derived from the boot-proven cached build objects "
          "(session-26 method: expectations come from proven member "
          "OBJs, not speculation). `n` = total rows across the kit.",
          file=out)
    print(file=out)
    print("| # | loc | fixdata | F | F' | P | T | frame datum | n | first seen | example |",
          file=out)
    print("|---|-----|---------|---|----|---|---|-------------|---|------------|---------|",
          file=out)
    for i, key in enumerate(sorted(forms, key=lambda k: -forms[k])):
        locname, fd, F, T, hasframe = key
        p, f, ename = example[key]
        fpr = f.get("F'", 0)
        nm = f" ext '{ename}'" if ename else \
            (f" segidx {f['tgt']}" if f["tgt"] else " (thread)")
        print(f"| {i+1} | {locname} | 0x{fd:02x} | {F} | {fpr} | "
              f"{f.get('P', 0)} | {TGT_NAMES.get(T, T)} | "
              f"{'yes' if hasframe else 'no'} | {forms[key]} | "
              f"{os.path.basename(p)} | `{f['tgt'] or '-'}{nm}` |",
              file=out)
    if f32files:
        print(file=out)
        print("## FIXUPP32 (0x9D) rows (M3: TLINK /Twd fatals on these)",
              file=out)
        for p, n in f32files:
            print(f"- {os.path.basename(p)}: {n}", file=out)
    if errors:
        print(file=out)
        print(f"## Parse errors ({len(errors)}) — walker-dialect gaps to fix",
              file=out)
        for p, e in errors[:40]:
            print(f"- {os.path.basename(p)}: {e}", file=out)
    else:
        print(file=out)
        print(f"Walker self-check: zero parse errors across {len(paths)} "
              "modules — the Borland dialect decode is complete for the "
              "kit.", file=out)
    if md is not None:
        out.close()
        print(f"wrote {md}")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
