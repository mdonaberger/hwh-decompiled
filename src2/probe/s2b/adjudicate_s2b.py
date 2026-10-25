#!/usr/bin/env python3
"""adjudicate_s2b.py - the 004-s2bprobe adjudicator (host-side, static).

Reads the booted probe DLL's NE fixup records at the probe sites and
rules the 37 iso `DW SEG p` rows (st2 add=1 img `00 00`, t2 != 0; 24 in
ord 21 + 13 in ord 33; 30 self-ord + 4 -> ord8 + 3 -> ord32) EMITTABLE
or TU-ONLY.  Decision rule (form2b section 5 + round-2 boot), side by
side:

    iso S2B row          02 04 <soff> <t1> <t2 != 0>   img 00 00  KEPT
    probe EMITTABLE row  02 04 <site> <RB2TP> 0002     img 00 00  KEPT
                         (st=OFFSET alg=0 add=1; the construct-#15
                         render with the provider public PUB2F@RB2TP+2)

    EMITTABLE: the GATE rows E2/E3/E4 (the iso store/push/mov-imm
    spellings, code position) all render exactly that tuple; E5 is the
    run-validity CONTROL in the in-tree anchor form (`mov ax, DGROUP`,
    code position - the C0DG/CASTTU landing law): it must render
    (02 04) alg0 add=1 t2=0000 img 00 00.  A failed control or a
    MISSING gate row = INVALID, no ruling.
    TU-ONLY: any gate row FAILs (drop / PTR32 `05 05` / add=0 /
    rewritten image / target drift) in the code-position spellings.
    E1 (bare `DW SEG p`, DATA position) is MEASURED, never gating:
    data-position base16 DROPS (drop law, double-proven - RECPRBD.OBJ
    D9 soff 0x18 has no record in RECPRB.DLL; S2BD.E1 likewise in
    boot 1), and the iso census has zero bare-DW sites among the 37
    (33 `26 c7 47` stores + 4 `68` pushes), so its outcome is
    class-external evidence either way.

Modes:
  --all          iso cross-check + OBJ gate + NE adjudication
  --ne [FILE]    NE adjudication only (default .vm/work/S2BPROBE/S2B.DLL)
  --obj [DIR]    OBJ-side gate vs the predicted OMF forms (needs
                 src2/tools/recprobe/omfrec.py; SKIPPED if torn down)
  --iso [FILE]   iso cross-check only (default iso_rows.json)
  --recs [FILE]  raw dump of every NE record (diagnostic)

Exit: 0 = EMITTABLE (37 rows convertible, +37 additive census due)
      1 = TU-ONLY (S2B closes permanently; this boot is the evidence)
      2 = INVALID run (missing artifacts, E5 control drift, provider
          segment not found, or a construct cell never reached the
          artifact) - no ruling either way.
"""
import glob
import json
import os
import re
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
sys.path.insert(0, os.path.join(ROOT, "src2", "tools"))
import fixdiff  # noqa: E402

WORK = os.path.join(ROOT, ".vm", "work", "S2BPROBE")
DLL = os.path.join(WORK, "S2B.DLL")
MAP = os.path.join(WORK, "S2B.MAP")
OBJDIR = os.path.join(WORK, "OBJ")
ISO = os.path.join(ROOT, ".omc", "org", "20261024-0800", "scratch",
                   "iso_rows.json")

PUB = "PUB2F"
PROV_SEG = "RB2TP"
PROV_HEAD = b"\x90\x90\x90\x90"
PROV_OFF = 0x0002

# (id, cell, segment, site, head bytes at 0, expected t2)
CONSTRUCTS = [
    ("E1", "S2BD", "RB2DATA", 0x0000, b"\x00\x00\x00\x00", PROV_OFF),
    ("E2", "S2BM", "RB2TM",   0x0001, b"\xb8\x00\x00",     PROV_OFF),
    ("E3", "S2BS", "RB2TS",   0x0004, b"\x26\xc7\x47\x02", PROV_OFF),
    ("E4", "S2BH", "RB2TH",   0x0001, b"\x68\x00\x00",     PROV_OFF),
]
CONTROL = ("E5", "S2BG", "RB2TG", 0x0002, b"\x90\xb8\x00\x00", 0x0000)
# rows whose PASS is REQUIRED for EMITTABLE (the iso shapes + family:
# 33 store + 4 push sites; E2 is the idiom-family mov-imm control-pass)
GATE = ("E2", "E3", "E4")
# E1 is MEASURED, never gating: bare `DW SEG p` in a DATA position is
# the drop law (double-proven: RECPRBD.OBJ D9 soff 0x18 has no record
# in RECPRB.DLL; S2BD.E1 likewise in boot 1), and the iso census has
# ZERO bare-DW sites among the 37 (33 `26 c7 47` stores + 4 `68` pushes)
MEASURED = ("E1",)


def argval(argv, flag, default):
    return argv[argv.index(flag) + 1] if flag in argv[1:] else default


# ------------------------------------------------------------- iso side
def iso_check(path):
    rows = json.load(open(path))
    for r in rows:                                   # tgt "21:077c" form
        t1, _, t2 = r["tgt"].partition(":")
        r["t1"], r["t2"] = int(t1), int(t2 or "0", 16)
    s2b = [r for r in rows if r["f1"] == 2 and r["add"]]
    bad = [r for r in s2b if not (r["st"] == "OFFSET" and r["f2"] == 4
                                  and r["img"] == "00 00" and r["t2"] != 0)]
    self_n = sum(1 for r in s2b if r["t1"] == r["ord"])
    print(f"== ISO cross-check {os.path.basename(path)}")
    print(f"   S2B rows: {len(s2b)} (expect 37)  anomalous: {len(bad)}"
          f"  per-ord {dict(Counter(r['ord'] for r in s2b))}"
          f"  (expect 21:24, 33:13)")
    print(f"   targets  {dict(Counter(r['t1'] for r in s2b))}"
          f"  (expect 21:20, 33:10, 8:4, 32:3)  self-ord {self_n}"
          f"  (expect 30)")
    for r in s2b[:2] + s2b[-1:]:
        print("     iso " + fixdiff.fmt(r))
    ok = len(s2b) == 37 and not bad
    print(f"   ISO-GATE: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


# ------------------------------------------------------------- OBJ gate
def gate_obj(objdir):
    try:
        sys.path.insert(0, os.path.join(ROOT, "src2", "tools", "recprobe"))
        import omfrec  # noqa: F401
    except Exception as e:                                   # torn down
        print(f"OBJ-GATE SKIPPED (omfrec unavailable: {e}); "
              f"the NE adjudication is the binding verdict")
        return 0
    cells = {"S2BD": CONSTRUCTS[:1], "S2BG": [CONTROL],
             "S2BM": [CONSTRUCTS[1]], "S2BS": [CONSTRUCTS[2]],
             "S2BH": [CONSTRUCTS[3]]}
    fails = 0
    for name in sorted(cells):
        path = os.path.join(objdir, name + ".OBJ")
        if not os.path.exists(path):
            print(f"OBJ-GATE {name}: MISSING")
            fails += 1
            continue
        o = omfrec.Obj(path)
        byseg = {v["name"]: k for k, v in o.segs.items()}
        print(f"== OBJ-GATE {name}")
        for rid, _, segname, site, _, _ in cells[name]:
            seg = byseg.get(segname)
            fixes = [f for f in o.fixups
                     if seg is not None and f["seg"] == seg
                     and f["off"] == site]
            if not fixes:
                print(f"   [{rid:2s}] FAIL no fixup at {segname}+0x{site:04x}")
                fails += 1
                continue
            f = fixes[0]
            ext = ""
            if f["T"] in (5, 6) and f["tgt"]:
                e = int(f["tgt"].split()[0], 16)
                ext = o.extdefs[e - 1] if e <= len(o.extdefs) else ""
            want = (("base16", 0x56, PUB) if rid != "E5"
                    else ("base16", 0x55, "DGROUP(grpidx)"))
            content = f["site"].split()[:2] == ["00", "00"]
            good = (f["locname"] == want[0] and f["fixdata"] == want[1]
                    and content and (rid == "E5" or ext == want[2]))
            got = (f"loc={f['locname']} fd=0x{f['fixdata']:02x} "
                   f"T={f['T']}({f['Tname']}) ext='{ext}' "
                   f"content=[{' '.join(f['site'].split()[:2])}]")
            print(f"   [{rid:2s}] {'PASS' if good else 'DRIFT'} "
                  f"(want {want[0]} fd=0x{want[1]:02x} "
                  f"{'ext=' + PUB if rid != 'E5' else 'grpidx'} "
                  f"content 00 00) got {got}")
    return fails


# -------------------------------------------------------------- NE side
def parse_map(path):
    segs, pubs = [], {}
    in_pub = False
    for ln in open(path, errors="latin1"):
        m = re.match(r"^([0-9A-Fa-f]{4})H\s+([0-9A-Fa-f]{4})H\s+"
                     r"([0-9A-Fa-f]{4})H\s+(\S+)\s+(\S+)\s*$", ln)
        if m:
            segs.append(m.group(4))
            continue
        if "Publics by Value" in ln:
            in_pub = True
            continue
        if in_pub:
            m = re.match(r"^\s*([0-9A-Fa-f]{4}):([0-9A-Fa-f]{4})\s+(\S+)", ln)
            if m:
                pubs[m.group(3)] = (int(m.group(1), 16), int(m.group(2), 16))
            elif ln.strip() and "Publics by Name" in ln:
                in_pub = False
    return segs, pubs


def ord_of(segnames, d, segname, head):
    if segnames and segname in segnames:
        return segnames.index(segname) + 1
    for o in range(1, d["cseg"] + 1):                    # content fallback
        if fixdiff.load_ne(d["path"], o)["seg"].startswith(head):
            return o
    return None


def judge(rec, want_t1, want_t2):
    # want_t1 None = informational (E5 when the map cannot name DGROUP:
    # the D9 LAW is the tuple shape; the ordinal is reported, not gated)
    if rec is None:
        return False, "DROPPED (no record at site)"
    why = []
    if (rec["f1"], rec["f2"]) != (2, 4):
        why.append(f"class {rec['f1']:02x} {rec['f2']:02x} "
                   f"st={rec['st']} alg={rec['alg']} != 02 04 alg0")
    elif not rec["add"]:
        why.append("add=0 (placeholder flavor)")
    if rec["img"] != "00 00":
        why.append(f"img {rec['img']} != 00 00")
    if want_t1 is not None and rec["t1"] != want_t1:
        why.append(f"t1 {rec['t1']} != {want_t1}")
    if rec["t2"] != want_t2:
        why.append(f"t2 0x{rec['t2']:04x} != 0x{want_t2:04x}")
    return not why, ("PASS" if not why else "FAIL: " + "; ".join(why))


def adjudicate(dll, mappath):
    if not os.path.exists(dll):
        print(f"INVALID RUN: no DLL at {dll} (boot first: "
              f"sh src2/probe/s2b/RUN2B.SH)")
        return 2
    segnames = pubs = None
    if mappath and os.path.exists(mappath):
        segnames, pubs = parse_map(mappath)
        print(f"== MAP segments: {segnames}")
        if PUB in pubs:
            print(f"   MAP {PUB}: {pubs[PUB][0]:04x}:{pubs[PUB][1]:04x}")
    d = {"path": dll, "cseg": fixdiff.load_ne(dll, 1)["cseg"]}
    prov = ord_of(segnames, d, PROV_SEG, PROV_HEAD)
    if prov is None:
        print("INVALID RUN: provider segment RB2TP not found")
        return 2
    dprov = fixdiff.load_ne(dll, prov)
    if not dprov["seg"].startswith(PROV_HEAD):
        print(f"INVALID RUN: ord {prov} lacks the RB2TP pinned head")
        return 2
    print(f"== NE {os.path.basename(dll)}: provider {PROV_SEG} = "
          f"ord {prov} (PUB2F @ 0x{PROV_OFF:04x}, head "
          f"{dprov['seg'][:4].hex(' ')})")
    dgroup = None
    if segnames and "_DATA" in segnames:
        dgroup = segnames.index("_DATA") + 1
    results, infos, segords = [], {}, {}
    for rid, cell, segname, site, head, want_t2 in CONSTRUCTS + [CONTROL]:
        if segname not in segords:                    # resolve once/segment
            segords[segname] = ord_of(segnames, d, segname,
                                      head or b"\x00\x00\x00\x00")
        ordn = segords[segname]
        if ordn is None:
            print(f"   [{rid:2s}] MISSING: segment {segname} absent "
                  f"(cell {cell} never assembled or was dropped)")
            results.append((rid, cell, "MISSING",
                            "segment absent (cell never assembled)"))
            continue
        info = infos.setdefault(ordn, fixdiff.load_ne(dll, ordn))
        rec = next((r for r in info["recs"] if r["soff"] == site), None)
        want_t1 = prov if rid != "E5" else dgroup
        ok, why = judge(rec, want_t1, want_t2)
        print(f"   [{rid:2s}] {'PASS' if ok else why}")
        if rec is not None:
            print("        " + fixdiff.fmt(rec) + f"   [{cell}]")
        if rid == "E5" and dgroup is None and ok:
            print(f"        (INFO: E5 t1={rec['t1']} unnamed - "
                  f"no _DATA in map; DGROUP base ordinal)")
        results.append((rid, cell, "PASS" if ok else "FAIL", why))
    st = dict((rid, s) for rid, _, s, _w in results)
    why1 = dict((rid, w) for rid, _, _s, w in results).get("E1")
    if st.get("E1") == "PASS":
        print("        (MEASURED E1: rendered ADDITIVE in a DATA "
              "position - contradicts the drop law; report upstream)")
    elif st.get("E1") is not None:
        print(f"        (MEASURED E1: {why1} - the expected "
              f"data-position drop; the 37 iso rows contain zero "
              f"bare-DW sites, so this does not vote)")
    if st.get("E5") != "PASS":
        print("\nVERDICT: INVALID RUN - the E5 D9 control did not PASS "
              f"({st.get('E5')}); no ruling (check the TASM/TLINK log)")
        return 2
    if any(st.get(r) == "MISSING" for r in GATE):
        print("\nVERDICT: INVALID RUN - a gate row never reached the "
              "artifact (MISSING above; the boot log's FAIL ASM-* row "
              "names the rejected spelling); no ruling")
        return 2
    if all(st.get(r) == "PASS" for r in GATE):
        print("\nVERDICT: EMITTABLE - the code-position `SEG p` "
              "spellings (store/push/mov-imm; E2-E4) render the exact "
              "iso S2B form from TASM cells and the DGROUP control "
              "holds; the 37 rows are convertible (form2b section 5 "
              "recipe; composer gates must expect +37 additive census)")
        return 0
    print("\nVERDICT: TU-ONLY - S2B closes permanently; this boot is "
          "the evidence (a GATE row E2/E3/E4 FAILed: any drop/PTR32/"
          "add=0/image drift in the code-position spellings closes the "
          "class; E1's data-position drop does not vote)")
    return 1


def main(argv):
    flags = [a for a in argv if a.startswith("--")]
    if not flags:
        print(__doc__)
        return 2
    rc = 0
    if "--iso" in argv or "--all" in argv:
        rc = iso_check(argval(argv, "--iso", ISO))
    if "--obj" in argv or "--all" in argv:
        rc = max(rc, gate_obj(argval(argv, "--obj", OBJDIR)))
    if "--recs" in argv:
        p = argval(argv, "--recs", DLL)
        for o in range(1, fixdiff.load_ne(p, 1)["cseg"] + 1):
            info = fixdiff.load_ne(p, o)
            if info["recs"]:
                print(f"  ord {o} len=0x{info['seglen']:x} "
                      f"records={len(info['recs'])}")
                for r in info["recs"]:
                    print("   " + fixdiff.fmt(r))
        return rc
    if "--ne" in argv or "--all" in argv:
        rc = adjudicate(argval(argv, "--ne", DLL), argval(argv, "--map", MAP))
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
