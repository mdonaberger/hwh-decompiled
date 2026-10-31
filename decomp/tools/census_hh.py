#!/usr/bin/env python3
"""census_hh.py — census walk for HH16.EXE (and UNLOCK.EXE twin) code
segments, using the census6 span method with the HH16 EXE entry form.

Usage: python3 decomp/tools/census_hh.py [ord ...]   (default: 8 23 24 33 35)

Landed by tu-author-2026-10-21 (the blocks-2-8 owner roll); the HH16 EXE
entry-form law was measured there:

  class H1 (10 B): 8c d0 90 45 55 8b ec 1e 8e d8
      mov ax,es; nop; inc bp; push bp; mov bp,sp; push ds; mov ds,ax
  terminators: cb (retf) -> end+1, ca ww (retf imm16) -> end+3
  artifact class (roll-6 §0 law): cb as instruction operand truncates a
  span early — flagged when a span does not end on the epilogue tail
  `4d cb` (dec bp; retf) or `5d 4d cb`.

Also: `1e 8e d8` sites NOT inside an H1 prologue are printed with
context (mid-fn DS reload vs enter-form entry), and twin masked
equality H vs U per ord (fixup operands masked, twin_map method).
"""
import sys
sys.path.insert(0, "decomp/tools")
from twin_map import ne_segments

H1 = bytes.fromhex("8cd09045 558bec 1e8ed8".replace(" ", ""))


def fixup_mask(s):
    mask = bytearray(len(s["data"]))
    for off, span in s["fixups"]:
        for k in range(off, min(off + span, len(mask))):
            mask[k] = 1
    return mask


def walk(data):
    starts, i = [], 0
    while True:
        i = data.find(H1, i)
        if i == -1:
            break
        starts.append(i)
        i += 1
    ends = []
    for i, b in enumerate(data):
        if b == 0xCB:
            ends.append(i + 1)
        elif b == 0xCA:
            ends.append(i + 3)
    spans = []
    for st in starts:
        e = min((e for e in ends if e > st), default=None)
        if e:
            tail = data[e - 2:e]
            clean = tail == b"\x4d\xcb"
            spans.append((st, e, clean))
    # every `1e 8e d8` site and whether an H1 prologue covers it
    lone = []
    i = 0
    while True:
        i = data.find(bytes.fromhex("1e8ed8"), i)
        if i == -1:
            break
        if i < 8 or data[i - 8:i + 3] != H1:
            lone.append(i)
        i += 1
    return spans, lone


def main():
    ords = [int(a) for a in sys.argv[1:]] or [8, 23, 24, 33, 35]
    _, hh = ne_segments("iso_extract/HH16.EXE")
    _, un = ne_segments("iso_extract/UNLOCK.EXE")
    grand = 0
    for ordn in ords:
        sh, su = hh[ordn - 1], un[ordn - 1]
        dh, du = sh["data"], su["data"]
        spans, lone = walk(dh)
        sizes = [e - s for s, e, _ in spans]
        grand += sum(sizes)
        print(f"\n== HH16 ord {ordn} gid {sh['gid']:#06x} len {sh['len']} "
              f"fixups {len(sh['fixups'])}: fns {len(spans)}, "
              f"span B {sum(sizes)}, uncovered {sh['len'] - sum(sizes)} B, "
              f"artifact-suspect(<16B) {sum(1 for z in sizes if z < 16)}, "
              f"dirty-tail {sum(1 for _,_,c in spans if not c)}")
        for (st, e, clean) in spans:
            flag = "" if clean else "  <-- dirty tail (artifact?)"
            print(f"   fn {st:#06x}..{e:#06x} {e-st:4d} B{flag}")
        for lo in lone:
            print(f"   lone 1e8ed8 @{lo:#06x}: "
                  f"{dh[max(0,lo-10):lo+3].hex(' ')}")
        # twin masked equality
        mh, mu = fixup_mask(sh), fixup_mask(su)
        diff = [i for i in range(min(len(dh), len(du)))
                if dh[i] != du[i] and not (mh[i] or mu[i])]
        print(f"   twin U: len {su['len']} fixups {len(su['fixups'])}; "
              f"masked-equal: {not diff}"
              + (f" first div @{diff[0]:#06x} ({len(diff)} B differ)"
                 if diff else ""))
        uspans, ulone = walk(du)
        print(f"   twin U walk: fns {len(uspans)}, span B "
              f"{sum(e-s for s,e,_ in uspans)}"
              + ("; starts differ (re-laid-out)"
                 if [s for s,_,_ in uspans] != [s for s,_,_ in spans] else
                 "; starts identical"))
    print(f"\nHH16 owner-segment span total: {grand} B "
          f"(of {sum(hh[o-1]['len'] for o in (8,23,24,33,35))} seg bytes)")


if __name__ == "__main__":
    main()
