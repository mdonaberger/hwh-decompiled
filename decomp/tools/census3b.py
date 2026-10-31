#!/usr/bin/env python3
"""census3b.py — full per-function census: pairing, EH markers, FPU scan,
lcall targets, data-run classification. Dumps disassembly per function."""
import struct, sys, hashlib
sys.path.insert(0, "decomp/tools")
from twin_map import ne_segments
from capstone import Cs, CS_MODE_16, CS_ARCH_X86

FPU = set(range(0xD8, 0xE0))

def load(ordn):
    h, segs = ne_segments("iso_extract/MAIN16.DLL")
    return segs[ordn - 1]

def census(ordn):
    s = load(ordn)
    data, fx = s["data"], s["fixups"]
    mask = bytearray(len(data))
    for off, span in fx:
        for k in range(off, min(off + span, len(mask))):
            mask[k] = 1
    n = len(data)
    pros = []
    i = 0
    while i < n - 10:
        if (data[i] == 0xB8 and data[i+3] == 0x45 and data[i+4] == 0x55
                and data[i+5] == 0x8B and data[i+6] == 0xEC
                and data[i+7] == 0x1E and data[i+8] == 0x8E and data[i+9] == 0xD8):
            pros.append(i); i += 3
        else:
            i += 1
    rets = [i for i in range(n) if data[i] == 0xCB]
    retsN = [(i, struct.unpack_from("<H", data, i+1)[0]) for i in range(n-2) if data[i] == 0xCA]
    # pair: each prologue -> first retf after it
    pairs = []
    used = set()
    for p in pros:
        for r in rets:
            if r > p and r not in used:
                pairs.append((p, r)); used.add(r); break
        else:
            pairs.append((p, None))
    orphan = [r for r in rets if r not in used]
    print(f"== ord {ordn} gid {s['gid']:#x} len {n} fixups {len(fx)} prologues {len(pros)} retf {len(rets)} retfN {retsN}")
    if orphan:
        print(f"   ORPHAN cb (data bytes): {[hex(x) for x in orphan]}")
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = False
    fno = 0
    for p, r in pairs:
        if r is None:
            print(f"  fn@{p:#06x} NO RETF (tail run to {n:#x})"); continue
        end = r + 1
        size = end - p
        fno += 1
        # markers
        body = data[p:end]
        fpu = [k for k in range(size) if body[k] in FPU and not mask[p+k]]
        eh = b"\xb8\xff\xff\xbb\xff\xff\x9a" in body
        pushcs = [k for k in range(size-1) if body[k] == 0x0E and body[k+1] == 0x9A]
        # locals from mov bp? -> sub/reg,sp forms: look for 83 ec NN / 81 ec NN NN / 66 83 ec
        loc = "?"
        for k in range(3, min(size-3, 24)):
            if body[k] == 0x83 and body[k+1] == 0xEC:
                loc = f"-{body[k+2]:#x}"; break
            if body[k] == 0x81 and body[k+1] == 0xEC:
                loc = f"-{struct.unpack_from('<H', body, k+2)[0]:#x}"; break
        zero = b"\x33\xc0" in body[:14]
        # fixups inside
        nfx = sum(1 for off, sp in fx if p <= off < end)
        print(f"  #{fno} [{p:#06x},{end:#06x}) {size:4d}B loc{loc}{' ZL' if zero else ''} fx={nfx:2d}"
              f"{' EHREG' if eh else ''}{' pushcs@' + ','.join(hex(x+p) for x in pushcs) if pushcs else ''}"
              f"{' FPU@' + ','.join(hex(x+p) for x in fpu) if fpu else ''}")
    # data runs = gaps
    spans = sorted((p, r + 1) for p, r in pairs if r is not None)
    gaps = []
    prev = 0
    for a, b in spans:
        if a > prev:
            gaps.append((prev, a))
        prev = b
    if prev < n:
        gaps.append((prev, n))
    print(f"   data runs: " + " ".join(f"[{a:#06x},{b:#06x}){b-a}" for a, b in gaps))
    return s, mask, pairs, gaps, md

if __name__ == "__main__":
    for o in (int(x) for x in sys.argv[1:]):
        census(o)
