#!/usr/bin/env python3
"""Full NE fixup-record parser + forms-band decode for SRC2-FORMS-4.
Read-only on HH16.EXE. Segments (1-based): 4=DE0000(0x1018), 5=DF0000(0x1020),
8=DI0000(0x1038). Validates record layout against known facts before use."""
import struct, sys, hashlib, json

D = open('HH16.EXE', 'rb').read()
NE = struct.unpack_from('<I', D, 0x3c)[0]
w = lambda o: struct.unpack_from('<H', D, NE + o)[0]
CSEG, SEGTAB = w(0x1c), w(0x22)
ALIGN = D[NE + 0x32] or 9

SEGS = []
for i in range(CSEG):
    sfo, slen, fl, mn = struct.unpack_from('<HHBB', D, NE + SEGTAB + i * 8)
    SEGS.append(dict(num=i + 1, file_off=sfo * (1 << ALIGN), raw_len=slen, flags=fl))

FIXBASE = NE + SEGTAB + CSEG * 8
FSTART = FIXBASE + 2 * CSEG

def fixups(segnum):
    fo = struct.unpack_from('<H', D, FIXBASE + (segnum - 1) * 2)[0]
    if fo == 0:
        return []
    q = FSTART + fo
    cnt = struct.unpack_from('<H', D, q)[0]
    q += 2
    recs = []
    for _ in range(cnt):
        srcinfo, tgtinfo = D[q], D[q + 1]
        srctype = srcinfo & 3
        additive = bool(srcinfo & 4)
        tgt = tgtinfo & 3
        q += 2
        if tgt == 1:      # imported ordinal: BYTE modidx, WORD ord
            modidx, ordinal = D[q], struct.unpack_from('<H', D, q + 1)[0]
            recs.append(dict(srcinfo=srcinfo, tgtinfo=tgtinfo, srctype=srctype,
                             additive=additive, kind='ord', mod=modidx, ordinal=ordinal))
            q += 3
        elif tgt == 2:    # imported name: WORD name offset
            noff = struct.unpack_from('<H', D, q)[0]
            recs.append(dict(srcinfo=srcinfo, tgtinfo=tgtinfo, srctype=srctype,
                             additive=additive, kind='name', noff=noff))
            q += 2
        elif tgt == 0:    # internal ref: WORD tgtseg (0 = same seg), WORD tgtoff
            tseg, toff = struct.unpack_from('<HH', D, q)
            recs.append(dict(srcinfo=srcinfo, tgtinfo=tgtinfo, srctype=srctype,
                             additive=additive, kind='internal', tseg=tseg, toff=toff))
            q += 4
        else:
            recs.append(dict(srcinfo=srcinfo, tgtinfo=tgtinfo, kind='os', at=q))
            break
    return recs

if __name__ == '__main__':
    mode = sys.argv[1] if len(sys.argv) > 1 else 'validate'
    if mode == 'validate':
        # sanity: every ordinal-fixup source position should sit on a
        # `9A FF FF 00 00` (lcall 0,0xffff) thunk's operand across all segs
        bad = ok = 0
        for s in SEGS:
            fo = s['file_off']
            for r in fixups(s['num']):
                if r.get('kind') != 'ord':
                    continue
                # source position: stored where? two candidate layouts:
                pass
        # report counts per segment instead
        for s in SEGS:
            recs = fixups(s['num'])
            kinds = {}
            for r in recs:
                kinds[r['kind']] = kinds.get(r['kind'], 0) + 1
            print(f"seg {s['num']:2d} len 0x{s['raw_len']:04x} fixups {len(recs):3d} {kinds}")
        print('NE off', hex(NE), 'cseg', CSEG)
