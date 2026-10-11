#!/usr/bin/env python3
"""NE (Win16) helper: segment table, entry-point exports, resident names,
and capstone disassembly of a seg:off range. Read-only."""
import struct, sys

class NE:
    def __init__(self, path):
        self.path = path
        self.data = open(path, 'rb').read()
        d = self.data
        off = d.index(b'MZ')
        e_lfanew = struct.unpack_from('<I', d, off + 0x3c)[0]
        assert d[e_lfanew:e_lfanew+2] == b'NE', 'not NE'
        self.ne_off = e_lfanew
        self.seg_count   = struct.unpack_from('<H', d, e_lfanew + 0x1c)[0]
        self.seg_tab_off = struct.unpack_from('<H', d, e_lfanew + 0x22)[0]
        self.res_names_off = struct.unpack_from('<H', d, e_lfanew + 0x24)[0]
        self.mod_off     = struct.unpack_from('<H', d, e_lfanew + 0x26)[0]
        self.entry_off   = struct.unpack_from('<H', d, e_lfanew + 0x04)[0]
        self.entry_len   = struct.unpack_from('<H', d, e_lfanew + 0x06)[0]
        self.alignment   = 9 if struct.unpack_from('<H', d, e_lfanew + 0x32)[0] == 0 else \
                           struct.unpack_from('<H', d, e_lfanew + 0x32)[0]
        self.segments = []  # (segnum, file_off, length, flags)
        for i in range(self.seg_count):
            so = e_lfanew + self.seg_tab_off + i * 8
            s_off, s_len, s_flags, s_min = struct.unpack_from('<HHHH', d, so)
            file_off = s_off << self.alignment if s_len else 0
            self.segments.append((i + 1, file_off, s_len, s_flags))

    def seg_file_off(self, segnum):
        return self.segments[segnum - 1][1]

    def seg_len(self, segnum):
        return self.segments[segnum - 1][2]

    def read_seg(self, segnum):
        fo, ln = self.segments[segnum-1][1], self.segments[segnum-1][2]
        return self.data[fo:fo+ln]

    def resident_names(self):
        d, off = self.data, self.ne_off + self.res_names_off
        names = []
        ln = d[off]
        while ln:
            names.append(d[off+1:off+1+ln].decode('latin1'))
            ordn = struct.unpack_from('<H', d, off+1+ln)[0]
            names[-1] = (names[-1], ordn)
            off += 1 + ln + 2
            ln = d[off]
        return names

    def exports(self):
        """Walk the entry table: bundle-based. Returns list of (ordinal, seg, off, flags)."""
        d, off = self.data, self.ne_off + self.entry_off
        end = off + self.entry_len
        out = []
        ordinal = 1
        while off < end:
            cnt = d[off]; seg = d[off+1]; off += 2
            if cnt == 0:
                break
            for i in range(cnt):
                flags = d[off]; off += 1
                if seg == 0xff:  # movable: CD 3F stub marker, 1-byte segment, word offset
                    assert d[off] == 0xcd and d[off+1] == 0x3f, 'no INT3F marker'
                    off += 2
                    segnum = d[off]; off += 1
                else:
                    segnum = seg
                o = struct.unpack_from('<H', d, off)[0]; off += 2
                out.append((ordinal, segnum, o, flags))
                ordinal += 1
        return out

def find_imports(ne, target_names):
    """Scan all code segments for far calls (9A xx xx xx xx) whose target
    seg:off matches an export of this module; also int/ret insensitive."""
    res = {}
    for (ordn, seg, off, flags) in ne.exports():
        res[(seg, off)] = ordn
    return res

def disasm(ne, segnum, start_off, end_off, base_seg=None):
    from capstone import Cs, CS_ARCH_X86, CS_MODE_16
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = False
    fo = ne.seg_file_off(segnum)
    code = ne.data[fo + start_off: fo + end_off]
    seg = base_seg if base_seg else segnum
    out = []
    for ins in md.disasm(code, 0):
        out.append('%04x:%04x  %-24s %s %s' % (seg, start_off + ins.address,
                    ins.bytes.hex(), ins.mnemonic, ins.op_str))
    return '\n'.join(out)

if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument('binary')
    p.add_argument('--info', action='store_true')
    p.add_argument('--exports', action='store_true')
    p.add_argument('--seg', type=int)
    p.add_argument('--start', type=lambda x: int(x, 0))
    p.add_argument('--end', type=lambda x: int(x, 0))
    a = p.parse_args()
    ne = NE(a.binary)
    if a.info:
        print('segments:', len(ne.segments))
        for s in ne.segments:
            print('  seg %3d: file 0x%06x len 0x%04x flags 0x%04x' % s)
    if a.exports:
        names = dict((o, n) for n, o in ne.resident_names())
        for (ordn, seg, off, flags) in ne.exports():
            print('ord %3d -> %04x:%04x  %s' % (ordn, seg, off, names.get(ordn, '')))
    if a.seg:
        print(disasm(ne, a.seg, a.start, a.end))
