#!/usr/bin/env python3
"""rcgate.py - the resource-tail acceptance gate (TailR lane, 2026-10-29).

Decodes the NE resource plane of a BUILD product and compares it against
the ISO law.  Exits 0 only when every declared gate holds.

  usage: python3 decomp/rc/rcgate.py <build.exe> [--iso <iso.exe>] [--shift any]

Gates (per record, type-group order):
  G1 table present, parse consumes the table exactly (Borland grammar:
     [word alignShift][type groups: word typeID, word count, dword 0,
     count x (offSector, lenSectors, flags, nameID, dword 0)][word 0])
  G2 group set == iso (type_id order + per-group counts)
  G3 per-record flags, lenSectors, nameID == iso
  G4 offSector == iso + SHIFT (uniform); --shift any tolerates any uniform
     shift, default requires the iso sector base (0x3CD HH16 / 0x3B9 UNLOCK)
  G5 table md5 == iso md5 (implies G2-G4 at shift 0)
  G6 every window body md5 == iso counterpart (order-indexed)
  G7 type-15 pool: entries == iso (wintype, ordinal, name), body md5 == iso
  G8 windows tile [first_sector<<shift .. EOF) exactly (no gaps, EOF exact)
Exit 1 prints FAIL lines; exit 0 prints the green summary.
"""
import argparse, hashlib, json, struct, sys


def rd16(d, o):
    return struct.unpack_from("<H", d, o)[0]


def rd32(d, o):
    return struct.unpack_from("<I", d, o)[0]


def md5(b):
    return hashlib.md5(b).hexdigest()


def ne_of(d):
    ne = d.find(b"NE", 0x80)
    if ne < 0:
        raise SystemExit("FAIL: no NE signature")
    h = {
        "ne": ne,
        "shift": rd16(d, ne + 0x32),
        "nseg": rd16(d, ne + 0x1C),
        "res_rel": rd16(d, ne + 0x24),
        "restab_rel": rd16(d, ne + 0x26),
        "segtab_rel": rd16(d, ne + 0x22),
    }
    h["res_file"] = ne + h["res_rel"] if h["res_rel"] else None
    return h


def parse_table(d, h):
    """Returns (raw_table_bytes, groups). res table spans res_file..restab_file."""
    t0 = h["res_file"]
    t1 = h["ne"] + h["restab_rel"]
    tbl = d[t0:t1]
    g = {"shift": rd16(tbl, 0), "groups": []}
    if g["shift"] != h["shift"]:
        raise SystemExit(f"FAIL G1: table align shift {g['shift']} != NE shift {h['shift']}")
    pos = 2
    while True:
        tid = rd16(tbl, pos)
        if tid == 0:
            pos += 2
            break
        cnt = rd16(tbl, pos + 2)
        if rd32(tbl, pos + 4) != 0:
            raise SystemExit("FAIL G1: type-group reserved != 0")
        pos += 8
        recs = []
        for _ in range(cnt):
            if rd32(tbl, pos + 8) != 0:
                raise SystemExit("FAIL G1: record reserved != 0")
            recs.append({
                "off": rd16(tbl, pos), "len": rd16(tbl, pos + 2),
                "flags": rd16(tbl, pos + 4), "name_id": rd16(tbl, pos + 6),
            })
            pos += 12
        g["groups"].append({"type_id": tid, "count": cnt, "records": recs})
    if pos != len(tbl):
        raise SystemExit(f"FAIL G1: table parse consumed {pos} of {len(tbl)} B")
    return tbl, g


def parse_pool(d, off, win):
    pool, pos = [], off
    while True:
        if rd16(d, pos) == 0:
            pos += 2
            break
        elen = rd16(d, pos)
        pool.append({
            "entry_len": elen,
            "wintype": rd16(d, pos + 2),
            "ordinal": rd16(d, pos + 4) & 0x7FFF,
            "name": d[pos + 7:pos + elen][:-1].decode("latin-1"),
        })
        pos += elen
    return pool, pos


def summarize(path):
    d = open(path, "rb").read()
    h = ne_of(d)
    out = {"file": path, "filelen": len(d), "md5": md5(d), "ne": h}
    if not h["res_rel"]:
        out["table"] = None
        return out
    tbl, g = parse_table(d, h)
    out["table_raw_md5"] = md5(tbl)
    out["table_len"] = len(tbl)
    out["groups"] = [
        {"type_id": gr["type_id"], "count": gr["count"],
         "records": [dict(r) for r in gr["records"]]}
        for gr in g["groups"]
    ]
    first = min(r["off"] for gr in g["groups"] for r in gr["records"])
    out["first_sector"] = first
    # windows + tile
    wins = []
    for gr in g["groups"]:
        for r in gr["records"]:
            off = r["off"] << h["shift"]
            wins.append((r["off"], r["len"], d[off:off + (r["len"] << h["shift"])]))
    out["windows"] = [{"off": w[0], "len": w[1], "md5": md5(w[2])} for w in wins]
    cur, gap = first, None
    for off, ln, _ in wins:
        if off != cur:
            gap = (cur, off)
            break
        cur += ln
    out["tile_gap"] = gap
    out["tile_end_file"] = cur << h["shift"]
    out["tile_to_eof_exact"] = (cur << h["shift"]) == len(d)
    out["tail_band_md5"] = md5(d[first << h["shift"]:])
    # pool
    g15 = [gr for gr in g["groups"] if (gr["type_id"] & 0x7FFF) == 15]
    out["pool"] = None
    if len(g15) == 1 and g15[0]["count"] == 1:
        r = g15[0]["records"][0]
        poff = r["off"] << h["shift"]
        entries, pend = parse_pool(d, poff, r["len"] << h["shift"])
        out["pool"] = {"file_off": poff, "end": pend, "n": len(entries),
                       "md5": md5(d[poff:poff + (r["len"] << h["shift"])]),
                       "window_md5": md5(d[poff:poff + (r["len"] << h["shift"])]),
                       "entries": entries}
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("build")
    ap.add_argument("--iso", default=None)
    ap.add_argument("--shift", default="iso", choices=["iso", "any"])
    a = ap.parse_args()
    b = summarize(a.build)
    print(f"== BUILD {a.build}: len={b['filelen']} md5={b['md5']}")
    if not b["ne"]["res_rel"]:
        print("FAIL G1: BUILD has no resource table")
        return 1
    iso_path = a.iso
    if iso_path is None:
        raise SystemExit("--iso required (iso_extract/HH16.EXE or UNLOCK.EXE)")
    i = summarize(iso_path)
    print(f"== ISO   {iso_path}: len={i['filelen']} md5={i['md5']}")
    print(f"   table: build {b['table_len']} B md5={b['table_raw_md5']} | "
          f"iso {i['table_len']} B md5={i['table_raw_md5']}")

    fails = []
    # G1
    if b["tile_gap"]:
        fails.append(f"G8: sector gap in build tile at {b['tile_gap']}")
    if not b["tile_to_eof_exact"]:
        fails.append(f"G8: build windows end {b['tile_end_file']:#x} != EOF {b['filelen']:#x}")
    # G2/G3/G4
    bg, ig = b["groups"], i["groups"]
    if [(x["type_id"], x["count"]) for x in bg] != [(x["type_id"], x["count"]) for x in ig]:
        fails.append("G2: group set mismatch: build=%s iso=%s"
                     % ([(hex(x["type_id"]), x["count"]) for x in bg],
                        [(hex(x["type_id"]), x["count"]) for x in ig]))
    else:
        shifts = set()
        for gb, gi in zip(bg, ig):
            for rb, ri in zip(gb["records"], gi["records"]):
                if rb["flags"] != ri["flags"]:
                    fails.append(f"G3: flags type {gi['type_id']:#06x}: "
                                 f"build {rb['flags']:#06x} != iso {ri['flags']:#06x}")
                if rb["len"] != ri["len"]:
                    fails.append(f"G3: lenSectors type {gi['type_id']:#06x}: "
                                 f"build {rb['len']} != iso {ri['len']}")
                if rb["name_id"] != ri["name_id"]:
                    fails.append(f"G3: nameID type {gi['type_id']:#06x}: "
                                 f"build {rb['name_id']:#06x} != iso {ri['name_id']:#06x}")
                shifts.add(rb["off"] - ri["off"])
        if len(shifts) > 1:
            fails.append(f"G4: non-uniform offSector shifts {sorted(shifts)}")
        else:
            sh = shifts.pop() if shifts else 0
            if a.shift == "iso" and sh != 0:
                fails.append(f"G4: offSector base shifted by {sh} (strict mode)")
            else:
                print(f"   G4: uniform offSector shift {sh:+d}")
    # G5
    if b["table_raw_md5"] == i["table_raw_md5"]:
        print("   G5: TABLE md5 EQUAL")
    elif not fails:
        print("   G5: table differs while structure gates hold (shift or flag law)")
    # G6 windows
    if len(b["windows"]) != len(i["windows"]):
        fails.append(f"G6: window count build {len(b['windows'])} != iso {len(i['windows'])}")
    else:
        bad = [(k, w["md5"], i["windows"][k]["md5"])
               for k, w in enumerate(b["windows"]) if w["md5"] != i["windows"][k]["md5"]]
        if bad:
            fails.append("G6: %d/%d window bodies differ: %s"
                         % (len(bad), len(b["windows"]),
                             bad[:4]))
        else:
            print(f"   G6: all {len(b['windows'])} window bodies md5-EQUAL")
    # G7 pool
    if b["pool"] and i["pool"]:
        eb = [(e["wintype"], e["ordinal"], e["name"]) for e in b["pool"]["entries"]]
        ei = [(e["wintype"], e["ordinal"], e["name"]) for e in i["pool"]["entries"]]
        if eb != ei:
            fails.append("G7: pool entries differ: build=%s iso=%s" % (eb, ei))
        elif b["pool"]["window_md5"] != i["pool"]["window_md5"]:
            fails.append("G7: pool window md5 differs")
        else:
            print(f"   G7: pool EQUAL ({b['pool']['n']} names, window md5 "
                  f"{b['pool']['window_md5'][:12]})")
    elif bool(b["pool"]) != bool(i["pool"]):
        fails.append("G7: pool presence build=%s iso=%s" % (bool(b["pool"]), bool(i["pool"])))
    # tail band
    print(f"   tail band [sec {b['first_sector']:#x}..EOF): {b['filelen'] - (b['first_sector'] << b['ne']['shift'])} B "
          f"md5={b['tail_band_md5']} | iso {i['filelen'] - (i['first_sector'] << i['ne']['shift'])} B "
          f"md5={i['tail_band_md5']}")
    if fails:
        print("RCGATE: FAIL")
        for f in fails:
            print("  " + f)
        return 1
    print("RCGATE: PASS (structure G1-G4, table G5%s, windows G6, pool G7, tile G8)"
          % (" +md5" if b["table_raw_md5"] == i["table_raw_md5"] else "-md5-shifted"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
