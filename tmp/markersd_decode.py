#!/usr/bin/env python3
"""MarkersD campaign tool: NE seg disasm with fixups + export-table
resolution + byte/near-call scans. Build on tmp/markersb_decode.py.
Usage (repo root):
  python3 tmp/markersd_decode.py exports iso_extract/MAIN16.DLL [pat]
  python3 tmp/markersd_decode.py dis iso_extract/MAIN16.DLL <seg> <start> <end>
  python3 tmp/markersd_decode.py scan iso_extract/MAIN16.DLL <seg> <hexbytes>
  python3 tmp/markersd_decode.py calls iso_extract/MAIN16.DLL <seg> <target-hex>
gid law: gid = 0x1000 + 8*(seg-1). Read-only."""
import struct, sys
sys.path.insert(0, 'scripts')
from ne_disasm import NE
from capstone import Cs, CS_ARCH_X86, CS_MODE_16
import import_names

_cache = {}

def load(path):
    if path not in _cache:
        ne = NE(path)
        D = ne.data
        md = Cs(CS_ARCH_X86, CS_MODE_16)
        # modref names (import table)
        w = lambda o: struct.unpack_from('<H', D, ne.ne_off + o)[0]
        modref, imodref = w(0x28), w(0x2a)
        mods = []
        for i in range(w(0x1e)):
            off = struct.unpack_from('<H', D, ne.ne_off + modref + i * 2)[0]
            mods.append(D[ne.ne_off + imodref + off + 1:
                          ne.ne_off + imodref + off + 1 + D[ne.ne_off + imodref + off]].decode('latin1'))
        # resident + nonresident names, ord -> name
        rn = {}
        off = ne.ne_off + ne.res_names_off
        ln = D[off]
        while ln:
            rn.setdefault(struct.unpack_from('<H', D, off + 1 + ln)[0],
                          D[off + 1: off + 1 + ln].decode('latin1'))
            off += 1 + ln + 2
            ln = D[off]
        nr = struct.unpack_from('<I', D, ne.ne_off + 0x2c)[0]
        if nr:
            off = nr
            ln = D[off]
            while ln:
                rn.setdefault(struct.unpack_from('<H', D, off + 1 + ln)[0],
                              D[off + 1: off + 1 + ln].decode('latin1'))
                off += 1 + ln + 2
                ln = D[off]
        # system-DLL names for import fixups
        sysnames = {}
        for mod, fn in import_names.DLL_FILES.items():
            try:
                sysnames[mod] = import_names.export_names(
                    '.vm/win31/Win/WINDOWS/SYSTEM/' + fn)
            except Exception:
                pass
        _cache[path] = (ne, D, md, mods, rn, sysnames)
    return _cache[path]

def fixups(path, segnum):
    ne, D, md, mods, rn, sysnames = load(path)
    fo, ln = ne.segments[segnum - 1][1], ne.segments[segnum - 1][2]
    q = fo + ln
    if q + 2 > len(D):
        return []
    cnt = struct.unpack_from('<H', D, q)[0]
    out = []
    for j in range(cnt):
        r = D[q + 2 + j * 8: q + 2 + j * 8 + 8]
        srcoff = struct.unpack_from('<H', r, 2)[0]
        tgtseg, tgtoff = struct.unpack_from('<HH', r, 4)
        span = {0: 1, 1: 2, 2: 2, 3: 4}[r[0] & 3]
        tgt = (r[1] >> 2) & 3
        if tgt == 0:
            tstr = 'seg%d:0x%04x (internal)' % (tgtseg or segnum, tgtoff)
        elif tgt == 1:
            mod = mods[tgtseg - 1] if tgtseg - 1 < len(mods) else '?'
            nm = sysnames.get(mod, {}).get(tgtoff)
            tstr = 'IMPORT %s.%d %s' % (mod, tgtoff, '= ' + nm if nm else '(unnamed)')
        else:
            tstr = 'impname#%d/osfix' % tgt
        out.append((srcoff, r[0], span, tstr))
    return out

def exports(path, pat=None):
    ne, D, md, mods, rn, _ = load(path)
    for (o, seg, off, flags) in ne.exports():
        nm = rn.get(o, '')
        if pat and pat.lower() not in nm.lower():
            continue
        print('  ord %3d seg %2d off 0x%04x flags 0x%02x %s' % (o, seg, off, flags, nm))

def dis(path, segnum, start, end):
    ne, D, md, mods, rn, _ = load(path)
    fo = ne.segments[segnum - 1][1]
    code = D[fo + start: fo + end]
    fx = {o: (fl, sp, t) for (o, fl, sp, t) in fixups(path, segnum)}
    ins = list(md.disasm(code, start))
    # map fixup spans onto instruction starts
    fxat = {}
    for (o, fl, sp, t) in fixups(path, segnum):
        for i in ins:
            if i.address <= o < i.address + i.size:
                fxat.setdefault(i.address, []).append(t)
                break
    for i in ins:
        tag = '   ; ' + ' | '.join(fxat[i.address]) if i.address in fxat else ''
        print('  0x%04x: %-20s %s %s%s' % (i.address, i.bytes.hex(), i.mnemonic, i.op_str, tag))

def scan(path, segnum, hexbytes):
    ne, D, md, mods, rn, _ = load(path)
    fo, ln = ne.segments[segnum - 1][1], ne.segments[segnum - 1][2]
    pat = bytes.fromhex(hexbytes)
    seg = D[fo:fo + ln]
    hits = []
    i = seg.find(pat)
    while i != -1:
        hits.append(i)
        i = seg.find(pat, i + 1)
    for h in hits:
        print('  seg%d 0x%04x' % (segnum, h))
    print('  %d hits' % len(hits))

def calls(path, segnum, target):
    """near calls (E8 rel16) whose target == target (hex)."""
    ne, D, md, mods, rn, _ = load(path)
    fo, ln = ne.segments[segnum - 1][1], ne.segments[segnum - 1][2]
    seg = D[fo:fo + ln]
    tgt = int(target, 16)
    n = 0
    for i in range(len(seg) - 3):
        if seg[i] == 0xE8:
            rel = struct.unpack_from('<h', seg, i + 1)[0]
            if (i + 3 + rel) & 0xffff == tgt:
                print('  seg%d 0x%04x -> 0x%04x' % (segnum, i, tgt))
                n += 1
    print('  %d near-call sites' % n)

if __name__ == '__main__':
    mode = sys.argv[1]
    p = sys.argv[2]
    if mode == 'exports':
        exports(p, sys.argv[3] if len(sys.argv) > 3 else None)
    elif mode == 'dis':
        dis(p, int(sys.argv[3]), int(sys.argv[4], 16), int(sys.argv[5], 16))
    elif mode == 'scan':
        scan(p, int(sys.argv[3]), sys.argv[4])
    elif mode == 'calls':
        calls(p, int(sys.argv[3]), sys.argv[4])
    else:
        raise SystemExit('modes: exports/dis/scan/calls')
