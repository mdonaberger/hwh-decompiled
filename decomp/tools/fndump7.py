#!/usr/bin/env python3
"""fndump7.py — hh16-p1-roll1 annotated per-function verification for
HH16.EXE ords 2-8 (gids 1008/1010/1018/1020/1028/1030/1038). fndump6's
role on the EXE side (NOT a mutation of fndump6.py).

Walk = census7.fn_index (class-1E/2E/near forms, far/near end-type
law). ARTIFACTS maps (ord, walk-span start) -> verified true end for
the retf-operand-swallowed walk terminators (the roll-6/7 class):
each row here is linear-decoded clean from its prologue to an
instruction-boundary retf/ret; the census (census7) stands AS MEASURED
(the walk law) — artifacts name the true spans for the drafts.

Per span it prints: form class (1E/2E/N), size, fixup targets, decomp
FUN tag when the start is one, the capstone CS_MODE_16 linear decode
end, and ARTIFACT? when the decode reaches a retf/ret boundary BEFORE
the byte-scan end (end byte was an operand). Full decode with inline
`FX->seg:off` annotations prints for artifact rows and with -v.

Usage: python3 decomp/tools/fndump7.py <ord> [ord...]  (-v for full decode)
"""
import struct, sys

sys.path.insert(0, "decomp/tools")
import census7
from twin_map import ne_segments
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

EXE = "iso_extract/HH16.EXE"

# verified true ends for the operand-swallowed walk terminators
# (hh16-p1-roll1: twelve rows, each linear-decoded clean from its
# prologue to an instruction-boundary retf; every true range contains
# NO other walk start; the swallowed terminator bytes are the classic
# operand classes — `68 ca 01` push-imm16, `8d 46 ca`/`8d 86 cc fe`
# lea disp8/disp16, `7f ca` jcc rel8, `0f 8f cb fe` jcc rel16,
# `a1 ca 10` mov ax,[moffs], `e8 cb fd`/`e8 c3 ..` call rel16)
ARTIFACTS = {
    (2, 0x003D): 0x00EE,  # 68 ca 01 push imm16 swallow; true 177 B
    (2, 0x04CC): 0x05C6,  # 68 ca 06 + 16 8d 86 cc fe swallow; true 250 B
    (3, 0x2A09): 0x2A88,  # 16 8d 46 ca 50 9a swallow; true 127 B
    (4, 0x0717): 0x0B0F,  # 16 8d 46 ca 50 6a 00 swallow; true 1016 B
    (4, 0x15F9): 0x1648,  # e8 cb fd call-operand swallow; true 79 B
                          # (FUN_1018_15f9: decomp corroborates)
    (4, 0x1A9E): 0x1B5D,  # 77 02 7f ca jg-operand swallow; true 191 B
    (5, 0x3561): 0x35D6,  # f8 00 7f ca swallow; true 117 B (residue
                          # [0x35d0,0x35d6) = epilogue 5e 8d 66 fe 1f 5d 4d cb)
    (5, 0x3B1F): 0x3BA7,  # 46 fa a1 ca 10 mov-moffs swallow; true 136 B
    (7, 0x0A34): 0x0BC0,  # 0f 8f cb fe long-jcc swallow; true 396 B
                          # (FUN_1030_0a34: decomp corroborates)
    (7, 0x0BE4): 0x0ED2,  # 04 89 56 ca swallow; true 750 B
                          # (FUN_1030_0be4: decomp corroborates)
    (7, 0x1378): 0x18C4,  # 29 ff 76 ca swallow; true 1356 B
                          # (FUN_1030_1378: decomp corroborates)
    (7, 0x1B58): 0x1DF3,  # f2 89 56 ca swallow; true 667 B
}


def walk(ordn):
    """census7 spans with this roll's verified artifact ends applied."""
    s, spans = census7.fn_index(ordn)
    out = []
    for st, en, cls in spans:
        out.append((st, ARTIFACTS.get((ordn, st), en), cls))
    return s, out


def fix_targets(ordn):
    return census7.fix_targets(ordn)


CUR_ORD = None
VERBOSE = False


def decode_end(data, st):
    """Linear decode from st; return (end_of_last_instruction, kind)
    where kind is the boundary mnemonic class at the end, or
    (None, reason) if the decode dies."""
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    end = None
    kind = None
    try:
        for ins in md.disasm(bytes(data[st:]), st):
            end = ins.address + ins.size
            kind = ins.mnemonic
            if ins.mnemonic in ("retf", "ret", "retf imm", "ret imm"):
                break
    except Exception as ex:
        return (end, "err:%s" % ex)
    return (end, kind)


def main():
    global CUR_ORD, VERBOSE
    argv = [a for a in sys.argv[1:] if a != "-v"]
    VERBOSE = "-v" in sys.argv
    segs = ne_segments(EXE)[1]
    for a in argv:
        ordn = int(a)
        CUR_ORD = ordn
        s, spans = walk(ordn)
        data = s["data"]
        tgt = fix_targets(ordn)
        dset = {}
        for line in open("decomp/hh16_raw.c"):
            if line.startswith("// ---- Function: FUN_"):
                tag = line.split()[3]
                g2, off2 = tag.split("_")[1], int(tag.split("_")[2], 16)
                dset.setdefault(g2, []).append(off2)
        gd = "%04x" % s["gid"]
        defs = sorted(set(dset.get(gd, [])))
        print(f"\n== ord {ordn} gid {s['gid']:#x} {len(spans)} spans "
              f"(ARTIFACTS applied: {sum(1 for st, en, c in census7.fn_index(ordn)[1] if ARTIFACTS.get((ordn, st), en) != en)})")
        for st, en, cls in spans:
            fn = bytes(data[st:en])
            dend, dkind = decode_end(data, st)
            tag = ""
            if st in defs:
                tag = f" FUN_{gd}_{st:04x}"
            note = ""
            if dend is not None and dend != en:
                note = f" ARTIFACT? decode-end {dend:#06x} ({dkind}) != span-end {en:#06x}"
            fxn = sum(1 for o, sp in s["fixups"] if st <= o < en)
            print(f" fn [{st:#06x},{en:#06x}) {en-st:5d}B {cls} fx{fxn:3d}{tag}{note}")
            if VERBOSE or note:
                md = Cs(CS_ARCH_X86, CS_MODE_16)
                md.skipdata = True
                for ins in md.disasm(fn, st):
                    note2 = ""
                    if ins.address in tgt:
                        flg, t = tgt[ins.address]
                        note2 = f"   ; FX flg={flg:#06x} -> " + (
                            f"IMPORT mod{t[1]} ord{t[2]}" if t[0] == "IMPORT"
                            else f"ord{t[0]}:{t[1]:#06x}")
                    print(f"   {ins.address:#06x}: {bytes(ins.bytes).hex():<20s} {ins.mnemonic} {ins.op_str}{note2}")
                    if ins.address + ins.size >= en:
                        break


if __name__ == "__main__":
    main()
