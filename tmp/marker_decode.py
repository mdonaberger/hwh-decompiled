#!/usr/bin/env python3
"""Round-82 residual-marker sweep helper (MarkersA lane): decode any
gid:offset span of the in-tree NE binaries with resolved fixups.

Usage (from repo root):
  python3 tmp/marker_decode.py HH16 0x1028 0x1a2e 0x1b08   # disasm span
  python3 tmp/marker_decode.py MAIN16 0x1110 0x1075 0x108c
gid law: 0x1000 + 8*(seg-1). Imports named against the in-repo Win3.1
DLL resident-name tables (tmp/import_names.py law). Read-only.
"""
import struct, sys
sys.path.insert(0, 'scripts')
sys.path.insert(0, 'tmp')
from ne_disasm import NE
from capstone import Cs, CS_ARCH_X86, CS_MODE_16
import import_names

FILES = {'HH16': 'HH16.EXE', 'MAIN16': 'iso_extract/MAIN16.DLL'}
_cache = {}

def ne_of(which):
    if which not in _cache:
        _cache[which] = NE(FILES[which])
    return _cache[which]

def seg_of_gid(gid):
    n = (gid - 0x1000) // 8 + 1
    assert 0x1000 + 8 * (n - 1) == gid, 'gid not 8-aligned'
    return n

def fixups(ne, num):
    """[(srcoff, flags, tseg, toff, span)] — the proven 8-byte-record law."""
    _, fo, ln, _ = ne.segments[num - 1]
    q = fo + ln
    cnt = struct.unpack_from('<H', ne.data, q)[0]
    out = []
    for j in range(cnt):
        r = ne.data[q + 2 + j * 8: q + 2 + j * 8 + 8]
        out.append((struct.unpack_from('<H', r, 2)[0], r[0],
                    struct.unpack_from('<H', r, 4)[0],
                    struct.unpack_from('<H', r, 6)[0],
                    {0: 1, 1: 2, 2: 2, 3: 4}[r[0] & 3]))
    return out

def fixat(ne, mods, rn, num, start, end):
    rows = []
    for (soff, flags, tseg, toff, span) in fixups(ne, num):
        if start <= soff < end:
            tgt = (flags >> 2) & 3
            if tgt == 0:
                t = 'internal seg%d:0x%04x' % (tseg if tseg else num, toff)
            elif tgt == 1:
                mod = mods[tseg - 1] if tseg and tseg <= len(mods) else '?'
                t = 'import %s.%s (ord %d)' % (mod, rn.get(toff, toff), toff)
            elif tgt == 2:
                t = 'import-name noff 0x%04x' % tseg
            else:
                t = 'osfixup'
            rows.append('  0x%04x flags=0x%02x span=%d -> %s' % (soff, flags, span, t))
    return '\n'.join(rows) if rows else '  (none)'

def main():
    which = sys.argv[1]
    gid = int(sys.argv[2], 16)
    start = int(sys.argv[3], 16)
    end = int(sys.argv[4], 16)
    ne = ne_of(which)
    num = seg_of_gid(gid)
    fo = ne.segments[num - 1][1]
    code = ne.data[fo + start: fo + end]
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    print('== %s gid 0x%04x (seg %d) [0x%04x,0x%04x) %d B' % (which, gid, num, start, end, end - start))
    mods = import_names.modrefs(FILES[which])
    rn = {}
    for mod, fn in import_names.DLL_FILES.items():
        try:
            rn.update(import_names.export_names('.vm/win31/Win/WINDOWS/SYSTEM/' + fn))
        except Exception as e:
            print('# WARN', mod, e, file=sys.stderr)
    print('fixups:')
    print(fixat(ne, mods, rn, num, start, end))
    for ins in md.disasm(code, 0):
        print('%04x:%04x  %-20s %s %s' % (gid, start + ins.address,
                                          ins.bytes.hex(), ins.mnemonic, ins.op_str))

if __name__ == '__main__':
    main()
