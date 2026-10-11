#!/usr/bin/env python3
"""Parse NE fixup tables and resolve Borland 'lcall 0,0xffff' import thunks:
finds thunk site -> IMPORTEDORDINAL fixup -> (module, ordinal) -> resident name."""
import sys, struct

def load(path):
    d = open(path,'rb').read()
    ne = struct.unpack_from('<I', d, 0x3c)[0]
    w = lambda o: struct.unpack_from('<H', d, ne+o)[0]
    cseg, segtab = w(0x1c), w(0x22)
    align = d[ne+0x32] or 9
    segs = []
    for i in range(cseg):
        sfo, slen, fl, mn = struct.unpack_from('<HHBB', d, ne+segtab+i*8)
        segs.append(dict(num=i+1, file_off=sfo*(1<<align), raw_len=slen))
    # resident names: ord -> name
    rnamtab = w(0x26)
    names = {}
    p = rnamtab
    while d[ne+p] != 0:
        ln = d[ne+p]
        nm = d[ne+p+1:ne+p+1+ln].decode('latin1')
        ordl = w(p+1+ln)
        names[ordl] = nm
        p += 1+ln+2
    # module refs
    modref, imodref, cmod = w(0x28), w(0x2a), w(0x1e)
    mods = []
    for i in range(cmod):
        off = w(modref+i*2)
        ln = d[ne+imodref+off]
        mods.append(d[ne+imodref+off+1:ne+imodref+off+1+ln].decode('latin1'))
    # fixups per segment
    resnames_off = w(0x24)  # start of resource table? fixup table offsets come after segments
    fixups = {}
    # The fixup table offset for each segment is stored AFTER the segment table:
    # layout: segtab, [fixup tables in segment order]... Actually NE: entry table then segtab,
    # then fixup records sequentially; Borland stores a per-seg fixup offset table right after segtab.
    p = ne + segtab + cseg*8
    fixup_offsets = []
    for i in range(cseg):
        fixup_offsets.append(w((p - ne)//2*2 + i*2))  # placeholder
    # simpler: NE spec: after segment table comes the "resource table" at resnam (0x24)
    # and fixup tables are located via entries in the segment data? No: each segment's fixups
    # are found via the offset table that follows the segment table (word per segment).
    fixbase = ne + segtab + cseg*8
    foffsets = [struct.unpack_from('<H', d, fixbase + i*2)[0] for i in range(cseg)]
    # fixup records are concatenated starting at fixbase + 2*cseg? No: offsets are from start of fixup area = fixbase + 2*cseg
    fstart = fixbase + 2*cseg
    for i, fo in enumerate(foffsets):
        if fo == 0: continue
        q = fstart + fo
        cnt = struct.unpack_from('<H', d, q)[0]
        q += 2
        recs = []
        for j in range(cnt):
            src, flags = d[q], d[q+1]
            if flags & 0x0f == 0x05:  # IMPORTEDORDINAL
                imod = d[q+2]; iord = struct.unpack_from('<H', d, q+3)[0]
                recs.append((src, 'ord', imod, iord)); q += 5
            elif flags & 0x0f == 0x03:  # IMPORTEDNAME
                noff = struct.unpack_from('<H', d, q+2)[0]
                ln = d[ne+0]; nm = ''
                # name table for imports is at 'imodref' area? imported names follow modrefs; skip decode
                recs.append((src, 'name', noff)); q += 4
            else:
                # additive/internal/etc - variable size, bail conservatively
                recs.append((src, 'other', flags)); break
        fixups[i+1] = recs
    return d, ne, segs, names, mods, fixups

def thunk_targets(path, segname, off, nbytes=0x40):
    d, ne, segs, names, mods, fixups = load(path)
    v = int(segname, 16)
    n = (v-0x1000)//8 + 1
    seg = segs[n-1]
    fo = seg['file_off']
    # find lcall 0,0xffff sites in [off, off+nbytes)
    out = []
    for p in range(off, min(off+nbytes, seg['raw_len']-4)):
        if d[fo+p] == 0x9a and d[fo+p+1] == 0xff and d[fo+p+2] == 0xff and d[fo+p+3] == 0 and d[fo+p+4] == 0:
            # fixup for this instruction is at the seg field (p+3)
            rec = None
            for r in fixups.get(n, []):
                if r[0] == p+3:
                    rec = r
            if rec and rec[1] == 'ord':
                mod = mods[rec[2]-1]
                nm = names.get(rec[3], f'ord{rec[3]}')
                out.append((p, f"{mod}.{nm}"))
            elif rec:
                out.append((p, str(rec)))
            else:
                out.append((p, 'no-fixup'))
    return out

if __name__ == '__main__':
    path = sys.argv[1]
    segname = sys.argv[2]
    off = int(sys.argv[3], 16)
    nbytes = int(sys.argv[4], 16) if len(sys.argv) > 4 else 0x40
    for p, t in thunk_targets(path, segname, off, nbytes):
        print(f"  {segname}:{p:04x}  lcall -> {t}")
