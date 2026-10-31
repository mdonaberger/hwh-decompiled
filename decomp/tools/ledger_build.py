#!/usr/bin/env python3
"""ledger_build.py — generate the per-segment work ledger for all 143
target segments (HH16 43 + MAIN16 57 + UNLOCK 43).

The campaign's phase-3 work order needs, per segment: the NE facts (size,
attributes), the atlas coverage (how many named functions src/ carries for
that gid), the twin relationship (is this segment shared with the other
target?), and the atlas's own quality signal (real C++ body vs prose).

This tool derives all of that mechanically so the ledger cannot drift from
the binaries:

  - NE facts         : parsed from the target file
  - atlas coverage   : "@ gid:off (FUN_...)" cites in src/*.cpp, plus the
                       "Covers segment(s): ..." headers
  - atlas quality    : per-file code-vs-comment line counts (a prose file
                       contributes naming but no compilable source)
  - twin status      : from twin_map.py's measurement

Usage: ledger_build.py [--md OUT.md] [--json OUT.json]
"""
import argparse
import json
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def ne_segments(path):
    d = open(path, "rb").read()
    e = struct.unpack_from("<I", d, 0x3C)[0]
    if d[e:e + 2] != b"NE":
        raise SystemExit(f"{path}: not NE")
    w = lambda o: struct.unpack_from("<H", d, e + o)[0]
    nseg = w(0x1C)
    segtab = e + w(0x22)
    align = d[e + 0x32] or 9
    shift = 1 << align
    segs = []
    for i in range(nseg):
        so, ln, fl, mn = struct.unpack_from("<HHHH", d, segtab + i * 8)
        segs.append({"ord": i + 1, "gid": 0x1000 + 8 * i, "off": so * shift,
                     "len": ln, "flags": fl, "minalloc": mn})
    return {"file": os.path.basename(path), "nseg": nseg,
            "linker": f"{d[e+2]}.{d[e+3]}", "segs": segs}


# --- atlas -----------------------------------------------------------------
FUNC_RE = re.compile(r"\bFUN_([0-9a-f]{4})_([0-9a-f]{4})\b")
GID_RE = re.compile(r"@?\s*(?:gid\s*)?(1[0-9a-f]{3})\s*:\s*([0-9a-f]{4})")
CITE_RE = re.compile(r"FUN_([0-9a-f]{4})_([0-9a-f]{4})")


def atlas_index(src_dir):
    """(binary, gid) -> {func_ids:set, files:set, cites:int} plus per-file
    quality.

    The gid namespace COLLIDES across binaries: HH16 and MAIN16 both have
    a 0x1028 segment, and both have 0x1098, 0x10d0, ... So a bare gid
    key would attribute MAIN16's functions to HH16 and vice versa.

    The atlas cites bare FUN_ ids (FUN_1028_006d), which are ambiguous
    across binaries. The decomp exports disambiguate: each FUN_ id is
    DEFINED in exactly one binary's Ghidra export, so the defmap resolves
    the owner. Ids defined in more than one binary (the HH16/UNLOCK
    twins) are attributed to both.
    """
    per_gid = {}
    quality = {}
    for dp, _, fns in os.walk(src_dir):
        for fn in sorted(fns):
            if not fn.endswith(".cpp"):
                continue
            p = os.path.join(dp, fn)
            rel = os.path.relpath(p, src_dir)
            txt = open(p, errors="replace").read()
            lines = txt.split("\n")
            code = comment = 0
            inblk = False
            for L in lines:
                s = L.strip()
                if not s:
                    continue
                if inblk:
                    comment += 1
                    if "*/" in s:
                        inblk = False
                    continue
                if s.startswith("/*"):
                    comment += 1
                    if "*/" not in s:
                        inblk = True
                    continue
                if s.startswith("//"):
                    comment += 1
                    continue
                code += 1
            quality[rel] = {"lines": len(lines), "code": code,
                            "comment": comment, "prose_only": code <= 20}
            for m in CITE_RE.finditer(txt):
                fid = m.group(0)
                gid = int(m.group(1), 16)
                rec = per_gid.setdefault(gid, {"ids": set(), "files": set(),
                                               "cites": 0, "by_bin": {}})
                rec["ids"].add(fid)
                rec["files"].add(rel)
                rec["cites"] += 1
                for b in (DEFMAP.get(fid) or {"HH16", "MAIN16", "UNLOCK"}):
                    rec["by_bin"].setdefault(b, set()).add(fid)
    return per_gid, quality


DEFMAP = {}


def build_defmap(decomp_dir):
    """FUN_ id -> set of owning binaries, from the Ghidra exports' function
    DEFINITIONS (a definition line starts a function; mere calls don't).
    """
    out = {}
    if not os.path.isdir(decomp_dir):
        return out
    for fn in sorted(os.listdir(decomp_dir)):
        if not fn.endswith("_raw.c"):
            continue
        binary = fn[:-len("_raw.c")].upper()
        path = os.path.join(decomp_dir, fn)
        for line in open(path, errors="replace"):
            # a DEFINITION: the FUN_ id is followed by '(' and the line
            # ends with '{' or ')' and is not a statement continuation
            m = re.match(r"^[A-Za-z_][\w \*]*?\b(FUN_[0-9a-f]{4}_[0-9a-f]{4})\s*\(",
                         line)
            if not m:
                continue
            fid = m.group(1)
            if line.rstrip().endswith(";"):
                continue
            out.setdefault(fid, set()).add(binary)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--hh16", default=os.path.join(ROOT, "iso_extract/HH16.EXE"))
    ap.add_argument("--main16", default=os.path.join(ROOT, "iso_extract/MAIN16.DLL"))
    ap.add_argument("--unlock", default=os.path.join(ROOT, "unlock.exe"))
    ap.add_argument("--src", default=os.path.join(ROOT, "src"))
    ap.add_argument("--decomp", default=os.path.join(ROOT, "decomp"))
    ap.add_argument("--twin", default=os.path.join(ROOT, "decomp/target/twin-map.json"))
    ap.add_argument("--md", default=None)
    ap.add_argument("--json", default=None)
    a = ap.parse_args()

    targets = [("HH16.EXE", ne_segments(a.hh16)),
               ("MAIN16.DLL", ne_segments(a.main16)),
               ("UNLOCK.EXE", ne_segments(a.unlock))]
    global DEFMAP
    DEFMAP = build_defmap(a.decomp)
    per_gid, quality = atlas_index(a.src)
    defmap = DEFMAP
    print(f"\ndecomp function definitions attributed: {len(defmap)} ids")

    twin = {}
    if os.path.exists(a.twin):
        tj = json.load(open(a.twin))
        for r in tj["rows"]:
            twin[r["ord"]] = r

    print("atlas per-file quality (code vs comment lines):")
    for fn, q in sorted(quality.items()):
        kind = "PROSE" if q["prose_only"] else "CODE"
        print(f"  {fn:28s} {q['lines']:5d} lines  code {q['code']:5d}  "
              f"comment {q['comment']:5d}  [{kind}]")

    out = {}
    for tname, t in targets:
        rows = []
        for s in t["segs"]:
            gid = s["gid"]
            cov = per_gid.get(gid, {"ids": set(), "files": set(), "cites": 0,
                                    "by_bin": {}})
            tw = twin.get(s["ord"]) if tname == "HH16.EXE" else None
            # The gid namespace collides across binaries, so count only the
            # atlas ids that actually belong to THIS binary.
            me = tname.replace(".EXE", "").replace(".DLL", "")
            mine = cov.get("by_bin", {}).get(me, set())
            owners = set()
            for fid in mine:
                owners |= defmap.get(fid, set())
            rows.append({
                "ord": s["ord"], "gid": gid, "len": s["len"],
                "flags": s["flags"], "minalloc": s["minalloc"],
                "atlas_ids": len(cov["ids"]),
                "atlas_ids_mine": len(mine),
                "atlas_files": sorted(cov["files"]),
                "atlas_cites": cov["cites"],
                "owners": sorted(owners),
                "twin_pct": round(tw["pct"], 2) if tw else None,
                "twin_identical": tw["identical"] if tw else None,
            })
        out[tname] = {"file": t["file"], "nseg": t["nseg"],
                      "linker": t["linker"], "rows": rows}
        named = sum(1 for r in rows if r["atlas_ids_mine"] > 0)
        print(f"\n{tname}: {t['nseg']} segs, {sum(r['len'] for r in rows)} B; "
              f"segments with atlas names OWNED BY THIS BINARY: "
              f"{named}/{len(rows)}; zero-coverage: {len(rows)-named}")

    if a.json:
        with open(a.json, "w") as f:
            json.dump({"targets": out, "atlas_quality": quality}, f, indent=2)
        print(f"\njson -> {a.json}")

    if a.md:
        with open(a.md, "w") as f:
            f.write("# ledger — all 143 target segments (generated by "
                    "decomp/tools/ledger_build.py)\n\n")
            f.write("Machine-derived from the NE tables + the `src/` atlas. "
                    "`atlas ids` = distinct FUN_ ids cited for that gid. "
                    "`twin%` = byte-equality with the HH16/UNLOCK twin "
                    "(fixup-masked) — only defined for HH16 ordinals.\n\n")
            for tname, t in out.items():
                f.write(f"## {tname} — {t['nseg']} segments, "
                        f"{sum(r['len'] for r in t['rows'])} B code, "
                        f"linker {t['linker']}\n\n")
                f.write("| ord | gid | bytes | flags | atlas ids (mine) | owners | twin% | notes |\n")
                f.write("|---|---|---|---|---|---|---|---|\n")
                for r in t["rows"]:
                    tp = f"{r['twin_pct']:.2f}" if r["twin_pct"] is not None else "-"
                    ow = ",".join(r["owners"]) or "-"
                    note = ""
                    if r["atlas_ids_mine"] == 0:
                        note = "NO ATLAS (this binary)"
                    elif r["twin_identical"]:
                        note = "twin-identical"
                    f.write(f"| {r['ord']} | 0x{r['gid']:04x} | {r['len']} | "
                            f"0x{r['flags']:04x} | {r['atlas_ids_mine']}"
                            f" ({r['atlas_ids']}) | {ow} | {tp} | "
                            f"{note} |\n")
                f.write("\n")
        print(f"md -> {a.md}")


if __name__ == "__main__":
    main()
