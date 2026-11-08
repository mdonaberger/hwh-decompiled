#!/usr/bin/env python3
"""gid 0x1040 (HH16.EXE ord 9) decode window for SRC2 round 75.
The fx62 pointer grid (DI0000 seg 8 [0x0aa1,0x0b95)) targets 34 seg-9
offsets: 33 fn starts + one mid-fn entry (0x072a inside fn 0x063e).
This tool linear-decodes each grid fn with inline fixups, checks the
prologue law `8c d0 90 45 55 8b ec 1e`, and classifies tails.
Read-only on HH16.EXE."""
import struct, sys, hashlib
sys.path.insert(0, 'scripts')
from ne_disasm import NE
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

ne = NE('HH16.EXE')
D = ne.data
md = Cs(CS_ARCH_X86, CS_MODE_16)
SEG = 9

def seg9():
    return ne.segments[SEG - 1]  # (num, file_off, len, flags)

def fixup_records(num):
    _, fo, ln, _ = ne.segments[num - 1]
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

RN = dict((o, n) for n, o in ne.resident_names())
MODS = []
_w = lambda o: struct.unpack_from('<H', D, ne.ne_off + o)[0]
_modref, _imodref = _w(0x28), _w(0x2a)
for i in range(struct.unpack_from('<H', D, ne.ne_off + 0x1e)[0]):
    _off = struct.unpack_from('<H', D, ne.ne_off + _modref + i * 2)[0]
    _ln = D[ne.ne_off + _imodref + _off]
    MODS.append(D[ne.ne_off + _imodref + _off + 1: ne.ne_off + _imodref + _off + 1 + _ln].decode('latin1'))

def fixat(num, start, end):
    rows = []
    for (soff, flags, tseg, toff, span) in fixup_records(num):
        if start <= soff < end:
            tgt = flags & 0xfc
            if tgt == 0:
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
    return rows

# the grid's seg-9 targets (proven by SRC2-FORMS-4; recomputed here)
def grid_targets():
    fo8 = ne.segments[8 - 1][1]
    cells = {}
    for addr in range(0x0aa1, 0x0b95, 4):
        v = struct.unpack_from('<I', D, fo8 + addr)[0]
        cells[addr] = (v & 0xffff, v >> 16)
    return cells

# fndump7 walk spans for ord 9 (recomputed with the same law: class-1E
# head scan + linear decode to ret/retf; 51 spans printed 2026-11-08)
WALK = [
    (0x0000, 0x00a8), (0x00a8, 0x00cb), (0x00cb, 0x0228), (0x0228, 0x024a),
    (0x024a, 0x026c), (0x026c, 0x02c3), (0x02c3, 0x02fb), (0x02fb, 0x0453),
    (0x0453, 0x049f), (0x049f, 0x04e2), (0x04e2, 0x0514), (0x0514, 0x0568),
    (0x05b2, 0x05e9), (0x05e9, 0x061a), (0x0622, 0x063e), (0x063e, 0x0bce),
    (0x0bce, 0x1057), (0x1057, 0x114e), (0x114e, 0x11a5), (0x11ae, 0x1241),
    (0x1241, 0x12a2), (0x12d2, 0x132d), (0x1336, 0x13d3), (0x1414, 0x14fa),
    (0x153c, 0x1613), (0x161f, 0x16a9), (0x1711, 0x1881), (0x1881, 0x192d),
    (0x192d, 0x194c), (0x194c, 0x196a), (0x196a, 0x1989), (0x1989, 0x1ab1),
    (0x1ab1, 0x1aec), (0x1aec, 0x1bf5), (0x1bf5, 0x1d11), (0x1d11, 0x1d92),
    (0x1d92, 0x1dc9), (0x1dc9, 0x2047), (0x2047, 0x2068), (0x2068, 0x20a7),
    (0x20a7, 0x231a), (0x231a, 0x239d), (0x23a8, 0x242e), (0x2439, 0x24bc),
    (0x24c7, 0x26a0), (0x26a0, 0x2747), (0x2747, 0x28a2), (0x28a2, 0x29bd),
    (0x29bd, 0x2b5a), (0x2b5a, 0x2c24), (0x2c24, 0x2cf1),
]

def containing(start):
    for (a, b) in WALK:
        if a <= start < b:
            return (a, b)
    return None

def dis(start, end, fx=True):
    fo = seg9()[1]
    code = D[fo + start: fo + end]
    out = []
    fxmap = {}
    if fx:
        fxmap['list'] = [(soff, flags, tseg, toff, span)
                         for (soff, flags, tseg, toff, span) in fixup_records(SEG)
                         if start <= soff < end]
    for ins in md.disasm(code, 0):
        a = start + ins.address
        note = ''
        for (soff, flags, tseg, toff, span) in fxmap.get('list', []):
            if a <= soff < a + ins.size:
                if flags & 0xfc == 0:
                    note = '  ;FX@0x%04x seg%d:0x%04x span%d' % (soff, tseg if tseg else SEG, toff, span)
                elif flags & 0xfc == 4:
                    note = '  ;FX@0x%04x import %s ord%d' % (
                        soff, MODS[tseg - 1] if 0 < tseg <= len(MODS) else '?mod%d' % tseg, toff)
                else:
                    note = '  ;FX@0x%04x flags=0x%02x tseg=0x%04x toff=0x%04x' % (soff, flags, tseg, tseg, toff) if False else '  ;FX@0x%04x flags=0x%02x tseg=0x%04x toff=0x%04x' % (soff, flags, tseg, toff)
                break
        # vtable slot call resolution
        if ins.mnemonic in ('call', 'lcall') and 'es:[bx' in ins.op_str:
            import re as _re
            m = _re.search(r'\+ (0x[0-9a-f]+)', ins.op_str)
            off = int(m.group(1), 16) if m else 0
            note += '  ;VTABLE ' + slot(off)
        out.append('%04x  %-14s %s %s%s' % (a, ins.bytes.hex(), ins.mnemonic, ins.op_str, note))
    return '\n'.join(out)

mode = sys.argv[1] if len(sys.argv) > 1 else 'grid'

# the grid (seg 8 [0x0aa1,0x0b95)) as (cell addr -> (tseg, toff)); the
# record class's vtable ROW starts at cell 2 (0x0aa9 — the ctor's
# literal offset) so vtable byte offset X = cell (2 + X//4)
def vrow():
    rows = {}
    for (soff, flags, tseg, toff, span) in fixup_records(8):
        if 0x0aa1 <= soff < 0x0b95:
            rows[soff] = (tseg if tseg else 8, toff)
    return rows

VROW = vrow()
def slot(off):
    """resolve a vtable byte offset to the grid cell it names."""
    cell = 0x0aa9 + off
    t = VROW.get(cell)
    if not t:
        return 'cell@0x%04x (NULL/literal?)' % cell
    return 'cell@0x%04x -> seg%d:0x%04x' % (cell, t[0], t[1])

if mode == 'grid':
    cells = grid_targets()
    seg9t = {}
    mid = []
    for addr, (off, s) in sorted(cells.items()):
        if s == 0:  # same-seg (seg 8 DI0000) — pre-reloc 0 with fixup
            pass
    # fixups in the run give the real targets
    run_fx = fixat(8, 0x0aa1, 0x0b95)
    s9 = []
    for row in run_fx:
        if 'seg9:0x' in row:
            t = int(row.split('seg9:0x')[1].split()[0], 16)
            s9.append(t)
            c = containing(t)
            if c and c[0] != t:
                mid.append((t, c))
    uniq = sorted(set(s9))
    print('seg9 target sites: %d, unique: %d' % (len(s9), len(uniq)))
    print('mid-fn targets:', ['0x%04x in %s' % (t, ['0x%04x,0x%04x' % c for c in [cc]]) for t, cc in mid])
    fns = [t for t in uniq if containing(t) and containing(t)[0] == t]
    print('grid fn starts (%d):' % len(fns))
    tot = 0
    for f in fns:
        a, b = containing(f)
        tot += b - a
        print('  0x%04x [0x%04x,0x%04x) %dB' % (f, a, b, b - a))
    print('total grid-fn bytes: %d (0x%x)' % (tot, tot))

elif mode == 'fn':
    start = int(sys.argv[2], 16)
    c = containing(start)
    a, b = c if c else (start, start + 64)
    print('== fn [0x%04x,0x%04x) %dB' % (a, b, b - a))
    fo = seg9()[1]
    head = D[fo + a: fo + a + 8]
    print('prologue %s %s' % (head.hex(), 'OK' if head.hex() == '8cd09045558bec1e' else 'MISMATCH'))
    print(dis(a, b))

elif mode == 'raw':
    a = int(sys.argv[2], 16)
    b = int(sys.argv[3], 16)
    fo = seg9()[1]
    print(' '.join('%02x' % c for c in D[fo + a: fo + b]))

elif mode == 'gaps':
    # the walk gaps: [prev_end, next_start) per segment layout
    prev = 0
    for (a, b) in WALK:
        if a != prev:
            fo = seg9()[1]
            raw = D[fo + prev: fo + a]
            print('gap [0x%04x,0x%04x) %dB: %s' % (prev, a, a - prev, raw.hex()[:80]))
        prev = b
    print('tail after last fn: [0x%04x,0x%04x)' % (prev, seg9()[2]))
    # fixups in the gaps
    for (ga, gb) in [(0x0568, 0x05b2), (0x061a, 0x0622), (0x11a5, 0x11ae),
                     (0x12a2, 0x12d2), (0x132d, 0x1336), (0x13d3, 0x1414),
                     (0x14fa, 0x153c), (0x1613, 0x161f), (0x16a9, 0x1711),
                     (0x239d, 0x23a8), (0x242e, 0x2439), (0x24bc, 0x24c7)]:
        rows = fixat(SEG, ga, gb)
        if rows:
            print('gap [0x%04x,0x%04x) fixups:' % (ga, gb))
            for r in rows:
                print('  ' + r)

elif mode == 'dgroup':
    # seg 9 data_refs to DGROUP (additive fixups, span 2) — list all seg9 fixups
    for r in fixat(SEG, 0, 0x2e7f):
        print(r)
