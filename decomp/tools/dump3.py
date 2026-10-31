#!/usr/bin/env python3
"""dump3.py — capstone CS_MODE_16 disassembly per function, fixup-annotated."""
import struct, sys
sys.path.insert(0, "decomp/tools")
from twin_map import ne_segments
from capstone import Cs, CS_MODE_16, CS_ARCH_X86

def prologues(data):
    pros, i = [], 0
    while i < len(data) - 10:
        if (data[i] == 0xB8 and data[i+3] == 0x45 and data[i+4] == 0x55
                and data[i+5] == 0x8B and data[i+6] == 0xEC
                and data[i+7] == 0x1E and data[i+8] == 0x8E and data[i+9] == 0xD8):
            pros.append(i); i += 3
        else:
            i += 1
    return pros

def dump(ordn, out):
    h, segs = ne_segments("iso_extract/MAIN16.DLL")
    s = segs[ordn - 1]
    data, fx = s["data"], s["fixups"]
    mask = bytearray(len(data))
    for off, span in fx:
        for k in range(off, min(off + span, len(mask))):
            mask[k] = 1
    fxs = sorted((o, sp) for o, sp in fx)
    pros = prologues(data)
    rets = [i for i in range(len(data)) if data[i] == 0xCB]
    used, pairs = set(), []
    for p in pros:
        for r in rets:
            if r > p and r not in used:
                pairs.append((p, r)); used.add(r); break
        else:
            pairs.append((p, len(data) - 1))
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    o = open(out, "w")
    gid = s["gid"]
    fno = 0
    for p, r in pairs:
        end = r + 1
        fno += 1
        o.write(f"\n==== fn#{fno} {gid:#x}:{p:#06x} [{p:#06x},{end:#06x}) {end-p}B ====\n")
        k = p
        while k < end:
            try:
                ins = next(md.disasm(data[k:end], k))
            except StopIteration:
                o.write(f"  {k:#06x}: {data[k]:02x}  (bad)\n"); k += 1; continue
            raw = " ".join(f"{b:02x}" for b in ins.bytes)
            mark = ""
            for fo, fs in fxs:
                if k <= fo < k + ins.size:
                    mark += f"  FX@{fo:#x}"
            o.write(f"  {ins.address:#06x}: {raw:<20s} {ins.mnemonic} {ins.op_str}{mark}\n")
            k += ins.size
    # data runs
    prev = 0
    o.write("\n==== DATA RUNS ====\n")
    for p, r in pairs:
        if p > prev:
            o.write(f"\n---- data [{prev:#06x},{p:#06x}) {p-prev}B ----\n")
            for k in range(prev, p, 16):
                row = data[k:min(k+16, p)]
                hexs = " ".join(f"{b:02x}" for b in row)
                fxm = "".join("X" if mask[j] else "." for j in range(k, min(k+16, p)))
                try:
                    txt = row.decode("latin1").replace("\x00", ".")
                    txt = "".join(c if 32 <= ord(c) < 127 else "." for c in txt)
                except Exception:
                    txt = ""
                o.write(f"  {k:#06x}: {hexs:<47s} {fxm} |{txt}|\n")
        prev = r + 1
    if prev < len(data):
        o.write(f"\n---- data [tail {prev:#06x},{len(data):#06x}) {len(data)-prev}B ----\n")
        for k in range(prev, len(data), 16):
            row = data[k:min(k+16, len(data))]
            hexs = " ".join(f"{b:02x}" for b in row)
            fxm = "".join("X" if mask[j] else "." for j in range(k, min(k+16, len(data))))
            txt = "".join(c if 32 <= ord(c) < 127 else "." for c in row.decode("latin1"))
            o.write(f"  {k:#06x}: {hexs:<47s} {fxm} |{txt}|\n")
    o.close()
    print(f"ord {ordn} -> {out}")

if __name__ == "__main__":
    for a in sys.argv[1:]:
        n = int(a)
        dump(n, f"/tmp/main16_ord{n}.dis")
