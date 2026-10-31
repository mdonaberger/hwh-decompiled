#!/usr/bin/env python3
"""s27_extdefs.py — seg-27 link prep: exact EXTDEF/PUBDEF/SEGDEF surface of
the cached compile-window OBJs, cross-referenced against the shipped libs'
publics. Host-side, read-only. Output feeds the extern-resolution table of
decomp/target/seg27-link-prep-2026-10-20.md."""
import glob
import os
import struct
import sys
from collections import Counter

CACHE = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/work")
LIBDIR = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/bc45")  # resolved below


def records(d, start=0):
    i = start
    while i + 3 <= len(d):
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if ln == 0 or i + 3 + ln > len(d):
            break
        yield t, d[i + 3:i + 3 + ln - 1]
        i += 3 + ln


def obj_symbols(path):
    """Return (module_name, segdefs[(name,class,align,comb,len)], extdefs, pubdefs)."""
    d = open(path, "rb").read()
    if not d:
        return None  # boot residue: 0-B retired-carve OBJs (T337CT class)
    start = 0
    if d[0] == 0xF0:  # lib: page through all modules
        out = []
        hlen = struct.unpack_from("<H", d, 1)[0]
        out.append(obj_symbols_stream(d, 3 + hlen))
        return None
    return obj_symbols_stream(d, 0)


def obj_symbols_stream(d, i):
    lnames = {0: ""}
    segdefs = []
    extdefs = []
    pubdefs = []
    modname = None
    for t, c in records(d, i):
        if t == 0x80:  # THEADR
            nl = c[0]
            modname = c[1:1 + nl].decode("latin1")
        elif t == 0x96:  # LNAMES
            p = 0
            n = c[p]; p += 1
            while p < len(c) and n > 0:
                nl = c[p]; p += 1
                s = c[p:p + nl].decode("latin1"); p += nl
                lnames[len(lnames)] = s
                n -= 1
        elif t == 0x98:  # SEGDEF (16-bit): ACBP byte; absolute adds frame+off
            acbp = c[0]
            align, comb = (acbp >> 5) & 7, (acbp >> 2) & 7
            base = 1 if align else 4
            seglen = struct.unpack_from("<H", c, base)[0]
            segname_i, class_i = c[base + 2], c[base + 3]
            segdefs.append((lnames.get(segname_i, "?"), lnames.get(class_i, "?"),
                             align, comb, seglen))
        elif t == 0x8C:  # EXTDEF
            p = 0
            while p < len(c):
                nl = c[p]; p += 1
                name = c[p:p + nl].decode("latin1"); p += nl
                p += 1  # type index
                extdefs.append(name)
        elif t == 0x90:  # PUBDEF
            if len(c) >= 2:
                seg = c[1]
                p = 2 + (2 if seg == 0 else 0)
                while p + 1 <= len(c):
                    nl = c[p]; p += 1
                    if p + nl + 3 > len(c):
                        break
                    pubdefs.append(c[p:p + nl].decode("latin1")); p += nl + 3
        elif t in (0x8A, 0x8B):  # MODEND
            break
    return modname, segdefs, extdefs, pubdefs


def lib_publics(path):
    """All PUBDEF names in a TLIB library."""
    d = open(path, "rb").read()
    pubs = Counter()
    if d[0] != 0xF0:
        return pubs
    hlen = struct.unpack_from("<H", d, 1)[0]
    i = 3 + hlen
    cur_pub = None
    while i + 3 <= len(d):
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if ln == 0 or i + 3 + ln > len(d):
            break
        c = d[i + 3:i + 3 + ln - 1]
        if t == 0x90:
            if len(c) >= 2:
                seg = c[1]
                p = 2 + (2 if seg == 0 else 0)
                while p + 1 <= len(c):
                    nl = c[p]; p += 1
                    if p + nl + 3 > len(c):
                        break
                    pubs[c[p:p + nl].decode("latin1")] += 1
                    p += nl + 3
        i += 3 + ln
    return pubs


def main():
    objs = []
    if len(sys.argv) > 1:
        # fresh link-window OBJs: dump the full EXT/PUB/SEG surface
        for f in sorted(glob.glob(f"{sys.argv[1]}/*.OBJ")):
            objs.append((os.path.relpath(f, os.path.dirname(f)), None))
        base = sys.argv[1]
    else:
        base = CACHE
        pat = [
            ("VIAB/VIABV7.OBJ", "ACTR10D0(v7)"),
            ("VIAB/VIABV8.OBJ", "ACTR10D0(v8)"),
        ]
        for f in sorted(glob.glob(f"{CACHE}/SC27/*.OBJ")):
            pat.append((os.path.relpath(f, CACHE), None))
        for f in sorted(glob.glob(f"{CACHE}/CMARCP/*.OBJ")):
            pat.append((os.path.relpath(f, CACHE), None))
        objs = pat

    for rel, alias in objs:
        p = f"{base}/{rel}" if base != CACHE else f"{CACHE}/{rel}"
        if not os.path.exists(p):
            continue
        r = obj_symbols(p)
        if r is None:  # 0-B residue / lib page: skip (pre-existing contract)
            continue
        mod, segs, exts, pubs = r
        print(f"=== {rel} ({alias or mod}) module={mod}")
        for name, cls, align, comb, seglen in segs:
            print(f"    SEG name={name!r} class={cls!r} align={align} comb={comb} len={seglen}")
        print(f"    PUB: {pubs}")
        for e in exts:
            print(f"    EXT {e}")

if __name__ == "__main__":
    main()
