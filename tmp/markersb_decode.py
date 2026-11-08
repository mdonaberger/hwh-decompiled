#!/usr/bin/env python3
"""MarkersB campaign decode tool: disassemble NE seg:off ranges with
inline fixups + import-name resolution, for HH16.EXE and MAIN16.DLL.
gid law: gid = 0x1000 + 8*(segnum-1). Read-only."""
import struct, sys
sys.path.insert(0, 'scripts')
from ne_disasm import NE
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

_cache = {}

def load(path):
    if path not in _cache:
        ne = NE(path)
        D = ne.data
        md = Cs(CS_ARCH_X86, CS_MODE_16)
        # modref names
        w = lambda o: struct.unpack_from('<H', D, ne.ne_off + o)[0]
        modref, imodref = w(0x28), w(0x2a)
        mods = []
        for i in range(w(0x1e)):
            off = struct.unpack_from('<H', D, ne.ne_off + modref + i * 2)[0]
            ln = D[ne.ne_off + imodref + off]
            mods.append(D[ne.ne_off + imodref + off + 1: ne.ne_off + imodref + off + 1 + ln].decode('latin1'))
        # resident names ord -> name
        rn = {}
        off = ne.ne_off + ne.res_names_off
        ln = D[off]
        while ln:
            name = D[off+1:off+1+ln].decode('latin1')
            ordn = struct.unpack_from('<H', D, off+1+ln)[0]
            rn[ordn] = name
            off += 1 + ln + 2
            ln = D[off]
        # imports (non-resident names) ord -> name too
        _cache[path] = (ne, D, md, mods, rn)
    return _cache[path]

def fixups(path, segnum):
    """[(srcoff, srctype_span, tgtstr)] with target decoded."""
    ne, D, md, mods, rn = load(path)
    fo, ln = ne.segments[segnum-1][1], ne.segments[segnum-1][2]
    q = fo + ln
    if q + 2 > len(D):
        return []
    cnt = struct.unpack_from('<H', D, q)[0]
    out = []
    for j in range(cnt):
        r = D[q + 2 + j*8: q + 2 + j*8 + 8]
        srcoff = struct.unpack_from('<H', r, 2)[0]
        tgtseg, tgtoff = struct.unpack_from('<HH', r, 4)
        span = {0: 1, 1: 2, 2: 2, 3: 4}[r[0] & 3]
        tgt = r[1] & 3
        if tgt == 0:
            tstr = 'seg%d:%#x (internal)' % (tgtseg or segnum, tgtoff)
        elif tgt == 1:
            mod = mods[tgtseg-1] if tgtseg-1 < len(mods) else '?'
            tstr = 'IMPORT %s ord %d' % (mod, tgtoff)
        else:
            tstr = 'impname#%d' % tgtoff
        out.append((srcoff, span, tstr))
    return out

def dis(path, segnum, start, end, show_fixups=True):
    ne, D, md, mods, rn = load(path)
    fo = ne.segments[segnum-1][1]
    code = D[fo+start: fo+end]
    fx = {}
    if show_fixups:
        for (so, span, tstr) in fixups(path, segnum):
            fx[so] = tstr
    gid = 0x1000 + 8*(segnum-1)
    lines = []
    for ins in md.disasm(code, 0):
        a = start + ins.address
        note = ''
        for off in (a, a+2, a+4):  # lcall operand fixups land at a+2 (seg) / a+4?; offset fixup at a
            if off in fx:
                note = '  ; <<< %s' % fx[off]
                break
        lines.append('%s %04x:%04x  %-14s %-7s %s%s' % ('[%#x]' % gid, gid, a, ins.bytes.hex(), ins.mnemonic, ins.op_str, note))
    return '\n'.join(lines)

def bytes_at(path, segnum, start, n):
    ne, D, md, mods, rn = load(path)
    fo = ne.segments[segnum-1][1]
    return D[fo+start: fo+start+n].hex()

def seginfo(path):
    ne, D, md, mods, rn = load(path)
    for (num, fo, ln, flags) in ne.segments:
        print('seg %2d gid %#05x off %#x len %#x flags %#x' % (num, 0x1000+8*(num-1), fo, ln, flags))

if __name__ == '__main__':
    path = sys.argv[1]
    if sys.argv[2] == 'segs':
        seginfo(path)
    elif sys.argv[2] == 'dis':
        seg = int(sys.argv[3], 0); s = int(sys.argv[4], 0); e = int(sys.argv[5], 0)
        print(dis(path, seg, s, e))
    elif sys.argv[2] == 'bytes':
        seg = int(sys.argv[3], 0); s = int(sys.argv[4], 0); n = int(sys.argv[5], 0)
        print(bytes_at(path, seg, s, n))
    elif sys.argv[2] == 'fixups':
        seg = int(sys.argv[3], 0)
        for (so, span, tstr) in fixups(path, seg):
            print('%#06x span%d %s' % (so, span, tstr))
