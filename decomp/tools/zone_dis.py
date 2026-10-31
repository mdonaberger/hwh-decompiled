#!/usr/bin/env python3
"""zone_dis.py — two-side (target vs our OBJ) capstone disassembly of one
HH16 seg-1 window, fixup-masked, for Theatrix-variant source derivation.

Side A (target): iso_extract/HH16.EXE seg-1 + its load fixup mask.
Side B (ours):   one OMF object's seg-1 (LEDATA/LIDATA) image + FIXUPP
                 wilds, placed at the target offset that maximizes
                 hard-byte equality (auto anchor scan around --at).

Usage:
  zone_dis.py OPEN 0x3610 0x3720 [--obj PATH] [--at 0x35d6] [--map]
Lines: `T:x.xxxx  M:x.xxxx  <T bytes>  <M bytes>  F=fixup/wild` then
mnemonics when they differ, in an aligned two-column dump.
"""
import argparse, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import omf_match as OM
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

TARGET = "iso_extract/HH16.EXE"
OBJDIR = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/OBJ")


def target_side():
    data, fix, _ = OM.ne_seg_with_fixups(TARGET, 1)
    mask = bytearray(len(data))
    for off, span in fix:
        for k in range(off, min(off + span, len(data))):
            mask[k] = 1
    return data, mask


def obj_side(path):
    mods, _, _, _, _ = OM.parse_lib(path)
    assert len(mods) == 1, (path, len(mods))
    m = mods[0]
    segs = [s for s in m["segs"] if len(m["segs"][s])]
    seg = max(segs, key=lambda s: len(m["segs"][s]))  # _TEXT = the big one
    return bytes(m["segs"][seg]), {i for i in m["wild"][seg]}, seg


def disasm(code, base, wild):
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    out = {}
    end = 0
    for ins in md.disasm(code, 0):
        out[ins.address] = (ins.bytes.hex(), f"{ins.mnemonic} {ins.op_str}")
        end = ins.address + len(ins.bytes)
    # fill gaps (undecodable) byte-wise
    for i in range(len(code)):
        if i not in out or i >= end:
            pass
    return out, end


def annotate(img, wild, lo, hi, delta, tmask):
    """per-offset byte + flag rows for [lo,hi) of target-mapped coords."""
    rows = {}
    for T in range(lo, min(hi, len(img) + delta)):
        M = T - delta
        if M < 0 or M >= len(img):
            continue
        flag = "F" if (tmask.get(T) or M in wild) else " "
        rows[T] = (img[M], flag, M)
    return rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mod")
    ap.add_argument("start")
    ap.add_argument("end")
    ap.add_argument("--obj", default=None)
    ap.add_argument("--at", default=None, help="anchor target offset (hex)")
    ap.add_argument("--span", type=int, default=48, help="anchor scan radius")
    a = ap.parse_args()
    lo, hi = int(a.start, 16), int(a.end, 16)

    tdata, tmask_b = target_side()
    tmask = {i for i, v in enumerate(tmask_b) if v}
    obj = a.obj or f"{OBJDIR}/{a.mod}.OBJ"
    img, wild, segno = obj_side(obj)

    # --- anchor: maximize hard eq over window +-span
    at0 = int(a.at, 16) if a.at else lo
    best = (-1, at0)
    for d in range(at0 - a.span, at0 + a.span + 1):
        eq = 0
        for T in range(max(lo, 0), min(hi, len(tdata))):
            M = T - d
            if 0 <= M < len(img) and not (T in tmask or M in wild):
                eq += (tdata[T] == img[M])
        if eq > best[0]:
            best = (eq, d)
    delta = best[1]
    n_hard = sum(1 for T in range(max(lo, 0), min(hi, len(tdata)))
                 if 0 <= T - delta < len(img)
                 and not (T in tmask or (T - delta) in wild))
    print(f"# {a.mod} img={len(img)}B seg{segno}  placed M:0x0000 -> T:0x{delta:04x}"
          f"  window[{lo:#06x},{hi:#06x}) hard={n_hard} eq={best[0]}")

    # --- per-instruction decode on both sides, keyed to target coords
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    t_ins, m_ins = {}, {}
    tseg = tdata[max(0, lo - 0x200): min(len(tdata), hi + 0x40)]
    for ins in md.disasm(tseg, max(0, lo - 0x200)):
        t_ins[ins.address] = (ins.bytes, f"{ins.mnemonic} {ins.op_str}")
    mseg = img
    for ins in md.disasm(mseg, 0):
        m_ins[ins.address] = (ins.bytes, f"{ins.mnemonic} {ins.op_str}")

    def row(T):
        M = T - delta
        tb = t_ins.get(T)
        mb = m_ins.get(M)
        tbs = tb[0].hex() if tb else f"{tdata[T]:02x}"
        mbs = mb[0].hex() if mb else (f"{img[M]:02x}" if 0 <= M < len(img) else "")
        flag = "F" if T in tmask else ("w" if (mb and 0 <= M < len(img) and
                                               any(M <= k < M + len(mb[0]) for k in wild)) else " ")
        ttx = tb[1] if tb else ""
        mtx = mb[1] if mb else ""
        mark = "  " if (tbs == mbs and ttx == mtx) else ("==" if tbs == mbs else "**")
        return (f"T:{T:04x} M:{M & 0xffff:04x} {mark} | {tbs:<22s} {ttx:<28s}| "
                f"{mbs:<22s} {mtx}")

    T = lo
    while T < hi:
        if T in t_ins:
            ln = len(t_ins[T][0])
        else:
            ln = 1
        print(row(T))
        T += ln


if __name__ == "__main__":
    main()
