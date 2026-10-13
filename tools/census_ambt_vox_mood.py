#!/usr/bin/env python3
"""Wave-7 corpus census: AMBT / 'VOX ' / MOOD across every RF fork in iso_extract/.

Classic Mac resource fork layout (per hollywood-asset-dumper/src/rsrc.rs):
  u32be data_offset @0, u32be map_offset @4
  map+24: u16be type_list_offset, u16be name_list_offset (rel to map)
  type list: u16be count_minus_1, then per type {fourcc:4, u16be count_minus_1, u16be ref_list_off}
  ref list: per res {u16be id, s16be name_off, u8 attr, u8 pad, u32be data_off}
  data at data_off: u32be length, then bytes.
"""
import struct, glob, os, sys

ISO = os.path.join(os.path.dirname(__file__), "..", "iso_extract")
TARGETS = [b"AMBT", b"VOX ", b"MOOD"]

def parse(path):
    data = open(path, "rb").read()
    if len(data) < 256:
        return data, []
    data_off, map_off = struct.unpack_from(">II", data, 0)
    if map_off == 0 or map_off >= len(data):
        return data, []
    tlo, nlo = struct.unpack_from(">HH", data, map_off + 24)
    num_types = struct.unpack_from(">H", data, map_off + tlo)[0] + 1
    out = []  # (fourcc, [(id, name, data_abs_off, data_len)])
    for i in range(num_types):
        te = map_off + tlo + 2 + i * 8
        fourcc = data[te:te + 4]
        cnt, rlo = struct.unpack_from(">HH", data, te + 4)
        refs = []
        for j in range(cnt + 1):
            re_ = map_off + tlo + rlo + j * 12
            rid, noff = struct.unpack_from(">HH", data, re_)
            doff = int.from_bytes(data[re_ + 5:re_ + 8], "big")
            dlen = struct.unpack_from(">I", data, data_off + doff)[0]
            name = ""
            if noff != 0xFFFF:
                p = map_off + nlo + noff
                n = data[p]
                name = data[p + 1:p + 1 + n].decode("mac_roman", "replace")
            refs.append((rid, name, data_off + doff + 4, dlen))
        out.append((fourcc, refs))
    return data, out

def hexdump(data, base=0, limit=160):
    rows = []
    for i in range(0, min(len(data), limit), 16):
        chunk = data[i:i + 16]
        h = " ".join(f"{b:02x}" for b in chunk)
        a = "".join(chr(b) if 32 <= b < 127 else "." for b in chunk)
        rows.append(f"  {base+i:06x}  {h:<47}  |{a}|")
    if len(data) > limit:
        rows.append(f"  ... ({len(data)-limit} more bytes)")
    return "\n".join(rows)

grand_types = {}
grand_targets = {t: {} for t in TARGETS}
for rf in sorted(glob.glob(os.path.join(ISO, "*.RF"))):
    data, types = parse(rf)
    names = []
    for fourcc, refs in types:
        key = fourcc.decode("mac_roman", "replace")
        names.append(f"{key}({len(refs)})")
        grand_types[key] = grand_types.get(key, 0) + len(refs)
        if fourcc in TARGETS:
            grand_targets[fourcc][os.path.basename(rf)] = refs
    print(f"{os.path.basename(rf):14s} {len(types):2d} types, {sum(len(r) for _,r in types):5d} res: " + " ".join(sorted(names)))

print("\n== corpus type totals ==")
for k in sorted(grand_types):
    print(f"  {k!r:8s} {grand_types[k]}")

for t in TARGETS:
    print(f"\n== {t.decode()} ==")
    total = 0
    for rf, refs in sorted(grand_targets[t].items()):
        ids = [r[0] for r in refs]
        total += len(refs)
        idr = f"ids {min(ids)}..{max(ids)}" if ids else "no ids"
        print(f"  {rf:14s} {len(refs):4d} res  {idr}")
        print(f"    first 10 ids: {ids[:10]}")
    if total == 0:
        print("  (absent from corpus)")
    else:
        rf, refs = sorted(grand_targets[t].items())[0]
        rid, name, off, dlen = refs[0]
        data = open(os.path.join(ISO, rf), "rb").read()
        rec = data[off:off + dlen]
        print(f"  TOTAL {total}")
        print(f"  example: {rf} id {rid} name {name!r} len {dlen} @ {off:#x}")
        print(hexdump(rec, off))
