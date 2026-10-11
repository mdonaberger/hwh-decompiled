#!/usr/bin/env python3
"""Dump NE imports (module refs by ordinal) and resident names."""
import struct, sys
sys.path.insert(0, '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/scripts')
from ne_disasm import NE

for path in sys.argv[1:]:
    ne = NE(path)
    d = ne.data
    print('===', path)
    names = ne.resident_names()
    print('resident/exported names:', names)
    cmod = struct.unpack_from('<H', d, ne.ne_off + 0x1e)[0]
    modtab = ne.ne_off + ne.mod_off
    mods = []
    for i in range(cmod):
        nameoff = struct.unpack_from('<H', d, modtab + i*2)[0]
        off = ne.ne_off + nameoff
        ln = d[off]
        mods.append(d[off+1:off+1+ln].decode('latin1'))
    print('imported modules:', mods)
    # imported-name table follows resident-name table; find it via first import ref
    # imported names table offset: scan for the imported-names table = right after resident names
    # The modtab entries point into the imported names table which is after resident names.
    if mods and cmod:
        first = struct.unpack_from('<H', d, modtab)[0]
        imp_base = ne.ne_off + first
        print('imports (module:ordinal):')
        off = imp_base
        while d[off]:
            ln = d[off]
            nm = d[off+1:off+1+ln].decode('latin1')
            print('  import name:', nm)
            off += 1 + ln
    # fixups: parse per-segment relocation records for IMPORTEDORDINAL refs
    for (segnum, fo, ln, flags) in ne.segments:
        if not (flags & 0x0001):  # CODE segment?
            continue
        # relocations live before segment data? No: after segment data? In NE they are
        # pointed to by segment table entry: relocation offset is in the HIGH word of s_off
        pass
    # segment table has relo info: entry is offset<<align | relo_off in high word of first WORD?
    # NE segment descriptor: WORD file offset (in sectors), WORD length, WORD flags, WORD min_alloc
    # relocation info is at "file offset + segment length" — actually relo records precede segment
    # data: relo_off is stored in the segment descriptor's offset field high word? Simpler:
    # relocations are located at (sector_offset << alignment) - 0 ?? Standard: relos are stored
    # immediately BEFORE the segment? No: immediately AFTER the entry ... Let's use the standard:
    # the relocation table is at (seg_file_offset - (2 + relo_count*8))? Not reliable.
    print()
