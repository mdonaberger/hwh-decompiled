#!/usr/bin/env python3
"""gen_def.py — derive Borland .DEF files from the target NE headers.

The NE segment table IS the module definition: order, sizes, attributes.
Generated DEFs cite gid + bytes per segment so the phase-2 skeleton link
can be diffed against the target table with ne_cmp.py.
"""
import struct
import sys
import os

GID_BASE = 0x1000


def parse_ne(path):
    d = open(path, "rb").read()
    e = struct.unpack("<I", d[0x3c:0x40])[0]
    h = {
        "nseg": struct.unpack("<H", d[e+0x1c:e+0x1e])[0],
        "modrefs": struct.unpack("<H", d[e+0x1e:e+0x20])[0],
        "flags": struct.unpack("<H", d[e+0x24:e+0x26])[0],
        # canonical NE layout: initial heap size @0x10, initial stack size @0x12
        # (NE+0x30/0x32 are movable-entry-count / alignment shift, NOT heap/stack)
        "heap": struct.unpack("<H", d[e+0x10:e+0x12])[0],
        "stack": struct.unpack("<H", d[e+0x12:e+0x14])[0],
        "dllflags": struct.unpack("<H", d[e+0x2e:e+0x30])[0],
        "entry_cs": d[e+0x16], "entry_ip": struct.unpack("<H", d[e+0x14:e+0x16])[0],
        "auto": struct.unpack("<H", d[e+0x0a:e+0x0c])[0],
    }
    segtab = e + struct.unpack("<H", d[e+0x22:e+0x24])[0]
    segs = []
    for i in range(h["nseg"]):
        o, ln, fl, mn = struct.unpack("<HHHH", d[segtab+i*8:segtab+i*8+8])
        segs.append({"ord": i+1, "gid": GID_BASE + 8*i, "len": ln, "flags": fl, "minalloc": mn})
    return h, segs


def seg_attr(flags):
    if flags == 0:
        return "FIXED"  # seg 1 in these targets
    words = []
    if flags & 0x0020:
        words.append("PRELOAD")
    else:
        words.append("LOADONCALL")
    if flags & 0x0008:
        words.append("MOVEABLE")
    else:
        words.append("FIXED")
    if flags & 0x0080:
        words.append("DISCARDABLE")
    return " ".join(words)


def gen(target, name, out, dll=False):
    h, segs = parse_ne(target)
    L = []
    L.append(f"# {name}.DEF — derived from {os.path.basename(target)}'s NE tables")
    L.append(f"# (decomp/tools/gen_def.py; {h['nseg']} segments, entry cs={h['entry_cs']} ip={hex(h['entry_ip'])})")
    if dll:
        L.append(f"LIBRARY {name}")
    else:
        L.append(f"NAME {name}")
    # REVERT TRAP (session 22, org 20261022-2300): this writes the
    # placeholder DESCRIPTION 'Hollywood High' — re-running gen() CLOBBERS
    # the hand-fixed 76-B target nonres DESCRIPTION in all four DEFs
    # (HH16/UNLOCK/MAIN16 + stubs). Do NOT regenerate over the staged DEFs.
    L.append("DESCRIPTION 'Hollywood High'")
    L.append("EXETYPE WINDOWS")
    L.append(f"STACKSIZE {h['stack']:#x}")
    L.append(f"HEAPSIZE  {h['heap']:#x}")
    L.append("")
    L.append("SEGMENTS")
    for s in segs:
        is_data = bool(s["flags"] & 0x0001)
        nm = f"'{_seg_name(s)}'" if not dll else f"'{_seg_name(s)}'"
        L.append(f"  {_seg_name(s):10s} {seg_attr(s['flags'])}"
                 f"{' SHARED' if s['flags'] & 0x0010 else ''}"
                 f"   /* ord {s['ord']:2d} gid {s['gid']:04x} {s['len']:6d}B flg {s['flags']:#06x} */")
    L.append("")
    open(out, "w").write("\n".join(L) + "\n")
    print(f"wrote {out} ({h['nseg']} segments)")


def _seg_name(s):
    is_data = bool(s["flags"] & 0x0001)
    return f"SEG{s['ord']:02d}{'D' if is_data else 'C'}"


if __name__ == "__main__":
    root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    gen(os.path.join(root, "iso_extract/HH16.EXE"), "HH16", os.path.join(root, "decomp/HH16.DEF"))
    gen(os.path.join(root, "iso_extract/UNLOCK.EXE"), "UNLOCK", os.path.join(root, "decomp/UNLOCK.DEF"))
    gen(os.path.join(root, "iso_extract/MAIN16.DLL"), "MAIN16", os.path.join(root, "decomp/MAIN16.DEF"), dll=True)
