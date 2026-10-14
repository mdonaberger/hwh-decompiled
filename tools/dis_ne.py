#!/usr/bin/env python3
"""NE segment disassembler for the wave-23 WalkVM lane (WalkVM).

Usage:
  dis_ne.py <file> <seg:off> [len]
  dis_ne.py --info <file>            # segment table summary

Prints capstone 16-bit disassembly with seg:off labels. Prior lanes'
/tmp/hh dumps are gone; this re-derives them from the binaries on demand.
"""
import struct
import sys

import capstone


# Empirically pinned segment-table offsets (ne-relative), verified against
# the decomp annotations (hh16 seg5@0xea00/seg8@0x15800), known cites
# (MAIN16 1148@0x63600, 1178 runner bytes, 1190@0x7da00), and the
# unlock_loader module cites (UNLOCK 10b0@0x42e00 = entry 27,
# 1080@0x33c00 = entry 21). The two Borland linkers place the table-offset
# field differently; the probe fallback disambiguates any other file.
_PINNED_TABLE_REL = {"HH16.exe": 0x40, "MAIN16.DLL": 0x20, "UNLOCK.EXE": 0x20}
# Runtime selector base: HH16 cite 0x1000 -> table idx 1; MAIN16 cite
# 0x1000 -> table idx 5 (MAIN16's first four table entries are autodata);
# UNLOCK likewise 0x1000 -> idx 5, so cite 10b0 -> entry 27, 1080 -> 21.
_PINNED_BASE = {"HH16.exe": 1, "MAIN16.DLL": 5, "UNLOCK.EXE": 5}


def ne_segments(data, name=""):
    e_lfanew = struct.unpack_from("<I", data, 0x3C)[0]
    assert data[e_lfanew : e_lfanew + 2] == b"NE", "not an NE image"
    ne = e_lfanew
    seg_count = struct.unpack_from("<H", data, ne + 0x1C)[0]
    align_shift = struct.unpack_from("<H", data, ne + 0x32)[0] or 9
    rel = _PINNED_TABLE_REL.get(name.rsplit("/", 1)[-1].rsplit("\\", 1)[-1])
    if rel is None:
        best = None
        for cand in range(0x1C, 0x61, 2):
            table = ne + cand
            if table + seg_count * 8 > len(data):
                continue
            score = 0
            for i in range(seg_count):
                soff, slen, flags, ma = struct.unpack_from("<HHHH", data, table + i * 8)
                file_off = soff << align_shift
                if file_off + slen <= len(data) and flags in (0x1D50, 0x208, 0x2E1, 0x1D54, 0):
                    score += 2
                    if flags == 0x1D50 and ma == slen:
                        score += 1  # Borland code segs: min_alloc == length
            if best is None or score > best[0]:
                best = (score, cand)
        assert best and best[0] >= seg_count * 3 // 4, "no plausible segment table"
        rel = best[1]
    table = ne + rel
    out = []
    for i in range(seg_count):
        soff, slen, flags, min_alloc = struct.unpack_from("<HHHH", data, table + i * 8)
        out.append((i + 1, soff << align_shift, slen, flags))
    return out


def read_segment(data, seg_num):
    segs = ne_segments(data)
    num, off, slen, flags = segs[seg_num - 1]
    return data[off : off + slen]


def dis(data, seg, off, length, base=1, name=""):
    segs = ne_segments(data, name)
    idx = (seg - 0x1000) // 8 + base
    assert 1 <= idx <= len(segs), f"cite seg {seg:#x} -> entry {idx} out of range"
    num, file_off, slen, flags = segs[idx - 1]
    assert off < slen, f"offset {off:#x} beyond segment len {slen:#x}"
    code = data[file_off + off : file_off + min(off + length, slen)]
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_16)
    md.detail = False
    for ins in md.disasm(code, off):
        print(f"{seg:04x}:{ins.address:04x}  {ins.bytes.hex():<20} {ins.mnemonic} {ins.op_str}")


def info(data, name=""):
    for num, off, slen, flags in ne_segments(data, name):
        print(f"seg {num:3d}  file {off:#08x}  len {slen:#06x}  flags {flags:#06x}")


def parse_num(s):
    return int(s, 16) if s.lower().startswith("0x") else int(s, 16)


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 1
    path = sys.argv[1]
    with open(path, "rb") as f:
        data = f.read()
    base = _PINNED_BASE.get(path.rsplit("/", 1)[-1].rsplit("\\", 1)[-1], 1)
    if sys.argv[2] == "--info":
        info(data, path)
        return 0
    seg, off = sys.argv[2].split(":")
    length = int(sys.argv[3], 0) if len(sys.argv) > 3 and not sys.argv[3].startswith("--") else 0x80
    for i, a in enumerate(sys.argv):
        if a == "--base":
            base = int(sys.argv[i + 1], 0)
    dis(data, parse_num(seg), parse_num(off), length, base, path)
    return 0


if __name__ == "__main__":
    sys.exit(main())
