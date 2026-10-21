#!/usr/bin/env python3
"""ne_census.py - P3 census engine for the Borland rebuild campaign.

Host-side, read-only. For each target NE segment:
  - capstone-decode (x86 16-bit) the whole segment
  - walk function boundaries: prologue signatures (BCPP 16-bit forms),
    retf/ret terminators; cross-check against decomp FUN_ anchors
  - per function: span/size/prologue form/near+far calls/strings/data refs
  - printable-string inventory (>=4 chars) with offsets
  - data-segment classification: string inventory, word tables, zero runs
  - HH16 vs UNLOCK DGROUP delta (string-inventory diff)

Emits tmp/census.json.
"""
import json
import os
import re
import struct
import sys

ROOT = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled"
sys.path.insert(0, os.path.join(ROOT, "src2", "tools"))
from twin_map import ne_segments  # noqa: E402

from capstone import Cs, CS_ARCH_X86, CS_MODE_16  # noqa: E402

cs = Cs(CS_ARCH_X86, CS_MODE_16)
# Borland 16-bit prologue signatures (evidence: segment heads of 1010/10d8/1140)
# Primary frame: "mov ss,sp; nop; push di; push bp; mov bp,sp" (8c d0 90 45 55 8b ec)
# The 8c d0 (mov ss,sp) is the stack-check frame enable and the reliable start
# marker; it always immediately follows a retf (cb) at function boundaries.
PROLOGUES = [
    (b"\x8c\xd0\x90\x45\x55\x8b\xec", "far-frame-stackchk", 7),
    (b"\x8c\xd0\x90", "far-frame-stackchk-short", 5),
    (b"\x45\x55\x8b\xec", "far-frame386", 4),
    (b"\x55\x8b\xec", "near-frame", 3),
]


def prologue_at(d, off):
    """Return (kind, nbytes) if a prologue starts at d[off], else (None,0)."""
    for pat, kind, n in PROLOGUES:
        if d[off:off + n] == pat:
            return kind, n
    return None, 0


def is_terminator(byte):
    return byte in (0xCB, 0xC3)  # retf, ret


def decode_all(data):
    """List of (off, size, mnemonic, op_str, bytes)."""
    out = []
    for i in cs.disasm(data, 0):
        out.append((i.address, i.size, i.mnemonic, i.op_str, i.bytes))
    return out


def classify_prologue(d, off):
    kind, _ = prologue_at(d, off)
    head = " ".join(f"{b:02x}" for b in d[off:off + 12])
    stackchk = d[off:off + 2] == b"\x8c\xd0"
    far386 = d[off:off + 3] == b"\x45\x55\x8b"
    return {
        "kind": kind,
        "head": head,
        "stack_check": bool(stackchk),
        "far_386_frame": bool(far386),
        "enter": d[off] == 0xC8,
    }


def walk_functions(data, anchors=()):
    """Boundary walk: functions start at prologue sites that are (a)
    segment start, or (b) preceded by a retf/ret terminator. Ends at the
    final retf/ret of the span. Returns (funcs, residue_spans).

    anchors: offsets that MUST be function starts (decomp ground truth).
    """
    n = len(data)
    starts = []
    if n and prologue_at(data, 0)[0]:
        starts.append(0)
    for i in range(1, n):
        if is_terminator(data[i - 1]) and prologue_at(data, i)[0]:
            starts.append(i)
    # decomp anchors force-start even if prologue is frameless
    for a in anchors:
        if a < n and a not in starts:
            starts.append(a)
    starts = sorted(set(starts))
    funcs = []
    for k, s in enumerate(starts):
        e = starts[k + 1] if k + 1 < len(starts) else n
        # trim to the final terminator at/inside the span end
        term = -1
        for t in range(e - 1, s, -1):
            if is_terminator(data[t]) and t >= s:
                term = t + 1
                break
        if term <= s:
            term = e
        funcs.append({"off": s, "size": term - s, "end": term})
    residue = []
    covered = set()
    for f in funcs:
        for b in range(f["off"], f["end"]):
            covered.add(b)
    # gaps between function ends and next starts
    prev_end = 0
    for f in funcs:
        if f["off"] > prev_end:
            residue.append((prev_end, f["off"], "pre-first" if prev_end == 0 else "between"))
        prev_end = max(prev_end, f["end"])
    if prev_end < n:
        residue.append((prev_end, n, "tail"))
    return funcs, residue


def segment_census(binp, gid, anchors=()):
    h, segs = ne_segments(os.path.join(ROOT, "iso_extract", binp))
    seg = next(s for s in segs if s["gid"] == gid)
    data = seg["data"]
    insns = decode_all(data)
    fixup_by_off = {}
    for off, span in seg["fixups"]:
        fixup_by_off[off] = span
    # instruction lookup by offset
    insn_at = {o: (m, ops, btsz) for o, btsz, m, ops, _ in insns}

    funcs, residue = walk_functions(data, anchors)
    out = []
    for f in funcs:
        s, e = f["off"], f["end"]
        near_calls, far_calls = [], []
        patched_far = 0
        for o, sz, m, ops, _ in insns:
            if not (s <= o < e):
                continue
            if m == "call":
                if ops.startswith("["):
                    near_calls.append({"off": o, "via": "mem", "ops": ops})
                else:
                    tgt = int(ops, 16)
                    near_calls.append({
                        "off": o, "tgt": f"0x{tgt:x}",
                        "fixup_span": fixup_by_off.get(o + 1),
                    })
            elif m in ("lcall", "callf"):
                far_calls.append({"off": o, "ops": ops})
                # 9A far call: selector at o+1 (span2) or full (span4)
                if fixup_by_off.get(o + 1) == 4:
                    patched_far += 1
            elif m in ("ljmp", "jmpf"):
                far_calls.append({"off": o, "ops": ops, "kind": "jmp"})
        # strings inside span
        strs = []
        run = []
        for i in range(s, min(e, len(data))):
            b = data[i]
            if 0x20 <= b <= 0x7e:
                run.append((i, b))
            else:
                if len(run) >= 4:
                    strs.append({
                        "off": run[0][0] - s,
                        "len": len(run),
                        "text": "".join(chr(c) for _, c in run),
                    })
                run = []
        if len(run) >= 4:
            strs.append({
                "off": run[0][0] - s, "len": len(run),
                "text": "".join(chr(c) for _, c in run),
            })
        # data refs: fixups pointing into span that are NOT selector operands
        data_refs = []
        for off, span in seg["fixups"]:
            if s <= off < e:
                insn = insn_at.get(off)
                data_refs.append({"off": off - s, "span": span})
        pr = classify_prologue(data, s)
        out.append({**f, **pr,
                    "near_calls": near_calls, "far_calls": far_calls,
                    "patched_far_calls": patched_far,
                    "strings": strs, "data_refs": data_refs})
    return {
        "binary": binp, "gid": f"{gid:04x}", "len": len(data),
        "flags": f"{seg['flags']:04x}", "fixups": len(seg["fixups"]),
        "functions": out,
        "residue": [{"off": a, "len": b - a, "kind": k} for a, b, k in residue],
    }


def string_inventory(data, minlen=4):
    out = []
    run = []
    for i, b in enumerate(data):
        if 0x20 <= b <= 0x7e:
            run.append((i, b))
        else:
            if len(run) >= minlen:
                out.append({
                    "off": run[0][0], "len": len(run),
                    "text": "".join(chr(c) for _, c in run),
                })
            run = []
    if len(run) >= minlen:
        out.append({"off": run[0][0], "len": len(run),
                    "text": "".join(chr(c) for _, c in run)})
    return out


def zero_runs(data, minlen=16):
    out = []
    i = 0
    n = len(data)
    while i < n:
        if data[i] == 0:
            j = i
            while j < n and data[j] == 0:
                j += 1
            if j - i >= minlen:
                out.append((i, j))
            i = j
        else:
            i += 1
    return out


def main():
    result = {}
    # code segments: HH16 twins (deep census), MAIN16 11c0 (data)
    for gid in (0x1010, 0x10d8, 0x1140):
        result[f"hh16_{gid:04x}"] = segment_census("HH16.EXE", gid)
    # 11c0: data segment (flags 0x0d61)
    h, segs = ne_segments(os.path.join(ROOT, "iso_extract", "MAIN16.DLL"))
    c11c0 = next(s for s in segs if s["gid"] == 0x11c0)
    result["main16_11c0"] = {
        "binary": "MAIN16.DLL", "gid": "11c0", "len": c11c0["len"],
        "flags": f"{c11c0['flags']:04x}", "fixups": len(c11c0["fixups"]),
        "is_code": bool(c11c0["flags"] & 0x1000),
        "strings": string_inventory(c11c0["data"]),
        "zero_runs": [{"off": a, "len": b - a} for a, b in zero_runs(c11c0["data"])],
    }
    # DGROUPs
    for tag, binp in (("hh16", "HH16.EXE"), ("unlock", "UNLOCK.EXE")):
        h, segs = ne_segments(os.path.join(ROOT, "iso_extract", binp))
        d = next(s for s in segs if s["gid"] == 0x1150)["data"]
        result[f"{tag}_1150"] = {
            "binary": binp, "gid": "1150", "len": len(d),
            "strings": string_inventory(d),
            "zero_runs": [{"off": a, "len": b - a} for a, b in zero_runs(d)],
        }
    # DGROUP delta
    a = result["hh16_1150"]["strings"]
    b = result["unlock_1150"]["strings"]
    ta = {s["text"] for s in a}
    tb = {s["text"] for s in b}
    result["dgroup_delta"] = {
        "hh16_only": sorted(ta - tb),
        "unlock_only": sorted(tb - ta),
        "common": len(ta & tb),
        "hh16_count": len(a), "unlock_count": len(b),
    }
    with open(os.path.join(ROOT, "tmp", "census.json"), "w") as f:
        json.dump(result, f, indent=1)
    # summary
    for k in ("hh16_1010", "hh16_10d8", "hh16_1140"):
        r = result[k]
        print(f"{k}: {r['len']}B {len(r['functions'])} fns "
              f"residue={[x['len'] for x in r['residue']]}")
    print(f"11c0: {result['main16_11c0']['len']}B "
          f"{'CODE' if result['main16_11c0']['is_code'] else 'DATA'} "
          f"{len(result['main16_11c0']['strings'])} strings")
    print(f"dgroup: hh16 {len(a)} strings, unlock {len(b)}; "
          f"hh16-only={len(result['dgroup_delta']['hh16_only'])} "
          f"unlock-only={len(result['dgroup_delta']['unlock_only'])}")


if __name__ == "__main__":
    main()
