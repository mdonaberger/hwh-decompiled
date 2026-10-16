#!/usr/bin/env python3
"""Dump NE segment relocation records, resolved to internal seg:off or
import-ordinal/module targets.

Usage:
  ne_relocs.py <file> <seg_cite>            # e.g. ne_relocs.py HH16.exe 1108
  ne_relocs.py <file> --mods                # import module names
  ne_relocs.py <file> --names               # import name table

Segment table / selector-base law per tools/dis_ne.py.
"""
import struct
import sys

from dis_ne import ne_segments, _PINNED_BASE, _PINNED_TABLE_REL

TARGET_TYPES = {0: "LOBYTE", 2: "BASE", 3: "PTR32", 5: "OFF16", 11: "PTR48", 13: "OFF32"}


def seg_relocs_borland(data, seg_cite, name):
    """Borland-style reloc block that FOLLOWS the segment data.

    Layout (pinned empirically against HH16 seg 1108: all 225 `9a ff ff
    00 00` call sites match): [count:2][pad:2] then per record
    [operand_off:2][t1:2][t2:2][flags:2] — operand_off points at the
    call/jmp operand (instruction start + 1); flags byte0 low nibble =
    source type (3=PTR32), byte1 = fixup type (0=internal, 1=import
    ordinal); internal target = (t1 = 1-based segment table index,
    t2 = offset); ordinal target = (t1 = module index, t2 = ordinal).
    """
    base = _PINNED_BASE.get(name.rsplit("/", 1)[-1].rsplit("\\", 1)[-1], 1)
    segs = ne_segments(data, name)
    idx = (seg_cite - 0x1000) // 8 + base
    num, file_off, slen, flags = segs[idx - 1]
    mods, _ = _tables(data, name)
    count = struct.unpack_from("<H", data, file_off + slen)[0]
    out = []
    for i in range(count):
        rec = file_off + slen + 4 + i * 8
        roff, t1, t2, fl = struct.unpack_from("<HHHH", data, rec)
        src = TARGET_TYPES.get(fl & 0x0F, f"t{fl & 0x0F}")
        # HH16 law (pinned against seg 1108 + decomp renders): module
        # table = 1 COMMDLG, 2 DDEML, 3 GDI, 4 KERNEL, 5 MMSYSTEM,
        # 6 USER, 7 WIN87EM. t1 <= 7 with a small t2 = import ordinal
        # (mod 6 t2=0x2a=ShowWindow@1108:2141, decomp-proven; mod 6
        # t2=0xb3=GetSystemMetrics per the (w-p)/2 centering math);
        # otherwise t1 = 1-based segment index, cite 0x1000+8*(t1-1).
        if t1 <= 7 and t2 <= 0x800:
            tgt = f"import {mods[t1 - 1] if t1 <= len(mods) else t1}!ord{t2:#x}({t2})"
        else:
            tgt = f"cite {0x1000 + 8 * (t1 - 1):04x}:{t2:04x}"
        out.append((roff, src, tgt))
    return out


def _tables(data, name):
    """Return (module_names[1-based], {}).

    Pinned HH16 layout: ne+0x1E = module count, ne+0x28 = module ref
    table offset (ne-relative), ne+0x2A = imported-names base — module
    words are offsets from THAT base (verified: mod 6 = USER).
    """
    ne = struct.unpack_from("<I", data, 0x3C)[0]
    mod_count = struct.unpack_from("<H", data, ne + 0x1E)[0]
    mod_table = struct.unpack_from("<H", data, ne + 0x28)[0]
    imod_base = ne + struct.unpack_from("<H", data, ne + 0x2A)[0]
    mods = []
    for i in range(mod_count):
        o = struct.unpack_from("<H", data, ne + mod_table + i * 2)[0]
        a = imod_base + o
        ln = data[a]
        mods.append(data[a + 1 : a + 1 + ln].decode("ascii", "replace"))
    return mods, {}


def seg_relocs(data, seg_cite, name):
    """Return [(reloc_off, kind, target_str)] for one segment."""
    base = _PINNED_BASE.get(name.rsplit("/", 1)[-1].rsplit("\\", 1)[-1], 1)
    segs = ne_segments(data, name)
    idx = (seg_cite - 0x1000) // 8 + base
    num, file_off, slen, flags = segs[idx - 1]
    mods, names = _tables(data, name)
    count = struct.unpack_from("<H", data, file_off)[0]
    out = []
    for i in range(count):
        rec = file_off + 2 + i * 8
        roff, fl = struct.unpack_from("<HH", data, rec)
        src = TARGET_TYPES.get(fl & 0x0F, f"t{fl & 0x0F}")
        chain = fl & 0x04  # chained (same target, next entry's low byte)
        ttype = (fl >> 2) & 0x03  # 0 internal, 1 import ordinal, 2 import name, 3 additive
        if ttype == 3:
            addend = struct.unpack_from("<H", data, rec + 4)[0]
            tgt = f"additive {addend:#06x}"
        else:
            w1, w2 = struct.unpack_from("<HH", data, rec + 4)
            if ttype == 0:
                tgt = f"seg{w1:04x}:{w2:04x}"
            elif ttype == 1:
                tgt = f"import {mods[w1 - 1] if 0 < w1 <= len(mods) else w1}!ord{w2}"
                if w2 in names:
                    tgt += f" ({names[w2]})"
            else:
                tgt = f"import {mods[w1 - 1] if 0 < w1 <= len(mods) else w1}!name@{w2:#x}"
        kind = src + ("+chain" if chain else "")
        out.append((roff, kind, tgt))
    return out


def annotate(data, seg, off, length, name):
    """Disassemble [off, off+length) with reloc targets as comments."""
    import subprocess
    import io
    from contextlib import redirect_stdout
    import dis_ne

    buf = io.StringIO()
    with redirect_stdout(buf):
        dis_ne.dis(data, seg, off, length, _PINNED_BASE.get(
            name.rsplit("/", 1)[-1].rsplit("\\", 1)[-1], 1), name)
    rels = dict((roff, tgt) for roff, _, tgt in seg_relocs_borland(data, seg, name))
    for line in buf.getvalue().splitlines():
        addr = int(line.split()[0].split(":")[1], 16)
        if addr + 1 in rels:  # reloc word = operand (instruction+1)
            line += f"    ; {rels[addr + 1]}"
        elif addr + 4 in rels and (addr + 4) not in rels:  # pragma: no cover
            pass
        print(line)


def main():
    path = sys.argv[1]
    with open(path, "rb") as f:
        data = f.read()
    if sys.argv[2] == "--mods":
        mods, _ = _tables(data, path)
        for i, m in enumerate(mods, 1):
            print(f"{i:3d} {m}")
        return 0
    if sys.argv[2] == "--names":
        _, names = _tables(data, path)
        for o in sorted(names):
            print(f"ord{o:5d} {names[o]}")
        return 0
    if sys.argv[2] == "--annotate":
        seg, off = sys.argv[3].split(":")
        length = int(sys.argv[4], 0) if len(sys.argv) > 4 else 0x80
        annotate(data, int(seg, 16), int(off, 16), length, path)
        return 0
    seg = int(sys.argv[2], 16) if sys.argv[2].lower().startswith("0x") else int(sys.argv[2], 16)
    for roff, kind, tgt in seg_relocs(data, seg, path):
        print(f"{seg:04x}:{roff:04x}  {kind:<10} {tgt}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
