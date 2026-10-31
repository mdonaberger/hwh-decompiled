#!/usr/bin/env python3
"""genhead_scan.py — corpus inventory of the `8c d0 90` (mov ax,SS; nop) head.

Scans the campaign's NE images host-side (twin_map.ne_segments + fixup mask)
for every far/near frame prologue and classifies the 3 bytes before the
`inc bp; push bp; mov bp,sp` frame machinery:

  SS     = 8c d0 90   (mov ax,ss; nop)          <- the gen-question head
  AX     = b8 xx xx   (mov ax,imm16; DGROUP if fixup-masked)
  AX imm = b8 xx xx with no fixup (constant load, not DGROUP)
  BARE   = anything else (no ax-load: -WE class)

-N check classification after the DS setup: xor+N (33 c0 9a), N=x (b8 xx 00 9a),
or none. Records fixup-mask state of head/operand cells, 386-form presence
(`66` prefix) and word-push marshal sites in the function's first 40 bytes.

Usage:  genhead_scan.py [--json OUT.json] [--dump SEGOFF] [--context N]
"""
import argparse
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from twin_map import ne_segments, mask_of  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
NE_DIR = os.path.join(ROOT, "iso_extract")

TARGETS = ["HH16.EXE", "UNLOCK.EXE", "MAIN16.DLL", "UNMAIN16.DLL"]

FARF = bytes([0x45, 0x55, 0x8B, 0xEC, 0x1E, 0x8E, 0xD8])  # inc bp;push bp;mov bp,sp;push ds;mov ds,ax
NEARF = bytes([0x55, 0x8B, 0xEC])                          # push bp;mov bp,sp
SS3 = bytes([0x8C, 0xD0, 0x90])                            # mov ax,ss; nop


def head3(data, i, mask):
    b = data[i - 3:i]
    if b == SS3:
        return "SS"
    if len(b) == 3 and b[0] == 0xB8:
        return "AX" if (mask[i - 2] or mask[i - 1]) else "AX imm"
    return "BARE"


def nform(data, i, near=False):
    """-N check classification just after the frame machinery."""
    base = i + 3 if near else i + 7
    d = data[base:base + 5]
    if d[:3] == bytes([0x33, 0xC0, 0x9A]):
        return "xor+N"
    if d[0] == 0xB8 and d[3:4] == b"\x9a" and d[1:3] != b"\x00\x00":
        return "N=%04x" % int.from_bytes(d[1:3], "little")
    if d[0] == 0x33 and d[1] == 0xC0:
        return "xor"
    return "none"


def body386(data, i, window=40):
    """386-form and marshal probe over the first `window` bytes after the frame."""
    body = data[i:i + window]
    has66 = 0x66 in body
    wordpush = 0
    for k in range(len(body) - 1):
        if body[k] == 0xFF and body[k + 1] in (0x76, 0x77):
            wordpush += 1
    return has66, wordpush


def prev4(data, i):
    return data[max(0, i - 4):i].hex()


def scan_segment(seg, ctx=24):
    data, mask = seg["data"], mask_of(seg)
    n = len(data)
    hits = []

    i = 0
    while True:
        j = data.find(FARF, i)
        if j < 0:
            break
        i = j + 1
        hcls = head3(data, j, mask)
        nf = nform(data, j)
        has66, wp = body386(data, j + 7)
        hits.append({
            "kind": "far", "off": j, "head": hcls, "nform": nf,
            "prev4": prev4(data, j), "ctx": data[max(0, j - 4):j + ctx].hex(),
            "headmask": int(mask[j - 3]) if j >= 3 else 0,
            "axmask": int(bool(mask[j - 2] or mask[j - 1])) if hcls.startswith("AX") else None,
            "nmask": int(bool(mask[j + 9] or mask[j + 10])) if nf.startswith(("xor", "N=")) else 0,
            "f66": int(has66), "wpush": wp,
        })

    i = 0
    while True:
        j = data.find(NEARF, i)
        if j < 0:
            break
        i = j + 1
        if j >= 1 and data[j - 1:j + 6] == FARF:   # the push bp of a far frame
            continue
        hcls = head3(data, j, mask)
        nf = nform(data, j, near=True)
        has66, wp = body386(data, j + 3)
        hits.append({
            "kind": "near", "off": j, "head": hcls, "nform": nf,
            "prev4": prev4(data, j), "ctx": data[max(0, j - 4):j + ctx].hex(),
            "headmask": int(mask[j - 3]) if j >= 3 else 0,
            "axmask": int(bool(mask[j - 2] or mask[j - 1])) if hcls.startswith("AX") else None,
            "nmask": int(bool(mask[j + 5] or mask[j + 6])) if nf.startswith(("xor", "N=")) else 0,
            "f66": int(has66), "wpush": wp,
        })
    hits.sort(key=lambda h: (h["off"], h["kind"] != "far"))

    stray = []
    i = 0
    while True:
        j = data.find(b"\x8c\xd0", i)
        if j < 0:
            break
        i = j + 1
        nxt = data[j + 2:j + 5]
        inhead = bool(j + 10 <= n and data[j:j + 3] == SS3 and data[j + 3:j + 10] == FARF)
        if not inhead:
            stray.append({"off": j, "next": nxt.hex(),
                          "ctx": data[max(0, j - 4):j + 16].hex()})
    return hits, stray


def tally(hits):
    t = {}
    for h in hits:
        key = (h["kind"], h["head"], h["nform"])
        t[key] = t.get(key, 0) + 1
    return t


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--json", default=None)
    ap.add_argument("--dump", action="store_true", help="print representative head contexts")
    args = ap.parse_args()
    out = {}
    for name in TARGETS:
        path = os.path.join(NE_DIR, name)
        hdr, segs = ne_segments(path)
        rows = []
        for seg in segs:
            hits, stray = scan_segment(seg)
            if not hits and not stray:
                continue
            rows.append({
                "ord": seg["ord"], "gid": seg["gid"], "len": seg["len"],
                "flags": seg["flags"], "nfix": len(seg["fixups"]),
                "tally": {f"{k[0]}/{k[1]}/{k[2]}": v for k, v in tally(hits).items()},
                "hits": hits, "stray8cd0": stray,
            })
        out[name] = {"hdr": {k: hdr[k] for k in ("filesize", "nseg", "linker", "entry_cs", "entry_ip", "auto", "flags")},
                     "segs": rows}
        print(f"\n== {name}  nseg={hdr['nseg']} linker={hdr['linker']} size={hdr['filesize']} "
              f"entry={hdr['entry_cs']}:{hdr['entry_ip']:#06x} autoDS={hdr['auto']}")
        for r in rows:
            print(f"  ord {r['ord']:3d} gid {r['gid']:04x} len {r['len']:6d}: " +
                  ", ".join(f"{k}={v}" for k, v in sorted(r["tally"].items())) +
                  (f"  [stray 8c d0: {len(r['stray8cd0'])}]" if r["stray8cd0"] else ""))
        if args.dump:
            for r in rows:
                ss = [h for h in r["hits"] if h["head"] == "SS"]
                for h in ss[:2]:
                    print(f"    SS ord {r['ord']} @ {h['off']:#06x} prev4={h['prev4']} n={h['nform']} "
                          f"mask={h['headmask']} f66={h['f66']} wp={h['wpush']}\n      {h['ctx']}")
    if args.json:
        with open(args.json, "w") as f:
            json.dump(out, f, indent=1)
        print(f"\njson -> {args.json}")


if __name__ == "__main__":
    main()
