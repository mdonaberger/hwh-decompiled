#!/usr/bin/env python3
"""dis_zone.py — capstone decode of a MAIN16 seg27 zone AND of an APPC OBJ
_TEXT image, side by side, for divergence classification.

Usage:
  python3 dis_zone.py <ZLO_HEX> <ZHI_HEX> [OBJNAME]   # e.g. 075a 07e5 MNE075A
Prints target instructions (with fixup-masked operand marks) and, when an
OBJ is given, module _TEXT instructions, each annotated with its aligned
target offset (module starts at zlo).
"""
import re
import sys

sys.path.insert(0, "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/src2/tools")
import omf_match as OM
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

WORK = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/.vm/work/APPC"
TPATH, TORD = "iso_extract/MAIN16.DLL", 27


def fixup_ranges(data_len):
    _, fixups, _ = OM.ne_seg_with_fixups(TPATH, TORD)
    return fixups


def decode(code, base, label, fixups):
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    for ins in md.disasm(code, base):
        masked = any(off <= ins.address < off + span for off, span in fixups)
        print(f"  {ins.address:04x}: {ins.bytes.hex():<14s} {ins.mnemonic:<8s} "
              f"{ins.op_str:<28s}{' [TMSK]' if masked else ''}")


def main():
    zlo, zhi = (int(x, 16) for x in sys.argv[1:3])
    objname = sys.argv[3] if len(sys.argv) > 3 else None
    data, fixups, _ = OM.ne_seg_with_fixups(TPATH, TORD)
    zone = data[zlo:zhi]
    zfix = [(off - zlo, span) for off, span in fixups
            if zlo <= off < zhi or (off < zlo and off + span > zlo)]
    print(f"== target seg27 [0x{zlo:04x},0x{zhi:04x}) {len(zone)}B "
          f"({sum(1 for o, s in fixups if zlo <= o < zhi)} fixups in zone)")
    decode(zone, zlo, "T", fixups)
    if objname:
        ms, _, _, _, _ = OM.parse_lib(f"{WORK}/{objname}.OBJ")
        for mod in ms:
            for si in sorted(mod["segs"]):
                img = mod["segs"][si]
                if len(img) < OM.NG:
                    continue
                print(f"== {objname}.OBJ seg{si} ({len(img)}B) aligned at 0x{zlo:04x}")
                decode(img, zlo, "M", [])


if __name__ == "__main__":
    main()
