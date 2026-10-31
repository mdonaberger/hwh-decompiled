#!/usr/bin/env python3
"""work_queue.py — the phase-3 work order for all 143 target segments.

The campaign's phase 3 is "segment-by-segment authoring", but nothing in
the repo states WHICH segment to do next and why. This tool derives an
ordered queue from the facts that actually determine the cost of a
segment:

  1. BYTES — a segment's cost is roughly proportional to its size.
  2. ATLAS READINESS — how many functions src/ names for that gid, and
     whether those names resolve to a real decomp body (a name with no
     body is a name, not a source).
  3. SOURCE READINESS — whether the atlas file covering it is CODE or
     PROSE (src/sprite/actor_manager.cpp is the only real C++ so far).
  4. TWIN REUSE — a segment byte-identical to the other target's twin is
     authored ONCE and reused; a "variant zone" needs two sources.
  5. LINK DEPENDENCY — HH16 seg-1 (the CRT band) must exist before
     anything else can link.

It emits the queue as markdown (for REBUILD.md) and JSON.

Usage: work_queue.py [--md OUT.md] [--json OUT.json]
"""
import argparse
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def decomp_defs(decomp_dir):
    """FUN_ id -> set of owning binaries, from decomp DEFINITIONS."""
    out = {}
    if not os.path.isdir(decomp_dir):
        return out
    for fn in sorted(os.listdir(decomp_dir)):
        if not fn.endswith("_raw.c"):
            continue
        binary = fn[:-len("_raw.c")].upper()
        for line in open(os.path.join(decomp_dir, fn), errors="replace"):
            m = re.match(r"^[A-Za-z_][\w \*]*?\b(FUN_[0-9a-f]{4}_[0-9a-f]{4})\s*\(",
                         line)
            if not m or line.rstrip().endswith(";"):
                continue
            out.setdefault(m.group(1), set()).add(binary)
    return out


def authored_defs_by_gid(src_dir, defmap):
    """(binary, gid) -> count of REAL C++ function definitions authored.

    "Real" = a definition line (name + '(' + '{') that is NOT inside a
    comment block. The atlas's prose files cite a gid without providing
    compilable source, so citing a gid is NOT readiness.

    The gid namespace collides across binaries, so each definition is
    attributed to the binary that DEFINES its FUN_ id (the decomp
    defmap). A definition whose id is undefined in every export is
    attributed to all three.
    """
    out = {}
    if not os.path.isdir(src_dir):
        return out
    for dp, _, fns in os.walk(src_dir):
        for fn in sorted(fns):
            if not fn.endswith(".cpp"):
                continue
            path = os.path.join(dp, fn)
            gid = None
            fid = None
            inblk = False
            pending_def = False
            for line in open(path, errors="replace"):
                s = line.strip()
                if inblk:
                    # a block comment's FIRST line often carries the cite
                    # for the block that FOLLOWS it
                    m = re.search(r"@?\s*(1[0-9a-f]{3})\s*:\s*([0-9a-f]{4})\s*"
                                  r"\(FUN_([0-9a-f]{4}_[0-9a-f]{4})\)", s)
                    if m:
                        gid = int(m.group(1), 16)
                        fid = m.group(3)
                    if "*/" in s:
                        inblk = False
                    continue
                if s.startswith("/*"):
                    if "*/" not in s:
                        inblk = True
                        m = re.search(
                            r"@?\s*(1[0-9a-f]{3})\s*:\s*([0-9a-f]{4})\s*"
                            r"\(FUN_([0-9a-f]{4}_[0-9a-f]{4})\)", s)
                        if m:
                            gid = int(m.group(1), 16)
                            fid = m.group(3)
                    continue
                # a line comment likewise
                m = re.search(r"@?\s*(1[0-9a-f]{3})\s*:\s*([0-9a-f]{4})\s*"
                              r"\(FUN_([0-9a-f]{4}_[0-9a-f]{4})\)", s)
                if m:
                    gid = int(m.group(1), 16)
                    fid = m.group(3)
                if s.startswith("//"):
                    continue
                # A DEFINITION is a function header. Two shapes occur in
                # the atlas: the '{' on the signature line, and the '{' on
                # the FOLLOWING line (the pilot's style). A definition
                # must NOT be a control-flow statement.
                is_def = False
                if gid is not None and re.match(
                        r"^(?!(if|for|while|switch|do|else|return)\b)"
                        r"[A-Za-z_][\w \*]*\w\s*\([^;{]*\)\s*\{", s):
                    is_def = True
                elif gid is not None and pending_def and s == "{":
                    is_def = True
                pending_def = False
                if gid is not None and re.match(
                        r"^(?!(if|for|while|switch|do|else|return)\b)"
                        r"[A-Za-z_][\w \*]*\w\s*\([^;{]*\)\s*$", s):
                    pending_def = True
                if is_def:
                    owners = defmap.get(fid) or {"HH16", "MAIN16", "UNLOCK"}
                    for b in owners:
                        out.setdefault((b, gid), 0)
                        out[(b, gid)] += 1
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ledger", default=os.path.join(
        ROOT, "decomp/target/ledger-143.json"))
    ap.add_argument("--decomp", default=os.path.join(ROOT, "decomp"))
    ap.add_argument("--src", default=os.path.join(ROOT, "src"))
    ap.add_argument("--md", default=None)
    ap.add_argument("--json", default=None)
    a = ap.parse_args()

    L = json.load(open(a.ledger))
    defs = decomp_defs(a.decomp)
    quality = L["atlas_quality"]
    authored = authored_defs_by_gid(a.src, defs)
    print(f"authored C++ definitions: {len(authored)} (binary,gid) pairs, "
          f"{sum(authored.values())} definitions")

    # per-target alias used to match decomp binary names
    alias = {"HH16.EXE": "HH16", "MAIN16.DLL": "MAIN16", "UNLOCK.EXE": "UNLOCK"}

    q = []
    for tname, t in L["targets"].items():
        me = alias[tname]
        for r in t["rows"]:
            # how many of this segment's atlas-named functions have a
            # real decomp body in THIS binary?
            ids = r.get("atlas_ids", 0)
            # recover the id list from the ledger's per-gid data
            rec = {
                "target": tname, "ord": r["ord"], "gid": r["gid"],
                "bytes": r["len"], "flags": r["flags"],
                "atlas_ids": ids, "atlas_files": r["atlas_files"],
                "twin_pct": r.get("twin_pct"),
                "twin_identical": r.get("twin_identical"),
                "owners": r.get("owners", []),
            }
            # source readiness: the best (most CODE-like) atlas file
            best = None
            for f in r["atlas_files"]:
                q_ = quality.get(f)
                if not q_:
                    continue
                if best is None or q_["code"] > quality[best]["code"]:
                    best = f
            rec["src_file"] = best
            rec["src_code_lines"] = quality.get(best, {}).get("code", 0) if best else 0
            # REAL readiness = authored C++ definitions for THIS gid
            rec["authored_defs"] = authored.get((me, r["gid"]), 0)
            rec["src_is_code"] = rec["authored_defs"] > 0
            rec["atlas_ids_mine"] = r.get("atlas_ids_mine", r["atlas_ids"])
            # twin reuse — NOTE: a positional twin% UNDERSTATES reuse.
            # In a linked segment the twin shift is cumulative, so a
            # segment that is the SAME CODE re-laid-out scores low
            # positionally. `twin_local.py` (local-shift aligned) is the
            # honest measure; see decomp/target/twin-map.md.
            if tname == "HH16.EXE":
                rec["twin_of"] = "UNLOCK.EXE"
                rec["reuse"] = "identical" if r.get("twin_identical") else (
                    "near" if (r.get("twin_pct") or 0) >= 90 else "variant?")
            else:
                rec["twin_of"] = "HH16.EXE"
                rec["reuse"] = "n/a"
            # priority class
            if tname == "HH16.EXE" and r["ord"] == 1:
                cls, why = "P0", "CRT band — in flight; everything links on it"
            elif rec["authored_defs"] > 0:
                cls, why = "P1", f"{rec['authored_defs']} authored C++ defs — "\
                                 "prove the app-code byte-reproduction rate"
            elif rec["atlas_ids_mine"] > 0:
                cls, why = "P2", "named in the atlas but prose only — "\
                                 "needs authoring"
            else:
                cls, why = "P3", "no atlas coverage — needs a census first"
            rec["prio"] = cls
            rec["why"] = why
            q.append(rec)

    order = {"P0": 0, "P1": 1, "P2": 2, "P3": 3}
    q.sort(key=lambda r: (order[r["prio"]], r["bytes"]))

    print(f"{'cls':>4} {'target':<11} {'ord':>4} {'gid':>6} {'bytes':>7} "
          f"{'atlas':>6} {'auth':>5}  {'reuse':<9} note")
    for r in q:
        print(f"{r['prio']:>4} {r['target']:<11} {r['ord']:>4} "
              f"0x{r['gid']:04x} {r['bytes']:>7} {r['atlas_ids']:>6} "
              f"{r['authored_defs']:>5}  {r['reuse']:<9} {r['why'][:40]}")

    from collections import Counter
    c = Counter(r["prio"] for r in q)
    print()
    for k in ("P0", "P1", "P2", "P3"):
        b = sum(r["bytes"] for r in q if r["prio"] == k)
        print(f"  {k}: {c[k]:3d} segments, {b:7d} B")
    print(f"  TOTAL: {len(q)} segments, "
          f"{sum(r['bytes'] for r in q)} B")

    if a.json:
        with open(a.json, "w") as f:
            json.dump(q, f, indent=2)
        print(f"json -> {a.json}")

    if a.md:
        with open(a.md, "w") as f:
            f.write("# work queue — all 143 target segments (generated by "
                    "decomp/tools/work_queue.py)\n\n")
            f.write("Priority: **P0** in flight · **P1** real C++ exists, "
                    "prove the app-code reproduction rate · **P2** named in "
                    "the atlas but prose only · **P3** no atlas coverage.\n\n"
                    "`reuse` = relationship to the other target's twin "
                    "segment (identical = author once; near = small delta; "
                    "variant = two sources needed).\n\n")
            f.write("| pri | target | ord | gid | bytes | atlas ids | "
                    "authored defs | source file | reuse | note |\n")
            f.write("|---|---|---|---|---|---|---|---|---|---|\n")
            for r in q:
                sf = r["src_file"] or "-"
                f.write(f"| {r['prio']} | {r['target']} | {r['ord']} | "
                        f"0x{r['gid']:04x} | {r['bytes']} | {r['atlas_ids']} | "
                        f"{r['authored_defs']} | {sf} | {r['reuse']} | "
                        f"{r['why']} |\n")
        print(f"md -> {a.md}")


if __name__ == "__main__":
    main()
