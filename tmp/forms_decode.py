#!/usr/bin/env python3
"""SRC2-FORMS-4 decode window: byte evidence for the four surviving
[VERIFY] clusters in port/crates/hwh-logic/src/forms.rs.

Fixup layout proven in src2/tools/twin_map.py::ne_segments (records AFTER
the segment image: WORD count, then 8-byte records; flags=r[0],
srcoff=WORD@+2, target words @+4/+6). Segment ordinal -> gid = 0x1000+8*(i-1).
Segments: 4=DE0000(0x1018), 5=DF0000(0x1020), 8=DI0000(0x1038).
Read-only on HH16.EXE."""
import struct, sys, hashlib
sys.path.insert(0, 'scripts')
from ne_disasm import NE
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

ne = NE('HH16.EXE')
D = ne.data
md = Cs(CS_ARCH_X86, CS_MODE_16)

def seg(num):
    return ne.segments[num - 1]  # (num, file_off, len, flags)

def fixup_records(num):
    """[(srcoff, flags, tgtseg, tgtoff, span)] — internal + import refs."""
    _, fo, ln, _ = seg(num)
    q = fo + ln
    cnt = struct.unpack_from('<H', D, q)[0]
    out = []
    for j in range(cnt):
        r = D[q + 2 + j * 8: q + 2 + j * 8 + 8]
        out.append((struct.unpack_from('<H', r, 2)[0], r[0],
                    struct.unpack_from('<H', r, 4)[0],
                    struct.unpack_from('<H', r, 6)[0],
                    {0: 1, 1: 2, 2: 2, 3: 4}[r[0] & 3]))
    return out

def dis(num, start, end, base=None):
    fo = seg(num)[1]
    code = D[fo + start: fo + end]
    segv = base if base else num
    out = []
    for ins in md.disasm(code, 0):
        out.append('%04x:%04x  %-16s %s %s' % (segv, start + ins.address,
                                               ins.bytes.hex(), ins.mnemonic, ins.op_str))
    return '\n'.join(out)

# resident names for import resolution: ord -> name
RN = dict((o, n) for n, o in ne.resident_names())
MODS = []
cmod = struct.unpack_from('<H', D, ne.ne_off + 0x1e)[0]
for i in range(cmod):
    noff = struct.unpack_from('<H', D, ne.ne_off + ne.mod_off + i * 2)[0]
    o = ne.ne_off + noff
    MODS.append(D[o + 1:o + 1 + D[o]].decode('latin1'))

def fixat(num, start, end):
    """Fixups whose source offset lands in [start,end): resolved strings."""
    rows = []
    for (soff, flags, tseg, toff, span) in fixup_records(num):
        if start <= soff < end:
            tgt = flags & 0xfc  # target bits
            if tgt == 0:    # internal
                t = 'internal seg%d:0x%04x' % (tseg if tseg else num, toff)
            elif tgt == 1:
                t = 'import %s ord%d (%s.%s)' % (MODS[tseg - 1] if tseg else '?',
                                                 toff, MODS[tseg - 1] if tseg else '?',
                                                 RN.get(toff, str(toff)))
            elif tgt == 2:
                t = 'import-name noff 0x%04x' % tseg
            else:
                t = 'osfixup'
            rows.append('  0x%04x flags=0x%02x span=%d -> %s' % (soff, flags, span, t))
    return '\n'.join(rows) if rows else '  (none)'

mode = sys.argv[1] if len(sys.argv) > 1 else 'all'

if mode in ('all', 'validate'):
    print('== VALIDATE: fixup totals per forms segment')
    for num, name in ((3, 'DB0000/0x1010'), (4, 'DE0000/0x1018'), (5, 'DF0000/0x1020'), (8, 'DI0000/0x1038')):
        recs = fixup_records(num)
        importtypes = {}
        for (soff, flags, tseg, toff, span) in recs:
            k = ['internal', 'ord', 'name', 'os'][flags & 0xfc // 4 if False else (flags >> 2) & 3]
            importtypes[k] = importtypes.get(k, 0) + 1
        print(f'  seg {num} {name}: {len(recs)} fixups {importtypes}')

if mode in ('all', 'case0'):
    print('== DF0000 fn 0x2a5d (dispatcher case-0 body), [0x2a5d,0x2acd)')
    print('   fixups:', fixat(5, 0x2a5d, 0x2acd))
    print(dis(5, 0x2a5d, 0x2acd, base=0x1020))

if mode in ('all', 'dispatch'):
    print('== DF0000 dispatcher [0x3c30,0x3d49) incl. the 13-word cs table')
    print(dis(5, 0x3c30, 0x3d49, base=0x1020))
    print('   prelude fn [0x10b0,0x10c9):')
    print(dis(5, 0x10b0, 0x10c9, base=0x1020))

if mode in ('all', 'quartet'):
    print('== DF0000 quartet raw bytes + md5 per arm')
    fo = seg(5)[1]
    for (a, b) in ((0x364c, 0x373d), (0x373d, 0x382d), (0x382d, 0x391d), (0x391d, 0x3a0e)):
        raw = D[fo + a: fo + b]
        print(f'  [0x{a:04x},0x{b:04x}) {b-a}B md5 {hashlib.md5(raw).hexdigest()}')
        print('   ', raw.hex())
    print('   fixups in quartet span:')
    print(fixat(5, 0x364c, 0x3a0e))

if mode in ('all', 'ptrtable'):
    print('== DI0000 fx62 pointer-table run [0x0aa1,0x0bd9)')
    fo = seg(8)[1]
    raw = D[fo + 0x0aa1: fo + 0x0bd9]
    print('   len', len(raw), 'md5', hashlib.md5(raw).hexdigest())
    print('   fixups landing in run:', fixat(8, 0x0aa1, 0x0bd9))
    print('   78 pre-reloc dwords:')
    for i in range(0, 78):
        v = struct.unpack_from('<I', raw, i * 4)[0]
        print('   slot %2d @0x%04x: 0x%08x (off=0x%04x seg=0x%04x)' % (i, 0x0aa1 + i * 4, v, v & 0xffff, v >> 16))

if mode in ('all', 'winband'):
    print('== DI0000 window band walk: clean decode + tail + prologue per span')
    band = None
    # read the band table from forms.rs
    import re
    src = open('port/crates/hwh-logic/src/forms.rs').read()
    m = re.search(r'DI0000_WINDOW_BAND: &\[u16\] = &\[(.*?)\];', src, re.S)
    band = [int(x, 16) for x in m.group(1).replace('\n', ' ').split(',')]
    band = [b for b in band if b]
    fo = seg(8)[1]
    bad = 0
    for i, a in enumerate(band):
        b = band[i + 1] if i + 1 < len(band) else 0x135f
        code = D[fo + a: fo + b]
        ins = list(md.disasm(code, 0))
        clean = ins and ins[-1].address + ins[-1].size == len(code)
        tail = '%s %s' % (ins[-1].mnemonic, ins[-1].op_str) if ins else '??'
        head = ' '.join('%02x' % c for c in code[:6])
        if not clean or ins[-1].mnemonic not in ('ret', 'retf'):
            bad += 1
            print(f'  0x{a:04x} 0x{b:04x} {b-a:4d}B {"CLEAN" if clean else "DIRTY"} tail={tail!r} head={head}')
    print(f'  spans={len(band)} non-ret/dirty tails={bad}')
