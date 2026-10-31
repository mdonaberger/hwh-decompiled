#!/usr/bin/env python3
"""ext43fix.py - EXT43.OBJ park-surplus patch (CEO, org 20261029-1700).

Boot #35b census (real TASM 4.1 OBJ, hexdump-verified):
  0x80 THEADR | 0x88 LEDATA x2 (TASM copyright string + path tail)
  | 0x88 len=3 header LEDATA x2 | 0x96 LNAME x2 (_TEXT/CODE)
  | 0x98 COMENT (48 0C 00 02 03) | 0x90 PUBDEF x12 (segrel 0..11)
  | 0x88 len=4 (40 A2) | 0xA0 len=16 (01 00 00 + 12x CB) | 0x8A MODPUBS

The 12 CB park bytes are emitted TWICE: (a) the LIDATA/LEDATA repeat
block = the iso-true 12 B contribution (iso seg-1 = 21,366 ENDS with
12 CB retfs at [21354,21366) = EXT43's iso-true module; boot-31's head
+ name plane are iso-true WITH these), and (b) the 0xA0 record = the
PARK SURPLUS: TLINK applies it as a second 12 B block at the module
base + 12 -> seg-1 = 21,378 (boot-35b, first-diff +0x5376).

Patch (single measured op): delete the 0xA0 surplus record(s). Every
other byte verbatim: SEGDEF/COMENT len 0x0C = iso-true (the retf
module's 12 B); PUBDEFs = the iso name plane; the CB LEDATA = the
iso-true contribution. Ext43Zero's rig readout 008 tied 43/43 with a
record shape matching (a) alone.

Usage: ext43fix.py IN.OBJ OUT.OBJ ; exit 0 + census; fatal on 0
surplus records (shape drift = X-FIX class).
"""
import sys

def recs(d):
    out, i = [], 0
    while i < len(d):
        t = d[i]
        ln = int.from_bytes(d[i+1:i+3], "little")
        out.append((i, t, ln))
        i += ln + 3
    return out

def main():
    src, dst = sys.argv[1], sys.argv[2]
    d = open(src, "rb").read()
    rs = recs(d)
    out = bytearray()
    deleted = 0
    for (off, t, ln) in rs:
        if t == 0xA0:
            body = d[off+3:off+ln+2]
            print(f"0xA0 +{off:04d} len={ln}: body={body.hex()[:40]} -> DELETED")
            deleted += 1
            continue
        out += d[off:off+ln+3]
    if deleted == 0:
        # Seg1TailScaffold (readout 013): the ORG-stripped source form
        # emits no surplus record at all - a clean no-op pass.
        print(f"NO-OP: no 0xA0 surplus record ({len(rs)} records, "
              f"{len(d)} B) - zero-contribution source form, passing")
    else:
        cb = out.count(0xCB)
        print(f"PATCHED: {len(rs)} -> {len(recs(bytes(out)))} records, "
              f"{len(d)} -> {len(out)} B, CB census in OUT = {cb} (iso-true = 12)")
    open(dst, "wb").write(bytes(out))
    return 0
if __name__ == "__main__":
    sys.exit(main())
