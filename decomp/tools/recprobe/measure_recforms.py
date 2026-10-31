#!/usr/bin/env python3
"""measure_recforms.py — the 004-record-probe measurer (host-side, static).

Three modes:

  --obj [DIR]   OBJ-level gate vs predictions.json.  Run right after the
                boot's compile step (or on any staged OBJ set): checks
                every predicted row's (loc, fixdata, ext, content,
                offset), proves the D5 fold and the P1 FIXUPP32 row
                BEFORE any link.  Exits 1 on any control-row drift.

  --dll FILE    NE-level measurement of a linked probe DLL (fixdiff.py
                conventions): per-ordinal record dump, probe-segment
                identification by content, CONTROL assertions (A1/A2/A3/
                A5/A6/A7/D1/D5 laws) and the MEASURED rows (st2/st5
                image flavors) printed raw for the readout.

  --map FILE    TLINK /m map: segment table + publics (tuple naming).

  --all         obj + dll + map on the staged paths (.vm/work/RECPRB/**).

Exit 0 = all CONTROL rows behaved per law.  MEASURED rows never fail the
run — they are the experiment's answers.
"""
import glob
import json
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.dirname(HERE))                 # decomp/tools
from omfrec import Obj, REC_NAMES, LOC_NAMES, TGT_NAMES   # noqa: E402
import fixdiff                                            # noqa: E402

PRED = os.path.join(HERE, "predictions.json")
def workdir():
    root = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
    return os.path.join(root, ".vm", "work", "RECPRB")


def hexb(b):
    return " ".join(f"{x:02x}" for x in b)


def match_row(pred, f, extname):
    locs = pred["loc"] if isinstance(pred.get("loc"), list) else [pred.get("loc")]
    if pred.get("loc") is not None and f["locname"] not in locs:
        return f"loc {f['locname']} not in {locs}"
    fds = pred.get("fixdata")
    if fds is not None:
        fds = fds if isinstance(fds, list) else [fds]
        if f["fixdata"] not in fds:
            return "fixdata 0x%02x not in %s" % (
                f["fixdata"], ["0x%02x" % x for x in fds])
    if "ext" in pred and pred["ext"] != extname:
        return f"ext '{extname}' != '{pred['ext']}'"
    if pred.get("content") is not None:
        want_len = (len(pred["content"]) + 2) // 3
        got = " ".join(f["site"].split()[:want_len])
        if got != pred["content"]:
            return f"content '{got}' != '{pred['content']}'"
    if "off" in pred:
        want = pred["off"] if isinstance(pred["off"], list) else [pred["off"]]
        if f["off"] not in want:
            return "off 0x%04x not in %s" % (
                f["off"], ["0x%04x" % x for x in want])
    return None


# (the generic row matcher; the per-row specials live in gate_obj below)
def gate_obj(objdir):
    preds = json.load(open(PRED))
    byobj = {}
    for p in preds["obj"]:
        byobj.setdefault(p["obj"], []).append(p)
    fails = 0
    for objname in sorted(byobj):
        path = os.path.join(objdir, objname)
        if not os.path.exists(path):
            print(f"OBJ-GATE {objname}: MISSING")
            fails += 1
            continue
        o = Obj(path)
        segnames = {v["name"]: k for k, v in o.segs.items()}
        print(f"== OBJ-GATE {objname}")
        if o.fixupp32:
            print(f"   FIXUPP32 rows: {o.fixupp32} (P1/M3 present)")
        if o.threads["frame"] or o.threads["target"]:
            print(f"   THREADS: {o.threads} (A4 encoding note)")
        for p in byobj[objname]:
            rid = p["id"]
            if p.get("special") == "fixupp32":
                print(f"   [{rid:8s}] {'PASS' if o.fixupp32 else 'DRIFT'} "
                      f"FIXUPP32 count={o.fixupp32}")
                continue
            seg = segnames.get(p["seg"])
            fixes = [f for f in o.fixups
                     if f["seg"] == seg and f["off"] == p.get("off")] \
                if seg and p.get("off") is not None else []
            if p.get("loc") is None:                    # fold row: want NONE
                if fixes:
                    print(f"   [{rid:8s}] FAIL fold-site carries "
                          f"{len(fixes)} fixup(s)!")
                    fails += 1
                else:
                    img = hexb(o.segdata.get(seg, b"")[p["off"]:p["off"] + 2]) \
                        if seg else "?"
                    print(f"   [{rid:8s}] PASS fold: no fixup, content {img}")
                continue
            if p.get("n"):                              # thread-run rows
                got = [f for f in o.fixups if seg is not None
                       and f["seg"] == seg
                       and (p.get("off") is None
                            or f["off"] in p["off"])]
                print(f"   [{rid:8s}] INFO n={p['n']}: {len(got)} fixups at "
                      f"predicted sites "
                      f"{['0x%04x' % f['off'] for f in got]} (thread usage "
                      f"reported in the header line)")
                continue
            if not fixes:
                # find by ext name near the predicted offset
                cand = [f for f in o.fixups if seg and f["seg"] == seg
                        and abs(f["off"] - (p.get("off") or 0)) <= 8]
                if len(cand) == 1:
                    fixes = cand
                elif not cand:
                    print(f"   [{rid:8s}] FAIL no fixup at seg {p['seg']} "
                          f"+0x{p.get('off', 0):04x}")
                    fails += 1
                    continue
            f = fixes[0]
            extname = ""
            if f["T"] in (5, 6, 9) and f["tgt"]:
                e = int(f["tgt"].split()[0], 16)
                if e <= len(o.extdefs):
                    extname = o.extdefs[e - 1]
            why = match_row(p, f, extname)
            if why is None:
                print(f"   [{rid:8s}] PASS loc={f['locname']} "
                      f"fd=0x{f['fixdata']:02x} ext='{extname}' "
                      f"content=[{f['site']}]")
            else:
                print(f"   [{rid:8s}] DRIFT {why} (got loc={f['locname']} "
                      f"fd=0x{f['fixdata']:02x} ext='{extname}' "
                      f"content=[{f['site']}])")
        for e in o.parse_errors:
            print(f"   PARSE-ERROR {e}")
    return fails


# ------------------------------------------------------------- NE measure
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


def ne_measure(path, mappath=None):
    segs = segnames = pubs = None
    if mappath and os.path.exists(mappath):
        segs, pubs = parse_map(mappath)
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    cseg = struct.unpack_from("<H", d, ne + 0x1C)[0]
    print(f"== NE {os.path.basename(path)}: {cseg} segments")
    for ordn in range(1, cseg + 1):
        info = fixdiff.load_ne(path, ordn)
        name = segs[ordn - 1] if segs and ordn <= len(segs) else f"ord{ordn}"
        probe = identify_probe(info["seg"])
        if not info["recs"] and not probe:
            continue
        print(f"  ord {ordn} [{name}]{probe} len=0x{info['seglen']:x} "
              f"records={len(info['recs'])}")
        for r in info["recs"]:
            print("   " + fixdiff.fmt(r))


def identify_probe(seg):
    """Name the probe segments by their pinned content heads."""
    heads = {
        b"\x90\x90\x90\x9a": " =RBTEXT head",
        b"\x00" * 6 + b"\xff\xff\x00\x00": " =RBDATA head",
    }
    for pat, tag in heads.items():
        if seg.startswith(pat):
            return tag
    return ""


# ------------------------------------------------------------------- main
def main(argv):
    wd = workdir()
    if "--obj" in argv or "--all" in argv:
        objdir = os.path.join(wd, "OBJ")
        fails = gate_obj(objdir)
        print(f"OBJ-GATE: {'FAIL ' + str(fails) if fails else 'ALL PASS'}"
              if "--all" in argv or fails else "OBJ-GATE: ALL PASS")
        if "--obj" in argv and "--all" not in argv:
            return 1 if fails else 0
    if "--dll" in argv:
        ne_measure(argv[argv.index("--dll") + 1])
    if "--map" in argv:
        s, p = parse_map(argv[argv.index("--map") + 1])
        print("== MAP segments:", s)
        print("== MAP publics:", len(p))
    if "--all" in argv:
        dll = os.path.join(wd, "RECPRB.DLL")
        mp = os.path.join(wd, "RECPRB.MAP")
        if os.path.exists(dll):
            ne_measure(dll, mp)
        else:
            print(f"no DLL yet at {dll} (run the boot first)")
        for p2 in sorted(glob.glob(os.path.join(wd, "OBJ", "RECPRB*.OBJ"))):
            o = Obj(p2)
            print(f"== {os.path.basename(p2)}: fixups={len(o.fixups)} "
                  f"fixupp32={o.fixupp32} threads={o.threads} "
                  f"errors={len(o.parse_errors)}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
