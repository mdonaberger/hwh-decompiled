#!/usr/bin/env python3
"""ne_cmp.py — NE-aware binary diff for the Borland rebuild campaign.

Compares a candidate build against the golden target at four levels:
  1. NE header fields (linker ver, flags, stack/heap, entry)
  2. Segment table (count, order, lengths, flags) with per-segment
     byte equality + first-diff offset
  3. Resident/nonresident name tables + module refs + entry table
     (structural equality, names listed)
  4. The appended tail after the last segment (location + match)

Usage: ne_cmp.py TARGET CANDIDATE [--seg N]  (with --seg, dump a
hex/capstone-free window around the first diff of segment N)
"""
import struct
import sys
import os

SECTOR = 512


def parse(path):
    d = open(path, "rb").read()
    e = struct.unpack("<I", d[0x3c:0x40])[0]
    assert d[e:e+2] == b"NE", f"{path}: not an NE image"
    h = {
        "linkver": (d[e+2], d[e+3]),
        "entry": struct.unpack("<H", d[e+0x14:e+0x16])[0],
        "stack": struct.unpack("<I", d[e+0x30:e+0x34])[0] & 0xFFFF | (struct.unpack("<I", d[e+0x30:e+0x34])[0] >> 16),
        "nseg": struct.unpack("<H", d[e+0x1c:e+0x1e])[0],
        "modrefs": struct.unpack("<H", d[e+0x1e:e+0x20])[0],
        "flags": struct.unpack("<H", d[e+0x24:e+0x26])[0] | (d[e+0x0c] << 16),
        "heapstack": struct.unpack("<I", d[e+0x30:e+0x34])[0],
        "dllflags": struct.unpack("<H", d[e+0x2e:e+0x30])[0],
        "ne_off": e,
        "entry_len": struct.unpack("<H", d[e+0x06:e+0x08])[0],
        "nonres_len": struct.unpack("<H", d[e+0x20:e+0x22])[0],
    }
    segtab = e + struct.unpack_from("<H", d[e+0x22:e+0x24])[0]
    # TLINK 7.1 writes 0-BASED sector numbers: file offset = sec << align.
    # Verified empirically 2026-10-19 (SegOneRebuild): HH16 seg1 stored sec 5
    # holds its code at 5*512=0xa00; the (sec-1) form reads a zero gap.
    align = d[e+0x32] or 9
    shift = 1 << align
    segs = []
    for i in range(h["nseg"]):
        o, ln, fl, mn = struct.unpack_from("<HHHH", d[segtab+i*8:segtab+i*8+8])
        data = d[o*shift:o*shift+ln] if o else b""
        segs.append({"idx": i+1, "off": o, "len": ln, "flags": fl,
                     "minalloc": mn, "data": data})
    last = max((s["off"] for s in segs if s["off"]), default=0)
    # find actual end of last segment data
    end_off = max((s["off"]*shift + s["len"]) for s in segs if s["off"]) if last else 0
    # align up to sector for the next table (approximate tail start)
    tail_start = (end_off + SECTOR - 1) // SECTOR * SECTOR
    h["tail"] = d[tail_start:]
    h["tail_start"] = tail_start
    return d, h, segs


# §3 parsers — offsets per ne_fixups.py / phasec-skeleton-prep §1 (NE+0x26
# resident, +0x28 modref, +0x2A imported names, +0x04 entry; the NE+0x24 read
# in ne_disasm.py is the known off-by-one latent bug, never used here).
def resident_names(d, e):
    """Resident name table (NE+0x26): [len][name][WORD ordinal]*, 0-terminated."""
    p = e + struct.unpack_from("<H", d, e+0x26)[0]
    out = []
    if p <= e or p >= len(d):
        return out
    while p < len(d) and d[p] != 0:
        ln = d[p]
        nm = d[p+1:p+1+ln].decode("latin1")
        od = struct.unpack_from("<H", d, p+1+ln)[0]
        out.append((nm, od))
        p += 3 + ln
    return out


def nonresident_names(d, e):
    """Nonresident name table: DWORD FILE offset @NE+0x2C, byte length
    @NE+0x20. Same entry form as resident names: [len][name][WORD ordinal]*,
    0-terminated (HH16 76 = 1+72+2+1; MAIN16 14 = 1+10+2+1)."""
    p = struct.unpack_from("<I", d, e+0x2C)[0]
    n = struct.unpack_from("<H", d, e+0x20)[0]
    out = []
    if p == 0 or p >= len(d) or n == 0:
        return out
    end = min(p + n, len(d))
    while p < end and d[p] != 0:
        ln = d[p]
        nm = d[p+1:p+1+ln].decode("latin1")
        od = struct.unpack_from("<H", d, p+1+ln)[0]
        out.append((nm, od))
        p += 3 + ln
    return out


def modref_names(d, e, count):
    """Module ref table (NE+0x28): count WORD offsets into the imported
    names table (NE+0x2A). TLINK imported-name entries are LENGTH-PREFIXED
    [len][name] with a reserved empty first entry (ne_fixups grammar)."""
    mo = e + struct.unpack_from("<H", d, e+0x28)[0]
    io = e + struct.unpack_from("<H", d, e+0x2A)[0]
    out = []
    for i in range(count):
        q = io + struct.unpack_from("<H", d, mo + 2*i)[0]
        ln = d[q]
        out.append(d[q+1:q+1+ln].decode("latin1"))
    return out


def entry_exports(d, e):
    """Entry table (NE+0x04, len @NE+0x06): bundles [count][seg#] + entries.
    TLINK always writes seg#=0xFF bundles with 6-byte entries
    [flags][CD 3F thunk][seg][off WORD] (generic NE: seg#=0 same form;
    seg#!=0 fixed bundles: 3-byte [flags][off WORD]). Flags: 0x01 = movable
    export, 0x03 = fixed (bit 1 = FIXED — HH16/UNLOCK exports read 01,
    MAIN16 WEP/_SCRIPTMAIN read 03, matching the DEF census). Returns
    (exports, declared_len, consumed_len)."""
    p = e + struct.unpack_from("<H", d, e+0x04)[0]
    declared = struct.unpack_from("<H", d, e+0x06)[0]
    start = p
    out = []
    ordn = 0
    while p + 2 <= len(d):
        cnt, seg = d[p], d[p+1]
        p += 2
        if cnt == 0:
            break
        movable_form = seg in (0x00, 0xFF)
        for _ in range(cnt):
            ordn += 1
            fl = d[p]
            if movable_form:
                out.append({"ord": ordn, "seg": d[p+3],
                            "off": struct.unpack_from("<H", d, p+4)[0],
                            "flags": fl, "movable": not fl & 0x02,
                            "thunk": struct.unpack_from("<H", d, p+1)[0]})
                p += 6
            else:
                out.append({"ord": ordn, "seg": seg,
                            "off": struct.unpack_from("<H", d, p+1)[0],
                            "flags": fl, "movable": False, "thunk": None})
                p += 3
    return out, declared, p - start


def exp_str(x):
    return f"{x['seg']}:{x['off']:#x} {'mov' if x['movable'] else 'fix'} flags={x['flags']:#04x}"


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(2)
    target, cand = sys.argv[1], sys.argv[2]
    seg_filter = int(sys.argv[sys.argv.index("--seg")+1]) if "--seg" in sys.argv else None
    td, th, tsegs = parse(target)
    cd, ch, csegs = parse(cand)
    print(f"target {os.path.basename(target)}: {len(td)}B linkver={th['linkver']} segs={th['nseg']} modrefs={th['modrefs']}")
    print(f"cand   {os.path.basename(cand)}: {len(cd)}B linkver={ch['linkver']} segs={ch['nseg']} modrefs={ch['modrefs']}")
    if th["linkver"] != ch["linkver"]:
        print(f"HEADER DIFF: linker {th['linkver']} vs {ch['linkver']}")
    n = max(len(tsegs), len(csegs))
    eq = 0
    for i in range(n):
        t = tsegs[i] if i < len(tsegs) else None
        c = csegs[i] if i < len(csegs) else None
        if seg_filter and (not t or t["idx"] != seg_filter):
            continue
        if not t or not c:
            print(f"  seg {i+1:2d}: MISSING on one side")
            continue
        tag = ""
        if t["len"] != c["len"]:
            tag += f" LEN {t['len']}!={c['len']}"
        if t["flags"] != c["flags"]:
            tag += f" FLAGS {t['flags']:#x}!={c['flags']:#x}"
        if t["data"] == c["data"] and not tag:
            eq += 1
            if not seg_filter:
                continue
            print(f"  seg {i+1:2d}: BYTE-EQUAL ({t['len']}B)")
        else:
            m = sum(1 for a, b in zip(t["data"], c["data"]) if a == b)
            fd = next((k for k, (a, b) in enumerate(zip(t["data"], c["data"])) if a != b), min(t["len"], c["len"]))
            print(f"  seg {i+1:2d}: DIFF{tag} match {m}/{min(t['len'],c['len'])} first-diff +0x{fd:x}")
            if seg_filter:
                base = fd & ~0xF
                for row in range(base, min(base + 0x60, min(t["len"], c["len"])), 16):
                    tt = t["data"][row:row+16]
                    cc = c["data"][row:row+16]
                    print(f"    +{row:06x} T {tt.hex(' ')}")
                    print(f"           C {cc.hex(' ')}")
    print(f"segments byte-equal: {eq}/{min(len(tsegs), len(csegs))}")
    if th["tail"] or ch["tail"]:
        m = sum(1 for a, b in zip(th["tail"], ch["tail"]) if a == b)
        print(f"tail: target {len(th['tail'])}B @0x{th['tail_start']:x}, cand {len(ch['tail'])}B @0x{ch['tail_start']:x}, match {m}/{min(len(th['tail']), len(ch['tail']))}")

    # --- §3: resident/nonresident name tables + modrefs + entry table ------
    te, ce = th["ne_off"], ch["ne_off"]
    tmod = modref_names(td, te, th["modrefs"])
    cmod = modref_names(cd, ce, ch["modrefs"])
    texp, tdecl, tused = entry_exports(td, te)
    cexp, cdecl, cused = entry_exports(cd, ce)
    for label, tl, cl, rend, extra in (
        ("resident names", resident_names(td, te), resident_names(cd, ce),
         lambda l: " ".join(f"{n}={o}" for n, o in l), ""),
        ("nonresident names", nonresident_names(td, te), nonresident_names(cd, ce),
         lambda l: " ".join(f'"{n}"' for n, o in l),
         f", tbl {th['nonres_len']}B vs {ch['nonres_len']}B"),
        ("modrefs", tmod, cmod, lambda l: " ".join(l), ""),
    ):
        if tl == cl:
            print(f"  {label}: equal ({len(tl)}{extra}) {rend(tl)}")
        else:
            print(f"  {label}: DIFF NAME-TABLE a!=b (target {len(tl)}, cand {len(cl)}{extra})")
            print(f"    T {rend(tl)}")
            print(f"    C {rend(cl)}")
    bad = lambda a, b: "" if a == b else f" CONSUMED {a}!=DECLARED {b} (grammar bug?)"
    if texp == cexp:
        print(f"  entry table: equal ({len(texp)} exports, tbl {tdecl}B{bad(tused, tdecl)}) " +
              " ".join(f"{x['ord']}->{exp_str(x)}" for x in texp))
    else:
        print(f"  entry table: DIFF (target {len(texp)} exports/{tdecl}B{bad(tused, tdecl)}, "
              f"cand {len(cexp)} exports/{cdecl}B{bad(cused, cdecl)})")
        for i in range(max(len(texp), len(cexp))):
            t = texp[i] if i < len(texp) else None
            c = cexp[i] if i < len(cexp) else None
            if t and c and t == c:
                continue
            if t and c:
                print(f"  ENTRY {i+1}: DIFF {exp_str(t)} != {exp_str(c)}")
            else:
                print(f"  ENTRY {i+1}: DIFF {'T' if t else 'C'} "
                      f"{exp_str(t if t else c)}, {'C' if t else 'T'} missing")


if __name__ == "__main__":
    main()
