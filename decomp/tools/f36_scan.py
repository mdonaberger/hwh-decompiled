#!/usr/bin/env python3
"""f36_scan.py — corpus inventory of the lone `36` (SS-override) data sites
and the word-pair-marshal / Z-run signature tallies.

Companion to genhead_scan.py (reuses its head machinery). Two modes:

  default            scan the campaign's four NE images (iso_extract/) —
                     every SS-override instruction site with its owning
                     function's head class / -N form, addressing form,
                     66-presence and fixup-mask state; plus per-function
                     marshal tallies (66-forms, es:/word pushes, les, the
                     add/adc long-arithmetic word pairs).
  --omf PATH         scan a pre-link OMF .LIB/.OBJ (retail-tree libs, XX.OBJ)
                     — same site inventory per module (parse_lib images +
                     FIXUPP wild sets instead of NE masks).

A `36` site = an instruction whose encoded prefix stream contains 0x36
(SS segment override), decoded by capstone from each function-head sync
point (far 45 55 8b ec 1e 8e d8 / near 55 8b ec), so displacement and
immediate 0x36 bytes are never miscounted.

Usage:  f36_scan.py [--json OUT.json] [--sites] [--omf PATH]...
"""
import argparse
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from twin_map import ne_segments, mask_of  # noqa: E402
from genhead_scan import FARF, NEARF, head3, nform  # noqa: E402

import capstone

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
NE_DIR = os.path.join(ROOT, "iso_extract")
TARGETS = ["HH16.EXE", "UNLOCK.EXE", "MAIN16.DLL", "UNMAIN16.DLL"]

MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_16)
MD.detail = True

# long-arithmetic word-pair signatures (the Z-run add/adc class and the
# CTOR3 sub/sbb direct form) — byte-exact, searched per function span
SIG_ADD_ADC4 = re.compile(rb"\x83[\x06\x46\x86].\x04\x83[\x16\x56\x96].\x00", re.DOTALL)
SIG_ADD_ADC4D = re.compile(rb"\x83[\x0e\x4e\x8e]..\x04\x83[\x1e\x5e\x9e]..\x00", re.DOTALL)
SIG_SUB_SBB4 = re.compile(rb"\x83[\x2e\x6e\xae].\x04\x83[\x1e\x5e\x9e].\x00", re.DOTALL)
SIG_DIR_DEC1 = re.compile(rb"\x83\x2e..(\x01|\xff)\x83\x1e..\x00", re.DOTALL)
SIG_TALLY6636 = re.compile(rb"\x66\x36\x83\x2e\x10\x00\x04")
SIGS = [("add/adc+4", SIG_ADD_ADC4), ("add/adc+4 d16", SIG_ADD_ADC4D),
        ("sub/sbb-4", SIG_SUB_SBB4),
        ("direct dec1", SIG_DIR_DEC1), ("66 36 tally", SIG_TALLY6636)]

# campaign span table (MAIN16 seg 27; decomp/target/vm-windows-2026-10-20.md §2,
# appc-results-2026-10-20.md §1) — names the marshal/Z-run corpus rows
MAIN16_S27_SPANS = [
    (0x06d8, 0x075a, "ACTR10D0 ctor"),
    (0x075a, 0x07e5, "MNE075A"),
    (0x0c6a, 0x0cc2, "MTC0C6A"),
    (0x12da, 0x131f, "MID12DA (Z)"),
    (0x131f, 0x1594, "MEI1380 (Z-run)"),
    (0x1594, 0x160c, "PSC1594"),
    (0x18b2, 0x1968, "MA18B2"),
    (0x1968, 0x1a18, "MCD1968"),
    (0x1a18, 0x1a68, "MTL1A18"),
    (0x1a68, 0x1ae2, "MM1A68"),
    (0x1ae2, 0x1c36, "POP1AE2"),
    (0x1c36, 0x1c99, "MO1C36"),
    (0x1c99, 0x1ce0, "FS1C99"),
    (0x1ce0, 0x1d7b, "MF1CE0"),
    (0x1d7b, 0x1da8, "SC1D7B"),
]


def is_code(seg):
    """NE segment flags bit0: 1 = data, 0 = code."""
    return not (seg["flags"] & 0x0001)


def find_heads(data):
    """All far/near frame offsets (genhead_scan law)."""
    heads = []
    i = 0
    while True:
        j = data.find(FARF, i)
        if j < 0:
            break
        i = j + 1
        heads.append((j, "far"))
    i = 0
    while True:
        j = data.find(NEARF, i)
        if j < 0:
            break
        i = j + 1
        if j >= 1 and data[j - 1:j + 6] == FARF:
            continue
        heads.append((j, "near"))
    heads.sort()
    return heads


def span_form_class(insn):
    """Addressing-form class of an override site from its modrm."""
    if insn.modrm is None:
        return "nomodrm"
    mod, rm = insn.modrm >> 6, insn.modrm & 7
    if mod == 0 and rm == 6:
        return "direct16"
    if rm == 6:
        return "bp+disp"
    return "regidx"


def disasm_span(data, start, end, mask):
    """Linear decode [start,end); stops at the first undecodable byte.
    Returns (insns, cov_end)."""
    insns = []
    off = start
    while off < end:
        insn = next(MD.disasm(bytes(data[off:end]), off), None)
        if insn is None:
            break
        insns.append(insn)
        off += insn.size
    return insns, off


def has_prefix(insn, byte):
    return any(p == byte for p in insn.prefix)


def span_tallies(insns, data, start, end):
    """Marshal / Z-run signature tallies over one function span."""
    t = {"n_insns": len(insns), "n66": 0, "n36": 0, "n26": 0, "n_les": 0,
         "push_w": 0, "push_d": 0, "push_es_w": 0}
    for insn in insns:
        p66, p36, p26 = has_prefix(insn, 0x66), has_prefix(insn, 0x36), has_prefix(insn, 0x26)
        t["n66"] += p66
        t["n36"] += p36
        t["n26"] += p26
        if insn.mnemonic == "les":
            t["n_les"] += 1
        if insn.mnemonic == "push" and insn.modrm is not None:
            m = insn.modrm
            if (m >> 6) in (1, 2) and (m & 7) in (6, 7):
                if p66:
                    t["push_d"] += 1
                elif p26:
                    t["push_es_w"] += 1
                else:
                    t["push_w"] += 1
    blob = bytes(data[start:end])
    t["sigs"] = {name: [m.start() + start for m in rx.finditer(blob)]
                 for name, rx in SIGS if rx.search(blob)}
    return t


def scan_ne_site(insn, mask):
    """One `36`-prefix site record."""
    return {
        "off": insn.address, "len": insn.size, "bytes": insn.bytes.hex(),
        "text": f"{insn.mnemonic} {insn.op_str}",
        "form": span_form_class(insn),
        "has66": has_prefix(insn, 0x66),
        "masked": any(mask[insn.address:insn.address + insn.size]),
    }


def scan_segment(seg, sites_out, want_spans=None):
    """Full segment pass: heads, spans, 36-sites, per-span tallies."""
    data, mask = seg["data"], mask_of(seg)
    heads = find_heads(data)
    rows = []
    for idx, (hoff, kind) in enumerate(heads):
        end = heads[idx + 1][0] if idx + 1 < len(heads) else len(data)
        hcls = head3(data, hoff, mask)
        nf = nform(data, hoff, near=(kind == "near"))
        insns, _ = disasm_span(data, hoff, end, mask)
        tal = span_tallies(insns, data, hoff, end)
        name = None
        if want_spans:
            for lo, hi, nm in want_spans:
                if lo <= hoff < hi:
                    name = nm
                    break
        row = {"off": hoff, "kind": kind, "head": hcls, "nform": nf,
               "span_end": end, "name": name, "tally": tal, "sites": []}
        for insn in insns:
            if has_prefix(insn, 0x36):
                site = scan_ne_site(insn, mask)
                site["owner"] = {"kind": kind, "head": hcls, "nform": nf,
                                 "head_off": hoff, "name": name}
                sites_out.append({"binary_ord": seg["ord"], **site})
                row["sites"].append(site)
        rows.append(row)
    return rows, len(heads)


def scan_ne(quiet=False):
    all_sites = {}
    for name in TARGETS:
        hdr, segs = ne_segments(os.path.join(NE_DIR, name))
        sites = []
        seg_rows = {}
        total_heads = 0
        for seg in segs:
            if not is_code(seg):
                continue
            want = MAIN16_S27_SPANS if (name == "MAIN16.DLL" and seg["ord"] == 27) else None
            rows, nheads = scan_segment(seg, sites, want)
            total_heads += nheads
            if any(r["sites"] or (r["tally"]["sigs"]) for r in rows):
                seg_rows[seg["ord"]] = rows
        # far-head count for cross-check against gen-question §1.1
        far_heads = sum(1 for s in segs if is_code(s)
                        for o, k in find_heads(s["data"]) if k == "far")
        all_sites[name] = {"sites": sites, "segs": seg_rows,
                           "far_heads": far_heads}
        nsites = len(sites)
        print(f"\n== {name}: {total_heads} heads ({far_heads} far), "
              f"{nsites} SS-override sites in code segs")
        by_form = {}
        for s in sites:
            key = (s["form"], s["has66"], s["masked"])
            by_form[key] = by_form.get(key, 0) + 1
        for key, n in sorted(by_form.items()):
            print(f"   form={key[0]:<8} 66={int(key[1])} masked={int(key[2])}: {n}")
        for so, rows in sorted(seg_rows.items()):
            for r in rows:
                if not r["sites"]:
                    continue
                own = r["sites"][0]["owner"]
                print(f"   seg{so} @{r['off']:#06x} {own['kind']}/{own['head']}"
                      f"/{own['nform']} name={own['name']} sites={len(r['sites'])}")
        if not quiet:
            for s in sites:
                print(f"     S{all_sites[name]['sites'].index(s)} "
                      f"seg{s['binary_ord']} @{s['off']:#06x}: {s['bytes']} "
                      f"{s['text']} [66={int(s['has66'])} mask={int(s['masked'])}]")
    return all_sites


def scan_omf(path):
    """Pre-link mode: same inventory over parse_lib module images."""
    from omf_match import parse_lib
    modules, notes, _law, _stop, _n = parse_lib(path)
    out = []
    tot_sites = 0
    tot_far_ss = 0
    for mod in modules:
        msites = {}
        mfar = 0
        for segidx, img in mod["segs"].items():
            data = bytes(img)
            wild = mod["wild"].get(segidx, set())
            mask = bytearray(len(data))
            for w in wild:
                if 0 <= w < len(mask):
                    mask[w] = 1
            for hoff, kind in find_heads(data):
                hcls = head3(data, hoff, mask)
                if kind == "far" and hcls == "SS":
                    mfar += 1
                insns, _ = disasm_span(data, hoff, len(data), mask)
                for insn in insns:
                    if has_prefix(insn, 0x36) and insn.address not in msites:
                        msites[insn.address] = scan_ne_site(insn, mask)
        sites = [msites[k] for k in sorted(msites)]
        tot_sites += len(sites)
        tot_far_ss += mfar
        if sites:
            out.append({"module": mod["name"], "n": len(sites), "sites": sites})
    print(f"\n== {os.path.basename(path)}: {len(modules)} modules, "
          f"{tot_far_ss} far/SS heads, {tot_sites} SS-override sites")
    agg = {}
    for m in out:
        for s in m["sites"]:
            key = (s["form"], s["has66"])
            agg[key] = agg.get(key, 0) + 1
    for key, n in sorted(agg.items()):
        print(f"   form={key[0]:<8} 66={int(key[1])}: {n}")
    for m in out[:12]:
        ex = m["sites"][0]
        print(f"   {m['module']}: {m['n']} sites, e.g. @{ex['off']:#06x} "
              f"{ex['bytes']} {ex['text']}")
    return {"lib": os.path.basename(path), "modules_with_sites": out,
            "tot_sites": tot_sites, "tot_far_ss": tot_far_ss}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--json", default=None)
    ap.add_argument("--omf", action="append", default=[],
                    help="OMF .LIB/.OBJ to scan pre-link (repeatable)")
    ap.add_argument("--quiet", action="store_true")
    args = ap.parse_args()
    if args.omf:
        omf = [scan_omf(p) for p in args.omf]
        if args.json:
            with open(args.json, "w") as f:
                json.dump({"omf": omf}, f, indent=1)
            print(f"\njson -> {args.json}")
        return
    sites = scan_ne(quiet=args.quiet)
    if args.json:
        with open(args.json, "w") as f:
            json.dump(sites, f, indent=1)
        print(f"\njson -> {args.json}")


if __name__ == "__main__":
    main()
