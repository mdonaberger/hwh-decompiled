#!/usr/bin/env python3
"""Round-77 residual-marker sweep: resolve HH16/MAIN16 ordinal-import
fixups to API NAMES using the in-repo Windows 3.1 system DLLs
(.vm/win31/Win/WINDOWS/SYSTEM/{KRNL286,GDI,USER,MMSYSTEM,WIN87EM,...}).
Each DLL's NE resident-name table maps export name -> ordinal; the app
side's fixup records map (modref, ordinal) -> target. Join = the byte
law for every "[INFERENCE] import-class" marker.
Read-only on every file it touches."""
import struct, sys, types

W31 = '.vm/win31/Win/WINDOWS/SYSTEM'
sys.path.insert(0, 'scripts')
from ne_disasm import NE

def export_names(path):
    """{ordinal: name} from the NE resident + nonresident name tables."""
    d = open(path, 'rb').read()
    NE = struct.unpack_from('<I', d, 0x3c)[0]
    w = lambda o: struct.unpack_from('<H', d, NE + o)[0]
    out = {}
    # resident names: offset 0x26
    off = NE + w(0x26)
    ln = d[off]
    while ln:
        name = d[off+1:off+1+ln].decode('latin1')
        ordn = struct.unpack_from('<H', d, off+1+ln)[0]
        out.setdefault(ordn, name)
        off += 1 + ln + 2
        ln = d[off]
    # nonresident names: offset 0x2c, FILE-relative
    nr = struct.unpack_from('<I', d, NE + 0x2c)[0]
    if nr:
        off = nr
        ln = d[off]
        while ln:
            name = d[off+1:off+1+ln].decode('latin1')
            ordn = struct.unpack_from('<H', d, off+1+ln)[0]
            out.setdefault(ordn, name)
            off += 1 + ln + 2
            ln = d[off]
    return out

def modrefs(path):
    """[(name, ...)] from the app-side NE modref/import-name tables."""
    d = open(path, 'rb').read()
    NE = struct.unpack_from('<I', d, 0x3c)[0]
    w = lambda o: struct.unpack_from('<H', d, NE + o)[0]
    modref, imodref, cmod = w(0x28), w(0x2a), w(0x1e)
    mods = []
    for i in range(cmod):
        off = struct.unpack_from('<H', d, NE + modref + i * 2)[0]
        o = NE + imodref + off
        mods.append(d[o+1:o+1+d[o]].decode('latin1'))
    return mods

def seg_fixups(path, num):
    """The proven 8-byte-record fixup parser (tmp/forms_decode.py layout)."""
    d = open(path, 'rb').read()
    NE = struct.unpack_from('<I', d, 0x3c)[0]
    w = lambda o: struct.unpack_from('<H', d, NE + o)[0]
    CSEG, SEGTAB = w(0x1c), w(0x22)
    ALIGN = d[NE + 0x32] or 9
    sfo, slen, fl, mn = struct.unpack_from('<HHBB', d, NE + SEGTAB + (num - 1) * 8)
    fo = sfo * (1 << ALIGN)
    q = fo + slen
    cnt = struct.unpack_from('<H', d, q)[0]
    out = []
    for j in range(cnt):
        r = d[q + 2 + j * 8: q + 2 + j * 8 + 8]
        out.append((struct.unpack_from('<H', r, 2)[0], r[0],
                    struct.unpack_from('<H', r, 4)[0],
                    struct.unpack_from('<H', r, 6)[0]))
    return out

TABLES = {}
DLL_FILES = dict(KERNEL='KRNL386.EXE', GDI='GDI.EXE', USER='USER.EXE',
                 MMSYSTEM='MMSYSTEM.DLL', DDEML='DDEML.DLL',
                 COMMDLG='COMMDLG.DLL', WIN87EM='WIN87EM.DLL', SHELL='SHELL.DLL')

def tables():
    if not TABLES:
        for mod, fn in DLL_FILES.items():
            try:
                TABLES[mod] = export_names('%s/%s' % (W31, fn))
            except Exception as e:
                print('# WARN: %s: %s' % (mod, e), file=sys.stderr)
    return TABLES

def resolve(mod, ordinal):
    t = tables()
    return t.get(mod, {}).get(ordinal)

if __name__ == '__main__':
    mode = sys.argv[1] if len(sys.argv) > 1 else 'all'
    if mode in ('all', 'tables'):
        t = tables()
        for mod in sorted(t):
            print('== %s: %d named exports (ord range %d..%d)' %
                  (mod, len(t[mod]), min(t[mod]), max(t[mod])))
    if mode in ('all', 'apps'):
        for app in ('HH16.exe', 'iso_extract/MAIN16.DLL'):
            mods = modrefs(app)
            print('== %s modrefs: %s' % (app, mods))
            nseg = 57 if 'MAIN16' in app else 43
            seen = {}
            for num in range(1, nseg + 1):
                for (soff, flags, tseg, toff) in seg_fixups(app, num):
                    # import records: modidx > 0 and beyond the seg count
                    if 0 < tseg <= len(mods) and tseg > nseg:
                        pass
                    seen.setdefault((tseg, toff), []).append((num, soff, flags))
            for (tseg, toff), sites in sorted(seen.items()):
                if 0 < tseg <= len(mods):
                    name = resolve(mods[tseg - 1], toff)
                    where = ['s%d@0x%04x(f=%02x)' % s for s in sites[:6]]
                    print('  %s.%d -> %s  %s%s' % (mods[tseg - 1], toff,
                          name or '?', ' '.join(where), ' ...' if len(sites) > 6 else ''))
