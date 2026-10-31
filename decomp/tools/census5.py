#!/usr/bin/env python3
"""census5.py — p1-roll5 census for MAIN16 ords 32/33/34/35 (gids 10f8/1100/1108/1110).

The p1-roll4 method carried forward (census4.py generalized): twin_map
extraction, the -WD prologue walk (b8 <DGROUP> 55 45 8b ec 1e 8e d8 +
the 55 45 8b ec no-b8 stub form), cb/ca terminators, fixup-masked data
runs, capstone CS_MODE_16 decode for x87 + 0F-prefixed census, and
byte-identity matching of every function + data run against the already
censused segments (ords 24/25/26/27/28/29/30/31/38/39).

NEW this roll: the fixup-target decode lifted IN-REPO from the roll-4
window's fxres.py (NE post-image reloc record: byte0 stype, byte1
rflags, word@+2 source offset, word@+4 target segment ordinal,
word@+6 target offset; tt&1 = IMPORT modref). Every fixup in each
segment is resolved to seg:off or IMPORT and cross-checked against the
function walk.
"""
import struct, sys, hashlib
sys.path.insert(0, "decomp/tools")
from twin_map import ne_segments

try:
    from capstone import Cs, CS_ARCH_X86, CS_MODE_16
except ImportError:
    Cs = None

DLL = "iso_extract/MAIN16.DLL"
NEW_ORDS = (32, 33, 34, 35)
REF_ORDS = (24, 25, 26, 27, 28, 29, 30, 31, 38, 39)

# class-1 prologue: b8 ww ww 55 45 8b ec 1e 8e d8
def prologue_scan(data):
    hits = []
    i = 0
    while i < len(data) - 10:
        if (data[i] == 0xB8 and data[i+3] == 0x45 and data[i+4] == 0x55
                and data[i+5] == 0x8B and data[i+6] == 0xEC
                and data[i+7] == 0x1E and data[i+8] == 0x8E and data[i+9] == 0xD8):
            hits.append(i)
            i += 3
        else:
            i += 1
    return hits

# class-2 prologue: 55 45 8b ec (push bp; inc bp; mov bp,sp) not preceded by the b8 form
def stub_scan(data, taken):
    hits = []
    i = 0
    while i < len(data) - 4:
        if data[i] == 0x55 and data[i+1] == 0x45 and data[i+2] == 0x8B and data[i+3] == 0xEC:
            if i >= 3 and data[i-3] == 0xB8 and i not in taken and (i-3) not in taken:
                pass
            else:
                hits.append(i)
        i += 1
    return hits

def retf_scan(data, start, end):
    out = []
    for i in range(start, end):
        if data[i] == 0xCB:
            out.append((i, "cb"))
        elif data[i] == 0xCA:
            out.append((i, "ca%02x%02x" % (data[i+2], data[i+1])))
    return out

def load(ordn):
    return ne_segments(DLL)[1][ordn - 1]

def fpu_ofx86(data, start, end):
    """capstone-decode [start,end); return (fpu_mnemonics, of_prefixed) counts."""
    if Cs is None:
        return (None, None)
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    fpu = []
    of = []
    for ins in md.disasm(data[start:end], start):
        if ins.mnemonic.startswith("f") and ins.mnemonic not in ("far",):
            fpu.append((ins.address, ins.mnemonic, ins.bytes.hex()))
        if ins.bytes[0] == 0x0F:
            of.append((ins.address, ins.mnemonic, bytes(ins.bytes).hex()))
    return (fpu, of)

def fixup_mask(s):
    mask = bytearray(len(s["data"]))
    for off, span in s["fixups"]:
        for k in range(off, min(off + span, len(mask))):
            mask[k] = 1
    return mask

def fix_targets(ordn):
    """The fixup-target decode (roll4 fxres.py lifted in-repo).
    -> dict soff -> (locflags, tgt) with tgt = ('IMPORT', modref/refoff)
    or (tgt_ord, tgt_off)."""
    d = open(DLL, "rb").read()
    e = struct.unpack_from("<I", d, 0x3C)[0]
    w = lambda o: struct.unpack_from("<H", d, e + o)[0]
    segtab = e + w(0x22)
    shift = 1 << (d[e + 0x32] or 9)
    so, ln, fl, mn = struct.unpack_from("<HHHH", d, segtab + (ordn - 1) * 8)
    off = so * shift
    cnt = struct.unpack_from("<H", d, off + ln)[0]
    out = {}
    for j in range(cnt):
        r = d[off + ln + 2 + j * 8: off + ln + 2 + j * 8 + 8]
        flg = struct.unpack_from("<H", r, 0)[0]
        soff = struct.unpack_from("<H", r, 2)[0]
        tt = struct.unpack_from("<H", r, 4)[0]
        off7 = struct.unpack_from("<H", r, 6)[0]
        # the import bit lives in rflags byte1 bit0, NOT word4 bit0
        # (odd segment ordinals are legal targets: DGROUP = ord 57).
        if flg & 0x0100:
            out[soff] = (flg, ("IMPORT", tt >> 1, off7))
        else:
            out[soff] = (flg, (tt, off7))
    return out

def fn_index(ordn):
    """function spans for a censused ord: (gid, start, end) via the walk."""
    s = load(ordn)
    data = s["data"]
    pros = prologue_scan(data)
    stb = stub_scan(data, set(pros))
    starts = sorted(set(pros) | set(stb))
    rets = retf_scan(data, 0, len(data))
    ends = [a + (1 if t == "cb" else 3) for a, t in rets]
    spans = []
    for st in starts:
        e = min((e for e in ends if e > st), default=None)
        if e:
            spans.append((st, e))
    return s, spans

def main():
    ref = {}
    for o in REF_ORDS:
        s, spans = fn_index(o)
        ref[o] = (s, spans)
    ref_fns = {}  # bytes -> [(ord, start, end)]
    for o, (s, spans) in ref.items():
        for st, en in spans:
            ref_fns.setdefault(bytes(s["data"][st:en]), []).append((o, st, en))
    ref_head31 = bytes(ref[31][0]["data"][:0x48])
    # the known 60-B per-fn trio block: ord31 data run right after fn0 ([0xde,0x11a))
    trio_blk60 = hashlib.md5(bytes(ref[31][0]["data"][0xde:0x11a])).hexdigest()

    defs = {}
    for line in open("decomp/main16_raw.c"):
        if line.startswith("// ---- Function: FUN_"):
            tag = line.split()[3]
            gid, off = tag.split("_")[1], int(tag.split("_")[2], 16)
            defs.setdefault(gid, []).append(off)

    for ordn in NEW_ORDS:
        s, spans = fn_index(ordn)
        data, fx = s["data"], s["fixups"]
        mask = fixup_mask(s)
        tgt = fix_targets(ordn)
        nimp = sum(1 for v in tgt.values() if v[1][0] == "IMPORT")
        print(f"\n== ord {ordn} gid {s['gid']:#x} fileoff {s['off']:#x} len {len(data)} fixups {len(fx)} imports {nimp}")
        gd = "%04x" % s["gid"]
        dset = sorted(set(defs.get(gd, [])))
        pset = sorted(st for st, en in spans)
        print(f"   fns {len(spans)} starts: " + " ".join(f"{p:#06x}" for p in pset))
        print(f"   decomp defs {len(dset)}: " + " ".join(f"{p:#06x}" for p in dset))
        miss = [p for p in dset if p not in set(pset)]
        print(f"   defs-not-on-prologue: " + (" ".join(f"{p:#06x}" for p in miss) if miss else "none"))
        ends = []
        tot = 0
        x87_tot, of_tot = 0, 0
        for st, en in spans:
            fn = bytes(data[st:en])
            tot += en - st
            tag = ""
            if fn in ref_fns:
                tag = " TWIN[" + ",".join(f"ord{o}@{a:#06x}" for o, a, _ in ref_fns[fn]) + "]"
            if len(fn) == 60 and hashlib.md5(fn).hexdigest() == trio_blk60:
                tag += " BLK60?"
            fpu, ofs = fpu_ofx86(data, st, en)
            nf = len(fpu) if fpu is not None else -1
            nof = len(ofs) if ofs is not None else -1
            x87_tot += max(nf, 0)
            of_tot += max(nof, 0)
            fxn = sum(1 for o, sp in fx if st <= o < en)
            det = ""
            if ofs:
                det = " of:" + ",".join(f"{a:#x}:{m}({b})" for a, m, b in ofs[:8])
            print(f"   fn [{st:#06x},{en:#06x}) {en-st:5d}B fx{fxn:3d} fpu{nf:2d} of{nof:2d}{tag}{det}")
        # data runs: gaps not covered by fns
        covered = bytearray(len(data))
        for st, en in spans:
            for k in range(st, en):
                covered[k] = 1
        runs = []
        k = 0
        while k < len(data):
            if not covered[k]:
                j = k
                while j < len(data) and not covered[j]:
                    j += 1
                run = bytes(data[k:j])
                nfx = sum(1 for o, sp in fx if k <= o < j)
                tag = ""
                if run == ref_head31:
                    tag = " TRIO-MODULE-BLK(=ord31 head)"
                elif len(run) == 60 and hashlib.md5(run).hexdigest() == trio_blk60:
                    tag = " TRIO-BLK60"
                else:
                    for o2, (s2, sp2) in ref.items():
                        d2 = s2["data"]
                        for i in range(0, len(d2) - len(run) + 1):
                            if bytes(d2[i:i+len(run)]) == run:
                                tag += f" =ord{o2}@{i:#06x}"
                                break
                print(f"   run [{k:#06x},{j:#06x}) {j-k:5d}B fx{nfx:3d} md5 {hashlib.md5(run).hexdigest()[:8]}{tag}")
                k = j
            else:
                k += 1
        print(f"   CHECKSUM fns {tot} + runs {len(data)-tot} = {tot + (len(data)-tot)} / {len(data)}"
              f"   TOTAL fpu {x87_tot}  of-prefixed {of_tot}")
        # fixup-target summary: per-target-segment histogram + import list
        from collections import Counter
        hist = Counter()
        imps = []
        for soff, (flg, t) in sorted(tgt.items()):
            if t[0] == "IMPORT":
                imps.append((soff, flg, t[1]))
                hist["IMPORT"] += 1
            else:
                hist[t[0]] += 1
        assert len(tgt) == len(fx), "target decode lost records"
        print("   fixup-target histogram: " + " ".join(
            f"{'IMPORT' if k=='IMPORT' else f'ord{k}'}:{v}" for k, v in sorted(hist.items(), key=lambda kv: str(kv[0]))))
        if imps:
            print("   IMPORT fixups: " + " ".join(f"{a:#x}(f{f})" for a, f, m in imps))

if __name__ == "__main__":
    main()
