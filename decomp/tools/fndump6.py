#!/usr/bin/env python3
"""fndump6.py — p1-roll6 annotated per-function dumps for MAIN16 ords
36/37/40/41/42/43 (gids 1118/1120/1138/1140/1148/1150).

The census6 walk (census5 method) PLUS the eleven retf-scan operand
artifacts resolved host-side (linear disassembly from the containing
instruction's anchor; exactly one `5d 4d c?` candidate per span — the
roll-5 §0 class, ord42 span27 included). ARTIFACTS maps walk-span start
-> verified true end.

Per span it prints: prologue form (b8-DGROUP class-1 / 55-stub class-2),
size, fixup targets, decomp def tag, and the capstone CS_MODE_16 decode
(skipdata) with inline `FX->seg:off` annotations at every fixup source.

Usage: python3 decomp/tools/fndump6.py <ord> [ord...] > dump.txt
"""
import struct, sys

sys.path.insert(0, "decomp/tools")
import census6
from twin_map import ne_segments
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

DLL = "iso_extract/MAIN16.DLL"

# verified true ends for the operand-swallowed walk terminators
# (roll-6 §0: the eleven roll-6a rows + six new rows resolved host-side
# this window — ord44 x5, ord45 x1; every one linear-decodes cleanly
# from its prologue to an instruction-boundary retf)
ARTIFACTS = {
    (37, 0x0280): 0x05EE,  # c7 46 ca 00 00 imm16 swallow; true 878 B
    (40, 0x02D2): 0x075F,  # 26 c7 07 cb 26 imm16 swallow; true 1165 B
    (40, 0x07BF): 0x0A6F,  # same class; true 688 B
    (40, 0x0DB2): 0x111D,  # 89 46 ca disp8 swallow; true 875 B
    (40, 0x1213): 0x1395,  # 66 89 46 c8 + ff 76 ca; true 386 B
    (40, 0x1395): 0x1B6C,  # 89 56 ca swallow; true 2007 B
    (40, 0x2200): 0x2446,  # 89 56 ca swallow; true 582 B
    (42, 0x02F8): 0x0D67,  # 89 56 ca swallow; true 2671 B
    (42, 0x0D8B): 0x0EEB,  # 89 56 ca swallow; true 352 B
    (42, 0x1B16): 0x1DB5,  # 89 56 ca swallow; true 671 B
    (42, 0x2A4A): 0x2A89,  # 89 56 ca swallow; true 63 B (setter family)
    (44, 0x02EA): 0x0B6A,  # 89 46 ca swallow; true 2176 B (the run
                           # [0x03ac,0x0b6a) is wholly continuation)
    (44, 0x0F84): 0x105E,  # 89 46 ca swallow; true 218 B (66-B data
                           # residue [0x105e,0x10a0))
    (44, 0x22E2): 0x2401,  # c6 46 cb 00 disp8 swallow; true 287 B
    (44, 0x24F1): 0x2A1C,  # 89 46 c8 swallow; true 1323 B
    (44, 0x3365): 0x393A,  # 66 8b 46 ca swallow; true 1493 B (132-B
                           # residue [0x393a,0x39be))
    (45, 0x05A9): 0x07EB,  # 66 c7 46 ca imm32 swallow; true 578 B
                           # (36-B residue [0x07eb,0x080f))
    # --- p1-roll7 (ords 46-56): every row linear-decoded clean from
    # its prologue to an instruction-boundary `8d 66 fe 1f 5d 4d cb`
    # epilogue retf (the RTL8 leave-form tail).
    (47, 0x025C): 0x05D8,  # 89 46 ca swallow; true 892 B (66-B
                           # pointer-table residue [0x05d8,0x061a))
    (47, 0x0F8F): 0x0FF6,  # e8 ca 08 call-operand swallow; true
                           # 103 B (12-B residue [0x0fea,0x0ff6))
    (47, 0x18B3): 0x18F9,  # je 0x18f3 exit-block swallow; true
                           # 70 B (6-B tail =ord24@0x0eee)
    (47, 0x18F9): 0x1AA7,  # swallow; true 526 B (220-B run
                           # [0x19cb,0x1aa7) wholly continuation)
    (47, 0x203D): 0x2101,  # swallow; true 196 B (15-B not-found
                           # tail [0x20f2,0x2101))
    (48, 0x025C): 0x0308,  # swallow; true 172 B
    (48, 0x1C38): 0x1CD0,  # swallow; true 152 B
    (48, 0x156C): 0x1A2E,  # 66 89 46 ca swallow; true 1218 B (the
                           # walk run [0x179f,0x1a2e) wholly continuation)
    (49, 0x1919): 0x1A26,  # swallow; true 269 B (116-B pointer-table
                           # residue [0x1a26,0x1a9a))
    (50, 0x0334): 0x06C6,  # swallow; true 914 B (216-B residue
                           # [0x06c6,0x079e))
    (50, 0x21D4): 0x2356,  # swallow; true 386 B (82-B residue
                           # [0x2356,0x23a8))
    (51, 0x0442): 0x05A0,  # swallow; true 350 B
    (51, 0x0B4D): 0x0C03,  # swallow; true 182 B
    (51, 0x1062): 0x10C2,  # swallow; true 96 B
    (51, 0x10C2): 0x1126,  # swallow; true 100 B
    (51, 0x1A5A): 0x1BE4,  # swallow; true 394 B
    (51, 0x1BE4): 0x1DE1,  # swallow; true 509 B
    (52, 0x0833): 0x0A0B,  # swallow; true 472 B (54-B residue
                           # [0x0a0b,0x0a41))
    (52, 0x1662): 0x1708,  # swallow; true 166 B (7-B orphan-epilogue
                           # stub [0x1701,0x1708) + 486-B continuation
                           # block [0x1708,0x18f2) after it)
    (54, 0x025C): 0x05C3,  # swallow; true 871 B
}


def walk(data):
    pros, i = [], 0
    while i < len(data) - 10:
        if (data[i] == 0xB8 and data[i + 3] == 0x45 and data[i + 4] == 0x55
                and data[i + 5] == 0x8B and data[i + 6] == 0xEC
                and data[i + 7] == 0x1E and data[i + 8] == 0x8E
                and data[i + 9] == 0xD8):
            pros.append(i)
            i += 3
        else:
            i += 1
    stb, i = [], 0
    while i < len(data) - 4:
        if data[i] == 0x55 and data[i + 1] == 0x45 and data[i + 2] == 0x8B \
                and data[i + 3] == 0xEC:
            if not (i >= 3 and data[i - 3] == 0xB8 and i not in pros
                    and (i - 3) not in pros):
                stb.append(i)
        i += 1
    starts = sorted(set(pros) | set(stb))
    rets = [(i, 1) for i in range(len(data)) if data[i] == 0xCB]
    rets += [(i, 3) for i in range(len(data)) if data[i] == 0xCA]
    spans = []
    for st in starts:
        cands = [a + w for a, w in rets if a > st]
        if cands:
            spans.append((st, min(cands)))
    # apply verified artifact ends
    out = []
    for st, en in spans:
        out.append((st, ARTIFACTS.get((CUR_ORD, st), en)))
    return out


def fix_targets(ordn):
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
        if flg & 0x0100:
            out[soff] = ("IMPORT", tt >> 1, off7)
        else:
            out[soff] = (tt, off7)
    return out


CUR_ORD = None


def main():
    global CUR_ORD
    ords = [int(a) for a in sys.argv[1:]] or [36, 37, 40, 41, 42, 43]
    _, segs = ne_segments(DLL)
    defs = {}
    for line in open("decomp/main16_raw.c"):
        if line.startswith("// ---- Function: FUN_"):
            tag = line.split()[3]
            gid, off = tag.split("_")[1], int(tag.split("_")[2], 16)
            defs.setdefault(gid, set()).add(off)

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.skipdata = True

    for ordn in ords:
        CUR_ORD = ordn
        s = segs[ordn - 1]
        data = bytes(s["data"])
        fx = s["fixups"]
        fxmap = {}
        for off, span in fx:
            fxmap.setdefault(off, []).append(span)
        tgt = fix_targets(ordn)
        gd = "%04x" % s["gid"]
        print(f"\n##### ord {ordn} gid {s['gid']:#x} fileoff {s['off']:#x} "
              f"len {len(data)} fixups {len(fx)}")
        spans = walk(data)
        if ordn in (55, 56):
            # class-3 prologue walk (census6.walk3): `45 55 8b ec` far
            # frames + bare `55 8b ec` near frames + decomp defs not on
            # either form (frameless helpers / EH thunks / tail stubs)
            spans = [(st, en) for st, en, _ in census6.walk3(data, defs.get(gd, set()))]
            spans.sort()
        for st, en in spans:
            form = "b8"
            b8t = ""
            if data[st] == 0x55:
                form = "stub"
            elif data[st] == 0x45:
                form = "cls3"   # inc bp; push bp; mov bp,sp
            else:
                ftgt = tgt.get(st + 1)
                if ftgt and ftgt[0] != "IMPORT":
                    b8t = f" DGROUP@{ftgt[1]:#06x}"
                elif ftgt:
                    b8t = " IMPORT?"
            dtag = ""
            if st in defs.get(gd, ()):
                dtag = f"  decomp FUN_{gd}_{st:04x}"
            twin_hint = "CHK?" if en - st == 21 and data[st] == 0x55 else ""
            print(f"\n== ord{ordn} fn [{st:#06x},{en:#06x}) {en-st}B "
                  f"form={form}{b8t} fx={sum(1 for o, _ in fx if st <= o < en)}"
                  f"{dtag} {twin_hint}")
            for ins in md.disasm(data[st:en], st):
                note = ""
                for fo in range(ins.address, ins.address + ins.size):
                    if fo in fxmap:
                        t = tgt.get(fo)
                        if t and t[0] != "IMPORT":
                            note += f"  ; FX@{fo:#06x}->ord{t[0]}:{t[1]:#06x}"
                        elif t:
                            note += f"  ; FX@{fo:#06x}->IMPORT({t[1]})"
                raw = data[ins.address:ins.address + ins.size].hex()
                print(f"  {ins.address:#06x}: {raw:<20} {ins.mnemonic:<8} "
                      f"{ins.op_str}{note}")


if __name__ == "__main__":
    main()
