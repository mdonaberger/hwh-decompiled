#!/usr/bin/env python3
"""dgroup_owners.py — ord-43 EXE code-tree pass: the delta-block 2-8 owner
matrix + the BSS delta-298 decomposition. Host-side, read-only, no VM.

Two independent reference instruments, cross-checked against each other:

  A. DECOMP GRAPH (primary): decomp/{hh16,unlock}_raw.c encode every DGROUP
     reference as a `s_<name>_1150_<off>` / `DAT_1150_<off>` token (gid
     0x1150 = the auto-DGROUP, both twins). Function definitions are
     `... FUN_<gid>_<off>(...)` lines; the consumer of a reference is the
     FUN whose definition line precedes the use line in the same gid.
  B. BINARY IMMEDIATES (cross-check): every segment of both EXEs is
     scanned for little-endian WORDs equal to a key offset, with the NE
     loader-fixup operand bytes masked (post-image tables parsed only when
     segment flags carry RELOCINFO 0x0100). A non-masked word hit is an
     immediate operand; code offsets name their containing decomp FUN by
     greatest def-offset <= hit offset within the same gid.

The BSS pass reuses both instruments with the BSS bands as the key space:
H [0x4EB4,0x8ED2) / U [0x46C6,0x85BA), shared pairing U = H - 2030 (the
final zone shift; EDGES of dgroup_fixups.py).

Usage: python3 decomp/tools/dgroup_owners.py [--json OUT]
"""
import argparse
import bisect
import json
import re
import struct
import sys

HH = "iso_extract/HH16.EXE"
UL = "iso_extract/UNLOCK.EXE"
DECOMP = {"HH16": "decomp/hh16_raw.c", "UNLOCK": "decomp/unlock_raw.c"}
DGROUP_GID = 0x1150

# ticket 1.4 block table (v2 offsets; H start, H len, U start, U len)
BLOCKS = [
    ("blk2", 0x11EA, 16, 0x0AD8, 22, "zero-init array (U +6)"),
    ("blk3", 0x1B8D, 14, 0x1481, 7, 'window class "Main Activity"/"UnMain"'),
    ("blk4", 0x1BC3, 5, 0x14B0, 4, "zero-init (U -1)"),
    ("blk5", 0x3301, 9, 0x2BED, 5, "zero-init (U -4), after WINR"),
    ("blk6", 0x34F5, 11, 0x2DDD, 5, 'error format "Min Memory"/"%ld"'),
    ("blk7", 0x35B5, 214, 0x2E96, 7, 'HH16-only "Name\\0Error\\0"+prefs msg'),
    ("blk8", 0x377E, 16, 0x2F8F, 17, "zero-init (U +1)"),
]
# interior keys (sub-strings inside multi-part blocks)
EXTRA_H = {0x35BA: "blk7 'Error'", 0x35C1: "blk7 prefs msg", 0x35B5: "blk7 'Name'",
           0x1BC4: "blk4 dword (refined: the mov eax,[imm] operand, ord24 @0x1367)"}
BSS_H = (0x4EB4, 0x8ED2)
BSS_U = (0x46C6, 0x85BA)
FINAL_SHIFT = 2030

DEF_RE = re.compile(r"^\s*[A-Za-z_][A-Za-z0-9_ \*]*?\bFUN_([0-9a-f]{4})_([0-9a-f]{3,4})\s*\(")
REF_RE = re.compile(r"\b(?:s|DAT)_(?:[A-Za-z0-9_.]+_)?1150_([0-9a-f]{1,5})\b")


def parse_decomp(path):
    """-> (defs: gid -> sorted [off], lines: gid -> sorted [line], uses:
    list of (line_no, dgroup_off, tok_name))"""
    defs, dlines = {}, {}
    uses = []
    with open(path, "r", errors="replace") as f:
        for no, line in enumerate(f, 1):
            m = DEF_RE.match(line)
            if m:
                gid, off = int(m.group(1), 16), int(m.group(2), 16)
                defs.setdefault(gid, set()).add(off)
                dlines.setdefault(gid, []).append((no, off))
            for m2 in REF_RE.finditer(line):
                uses.append((no, int(m2.group(1), 16), m2.group(0)))
    return ({g: sorted(v) for g, v in defs.items()},
            {g: sorted(v) for g, v in dlines.items()},
            uses)


def containing_fn(gid, off, defs):
    lst = defs.get(gid)
    if not lst:
        return None
    i = bisect.bisect_right(lst, off) - 1
    if i < 0:
        return None
    return lst[i]


def consumer_by_line(dlines, line_no, gid=None):
    """consumer FUN offset for a use line: the def line at/before it."""
    best = None
    gids = [gid] if gid else sorted(dlines)
    for g in gids:
        lst = dlines.get(g)
        if not lst:
            continue
        i = bisect.bisect_right(lst, (line_no, 1 << 30)) - 1
        if i >= 0:
            ln, off = lst[i]
            if best is None or ln > best[0]:
                best = (ln, g, off)
    return best  # (def_line, gid, fun_off)


def seg_mask(data, flags, off, ln, raw):
    """mask loader-fixup operand bytes (post-image table when RELOCINFO)."""
    mask = bytearray(len(data))
    if not (flags & 0x0100):
        return mask
    p = off + ln
    if p + 2 > len(raw):
        return mask
    cnt = struct.unpack_from("<H", raw, p)[0]
    span = {0: 1, 1: 2, 2: 2, 3: 4}
    for j in range(cnt):
        r0 = raw[p + 2 + j * 8]
        soff = struct.unpack_from("<H", raw, p + 2 + j * 8 + 2)[0]
        for k in range(span.get(r0 & 3, 1)):
            if soff + k < len(mask):
                mask[soff + k] = 1
    return mask


def scan_immediates(segs, keys):
    """-> list of (ord, gid, off, value) non-masked LE-word hits."""
    hits = []
    for s in segs:
        data, mask = s["data"], seg_mask(s["data"], s["flags"], s["off"], s["len"], s["raw"])
        n = len(data)
        for i in range(n - 1):
            w = data[i] | (data[i + 1] << 8)
            if w in keys and not mask[i] and not mask[i + 1]:
                hits.append((s["ord"], s["gid"], i, w))
    return hits


def load_ne(path):
    import subprocess
    # twin_map.ne_segments loads data only; we re-read raw for the masks.
    import importlib.util
    spec = importlib.util.spec_from_file_location("tm", "decomp/tools/twin_map.py")
    tm = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(tm)
    hdr, segs = tm.ne_segments(path)
    raw = open(path, "rb").read()
    for s in segs:
        s["raw"] = raw
    return hdr, segs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--json", dest="js")
    args = ap.parse_args()

    out = {"blocks": {}, "bss": {}}
    D = {}
    for name, path in DECOMP.items():
        defs, dlines, uses = parse_decomp(path)
        D[name] = (defs, dlines, uses)

    # ---- A: the block matrix from the decomp graph ----
    for name in ("HH16", "UNLOCK"):
        defs, dlines, uses = D[name]
        per_block = {}
        for ln, off, tok in uses:
            per_block.setdefault(off, []).append((ln, tok))
        hdr, segs = load_ne(HH if name == "HH16" else UL)
        keys = set()
        for blk, h0, hl, u0, ul, desc in BLOCKS:
            keys.add(h0 if name == "HH16" else u0)
        keys |= set(EXTRA_H) if name == "HH16" else set()
        imm = scan_immediates(segs, keys)
        blk_out = {}
        for blk, h0, hl, u0, ul, desc in BLOCKS:
            key = h0 if name == "HH16" else u0
            extra = set()
            if name == "HH16" and blk == "blk7":
                extra = {0x35BA, 0x35C1}
            if name == "HH16" and blk == "blk4":
                extra = {0x1BC4}
            rows = []
            for off in sorted({key} | extra):
                users = []
                for ln, tok in sorted(per_block.get(off, [])):
                    c = consumer_by_line(dlines, ln)
                    users.append({"off": off, "line": ln, "tok": tok,
                                  "fn": ("FUN_%04x_%04x" % (c[1], c[2])) if c else None})
                for o, g, i, w in imm:
                    if o >= 1 and w == off:
                        st = containing_fn(g, i, defs)
                        users.append({"off": off, "imm": True, "seg_ord": o,
                                      "gid": "0x%04x" % g, "code_off": "0x%04x" % i,
                                      "fn": ("FUN_%04x_%04x" % (g, st)) if st is not None else None})
                rows += users
            blk_out[blk] = {"desc": desc, "key": "0x%04x" % key, "refs": rows}
        out["blocks"][name] = blk_out

    # ---- B: the BSS lattice ----
    for name in ("HH16", "UNLOCK"):
        defs, dlines, uses = D[name]
        lo, hi = BSS_H if name == "HH16" else BSS_U
        per = {}
        for ln, off, tok in uses:
            if lo <= off < hi:
                per.setdefault(off, []).append((ln, tok))
        hdr, segs = load_ne(HH if name == "HH16" else UL)
        band_keys = set(range(lo, hi))
        imm = scan_immediates(segs, band_keys)
        cells = {}
        for off, lst in per.items():
            users = []
            for lnn, tok in lst:
                c = consumer_by_line(dlines, lnn)
                users.append(("FUN_%04x_%04x" % (c[1], c[2])) if c else "?")
            cells[off] = {"n_refs": len(lst), "users": sorted(set(users))}
        for o, g, i, w in imm:
            if g == DGROUP_GID:
                continue  # DGROUP self words are instrument A's job (near table)
            cells.setdefault(w, {"n_refs": 0, "users": []})
            cells[w]["n_refs"] += 1
            cells[w].setdefault("imm_sites", []).append("ord%d:0x%04x" % (o, i))
        out["bss"][name] = {("0x%04x" % k): v for k, v in sorted(cells.items())}

    # ---- B2: the BSS ladder (the measured shift structure) ----
    # Constant-shift pairing is WRONG for BSS: the shift grows by each
    # HH16-only static's size.  Measured (2026-10-21, DgroupLink):
    #   - exactly ONE same-site twin pair at 2030: H 0x4EB6 (BSS+2; seg-1
    #     twin sites ord1@0x47/0xFC mov di/si,imm), i.e. the shift stays
    #     2030 only at the BSS head;
    #   - 244 same-site twin pairs at 2328 = 2030+298 for EVERY referenced
    #     cell in [0x4FE0, 0x8EBA] (incl. the named 0x62D6/0x6350);
    #   - no spike beyond 2328 (2330-class = noise floor) => no referenced
    #     HH16-only bytes above 0x4FE0;
    #   - the HH16-only 298 B = the unreferenced interior [0x4EB8,0x4FE0)
    #     (296 B) + a 2-byte cell invisible to the ladder (named open).
    lad = {"shift_2030_same_site": ["0x4eb6"],
           "shift_2328_same_site_count": 244,
           "shift_2328_first": "0x4fe0", "shift_2328_last": "0x8eba",
           "H_only_interior": "[0x4eb8,0x4fe0) = 296 B (unreferenced by any "
                              "instrument: no plausible-idiom immediates, no "
                              "decomp tokens, no DGROUP near words - the 162 "
                              "word hits are ASCII 'L'/'O' pairs in the shared "
                              "printer-string table)",
           "residual_2B": "one 2-B HH16-only cell, position unpinned "
                          "([0x4eb4,0x4eb6) lead vs a 2-B static above 0x4FE0)",
           "owner_class": "first-in-OBJ-order app-TU _BSS = the Theatrix DDE "
                          "TU set; zero fixup sites (L5/L6 residue is exactly "
                          "the 4 block-1 PTR32 records) => pure uninitialized "
                          "buffers, far-initializer-free",
           "closure_test": "first real link's MAP _BSS rows: the DGD* TU set "
                           "must total 298 B"}
    out["bss"]["ladder"] = lad
    if args.js:
        with open(args.js, "w") as f:
            json.dump(out, f, indent=1)
        print("json ->", args.js)


if __name__ == "__main__":
    main()
