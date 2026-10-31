#!/usr/bin/env python3
"""rc_scan.py - HH16.EXE / UNLOCK.EXE Windows resource section scanner.

Derives, from the target bytes only (ticket 004-task-rc-resources):

  * NE header table offsets are NE-HEADER-RELATIVE in the Borland TLINK 7.1
    convention (entry @NE+0x04=0x36b -> file 0x5bb; resource @NE+0x24=0x198
    -> file 0x3e8; nonres @NE+0x2C is the one FILE-ABSOLUTE field).
  * Resource table grammar (Borland RC 4.5x flavor, measured):
        [WORD alignShift=9]
        repeat:
            WORD typeID      0x8000|wintype  (15 = the name-pool resource)
            WORD count
            DWORD 0
            count x 12-B record:
                WORD offSector    (alignment-shift units from file start)
                WORD lenSectors   (NOT bytes)
                WORD flags
                WORD nameID       0x8000|ordinal (within the type) or numeric
                DWORD 0
        WORD 0x0000 terminator
    Table span = NE+0x24 value .. NE+0x26 value (resident names).
  * The type-15 group is a single 1-sector resource whose data IS the
    type/name pool:
        repeat: [WORD entryByteLen][WORD wintype][WORD 0x8000|ordinal]
                [BYTE 0][name NUL-terminated string]
        WORD 0x0000 terminator, then zero pad to the sector boundary.
    A table nameID 0x8000|n resolves as the pool entry whose
    (wintype, ordinal) == (typeID&0x7fff, n).  MEASURED EXCEPTION: the
    RT_BITMAP group (type 3) carries nameIDs 0x8001..0x8005 with NO pool
    entries - pool-orphaned (not vanilla-RC reproducible; see doc).
  * Bodies live at offSector<<shift, occupy lenSectors<<shift bytes
    (zero padding to the next sector boundary included).

Outputs: extracted body windows + inventory JSON + this report on stdout.
"""
import hashlib, json, os, struct, sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
TARGETS = {
    "hh16":   os.path.join(REPO, "iso_extract/HH16.EXE"),
    "unlock": os.path.join(REPO, "iso_extract/UNLOCK.EXE"),
}
OUTBASE = os.path.join(REPO, "decomp/rc/data")

WT_NAME = {1: "CURSOR", 2: "BITMAP", 3: "ICON", 4: "MENU", 5: "DIALOG",
           6: "STRING", 9: "ACCELERATOR", 10: "RCDATA", 12: "GROUP_CURSOR",
           14: "GROUP_ICON", 15: "NAMEPOOL(15)"}

def rd16(d, o): return struct.unpack_from("<H", d, o)[0]
def rd32(d, o): return struct.unpack_from("<I", d, o)[0]
def md5(b): return hashlib.md5(b).hexdigest()

def ne_header(d):
    ne = rd32(d, 0x3C)
    assert d[ne:ne+2] == b"NE", "no NE signature"
    h = {
        "ne_off": ne, "linker": f"{d[ne+2]}.{d[ne+3]}",
        "entry_off": rd16(d, ne+0x04), "entry_len": rd16(d, ne+0x06),
        "crc": rd32(d, ne+0x08),
        "autodata": rd16(d, ne+0x0E), "heap": rd16(d, ne+0x10),
        "stack": rd16(d, ne+0x12),
        "segs": rd16(d, ne+0x1C), "modrefs": rd16(d, ne+0x1E),
        "nonres_len": rd16(d, ne+0x20),
        "segtable_off": rd16(d, ne+0x22),
        "res_off_rel": rd16(d, ne+0x24),
        "resident_off": rd16(d, ne+0x26),
        "modref_off": rd16(d, ne+0x28),
        "imported_off": rd16(d, ne+0x2A),
        "nonres_off_abs": rd32(d, ne+0x2C),
        "movable": rd16(d, ne+0x30), "shift": rd16(d, ne+0x32),
        "nresseg": rd16(d, ne+0x34),
        "expected_windows": rd16(d, ne+0x3E),
    }
    # NE-relative law: segtable must land after the NE header, before resource
    assert ne + h["segtable_off"] > ne, "segtable not NE-relative?"
    h["segtable_file"] = ne + h["segtable_off"]
    h["res_table_file"] = ne + h["res_off_rel"]
    h["resident_file"] = ne + h["resident_off"]
    return h

def parse_resource_table(d, h):
    t0, t1 = h["res_table_file"], h["resident_file"]
    tbl = d[t0:t1]
    assert rd16(tbl, 0) == h["shift"], "table shift != NE+0x32 shift"
    pos, groups = 2, []
    while True:
        tid = rd16(tbl, pos)
        if tid == 0:
            pos += 2
            break
        cnt = rd16(tbl, pos+2)
        assert rd32(tbl, pos+4) == 0, "type-group reserved != 0"
        pos += 8
        recs = []
        for _ in range(cnt):
            recs.append({
                "off_sector": rd16(tbl, pos), "len_sectors": rd16(tbl, pos+2),
                "flags": rd16(tbl, pos+4), "name_id": rd16(tbl, pos+6),
                "resv": rd32(tbl, pos+8),
            })
            assert rd32(tbl, pos+8) == 0, "record reserved != 0"
            pos += 12
        groups.append({"type_id": tid, "wintype": tid & 0x7FFF,
                       "named": bool(tid & 0x8000), "count": cnt, "records": recs})
    assert pos == len(tbl), f"table parse consumed {pos} of {len(tbl)} B"
    return tbl, groups

def parse_pool(d, off, size):
    """Type-15 resource body = the type/name pool."""
    pool, pos = [], off
    while True:
        if rd16(d, pos) == 0:
            pos += 2
            break
        elen = rd16(d, pos)
        wintype = rd16(d, pos+2)
        ident = rd16(d, pos+4)
        assert d[pos+6] == 0, "pool entry NUL byte missing"
        name = d[pos+7:pos+elen]
        assert name[-1] == 0, "pool entry not NUL-terminated"
        pool.append({"entry_len": elen, "wintype": wintype, "ordinal": ident & 0x7FFF,
                     "named": bool(ident & 0x8000),
                     "name": name[:-1].decode("latin-1"),
                     "file_off": pos})
        pos += elen
    return pool, pos

def classify(body):
    """Body-head sniff -> resource class + template parse where cheap."""
    if body[:4] == b"\x00\x00\x00\x00":
        return "MENU template"
    if rd32(body, 0) == 40 and rd16(body, 12) in (1, 4, 8):
        return "DIB image (BITMAPINFOHEADER)"
    if rd16(body, 0) == 0 and rd16(body, 2) in (1, 2):
        return "GROUPDIR (ICONDIR)"
    style = rd32(body, 0)
    if body[4] < 32 and 8 < rd16(body, 5) < 0x200 and rd16(body, 13) == 0:
        return "DIALOG template"
    if body[0] & 0x01 and len(body) % 4 == 0 and all(body[i] & 0x09 == body[0] & 0x09
                                                    for i in range(0, len(body), 4)):
        return "ACCELERATOR template"
    if rd16(body, 12) == 40 and rd32(body, 14) == 40:
        return "DIB image (LOCALHEADER+BITMAPINFOHEADER)"
    return "opaque blob"

def parse_menu(body):
    """16-bit MENURESOURCE -> text lines (verbatim check aid for path A)."""
    ver, off = rd16(body, 0), rd16(body, 2)
    assert ver == 0 and off == 0, "menu header not 0,0"
    pos, items, depth = 4, [], 0
    while pos < len(body):
        opt = rd16(body, pos); pos += 2
        if opt == 0x0000 and depth == 0:
            break
        if opt & 0x80:  # POPUP
            end = body.index(b"\x00", pos)
            items.append(("  " * depth) + "POPUP \"" + body[pos:end].decode("latin-1") + "\"")
            pos = end + 1
            if opt & 0x40:  # last popup
                pass
            depth += 1
            items.append(("  " * depth) + "BEGIN")
        else:
            sid = rd16(body, pos); pos += 2
            end = body.index(b"\x00", pos)
            items.append(("  " * (depth + 1)) + f"MENUITEM \"{body[pos:end].decode('latin-1')}\", {sid}"
                         + (", MENUBREAK" if opt & 0x40 else ""))
            pos = end + 1
            if opt & 0x80 == 0 and opt & 0x40:  # ENDMENU-ish flags handled loosely
                pass
        # close popups when an item option has no popup flag and next marks end
        if pos >= len(body):
            break
    return items, pos

def scan(tag, path):
    d = open(path, "rb").read()
    h = ne_header(d)
    print(f"== {tag}: {os.path.basename(path)}  filelen={len(d):#x} ({len(d)})")
    print(f"   NE@{h['ne_off']:#x} linker={h['linker']} segs={h['segs']} "
          f"res_table@{h['res_table_file']:#x} (NE+{h['res_off_rel']:#x}) "
          f"resident@{h['resident_file']:#x} shift={h['shift']} nresseg={h['nresseg']}")
    if h["res_off_rel"] == 0:
        print("   NO resources (table offset 0)")
        return {"tag": tag, "header": h, "resources": []}

    tbl, groups = parse_resource_table(d, h)
    print(f"   TABLE {len(tbl)} B md5={md5(tbl)}  groups={len(groups)} "
          f"resources={sum(g['count'] for g in groups)}")

    inv = {"tag": tag, "file": path, "filelen": len(d), "file_md5": md5(d),
           "header": h, "table_md5": md5(tbl), "table_len": len(tbl),
           "types": [], "resources": []}

    # pool = the type-15 group's single resource
    g15 = [g for g in groups if g["wintype"] == 15]
    assert len(g15) == 1 and g15[0]["count"] == 1, "type-15 pool group malformed"
    p = g15[0]["records"][0]
    pool_off = p["off_sector"] << h["shift"]
    pool_win = (pool_off, p["len_sectors"] << h["shift"])
    pool, pool_end = parse_pool(d, pool_off, pool_win[1])
    pool_pad_end = pool_off + pool_win[1]
    pad = d[pool_end:pool_pad_end]
    pad_zero = (len(set(pad)) == 0) or (set(pad) == {0})
    print(f"   POOL @ {pool_off:#x}: {len(pool)} names, end {pool_end:#x}, "
          f"pad {len(pad)} B all-zero={pad_zero}")
    for e in pool:
        print(f"     ({e['wintype']:2d},{e['ordinal']:2d}) {e['name']}")
    inv["pool"] = {"file_off": pool_off, "window": pool_win,
                   "end": pool_end, "pad_md5": md5(pad),
                   "entries": [{k: e[k] for k in ("entry_len", "wintype", "ordinal", "name")} for e in pool]}
    pmap = {(e["wintype"], e["ordinal"]): e["name"] for e in pool}

    for g in groups:
        wint = g["wintype"]
        t = {"type_id": g["type_id"], "wintype": wint,
             "wname": WT_NAME.get(wint, f"type{wint}"), "count": g["count"], "resources": []}
        for r in g["records"]:
            off = r["off_sector"] << h["shift"]
            win = r["len_sectors"] << h["shift"]
            body = d[off:off+win]
            name = None
            if r["name_id"] & 0x8000:
                name = pmap.get((wint, r["name_id"] & 0x7FFF))  # None = pool-orphan
            cls = "NAMEPOOL(15)" if wint == 15 else classify(body)
            ent = {"type": wint, "type_name": t["wname"], "name_id": r["name_id"],
                   "resolved_name": name, "flags": r["flags"],
                   "off_sector": r["off_sector"], "len_sectors": r["len_sectors"],
                   "file_off": off, "window_len": win, "md5": md5(body), "class": cls}
            t["resources"].append(ent)
            inv["resources"].append(ent)
            nm = name if name else (f"<orphan {r['name_id']:#06x}>" if r["name_id"] & 0x8000
                                    else str(r["name_id"]))
            print(f"     type={wint:2d} {t['wname']:13s} name={nm:14s} "
                  f"sec={r['off_sector']:#05x} len={r['len_sectors']} "
                  f"flags={r['flags']:#06x} @ {off:#x} md5={ent['md5'][:12]}… {cls}")
            # extract window
            od = os.path.join(OUTBASE, tag)
            os.makedirs(od, exist_ok=True)
            fn = f"{wint:02d}_{(name or 'anon').replace('/', '_')}_{r['off_sector']:03x}.bin"
            open(os.path.join(od, fn), "wb").write(body)
        inv["types"].append(t)

    # contiguity audit: resource windows must tile [first_sector, EOF)
    secs = sorted((r["off_sector"], r["len_sectors"]) for r in inv["resources"])
    first = secs[0][0]
    cur = first
    for s, l in secs:
        assert s == cur, f"sector gap: expect {cur:#x}, got {s:#x}"
        cur += l
    assert cur << h["shift"] == len(d), f"bodies end {(cur<<h['shift']):#x} != EOF {len(d):#x}"
    inv["tail_window"] = {"first_sector": first,
                          "file_off": first << h["shift"],
                          "len": len(d) - (first << h["shift"]),
                          "md5": md5(d[first << h["shift"]:])}
    print(f"   TAIL: windows tile [{first:#x}<<9 .. EOF) = {inv['tail_window']['len']} B "
          f"md5={inv['tail_window']['md5']}")
    orphans = [r for r in inv["resources"] if r["resolved_name"] is None
               and r["name_id"] & 0x8000 and r["type"] != 15]
    if orphans:
        print(f"   POOL-ORPHANS: {len(orphans)} named resources with no pool entry: "
              + ", ".join(f"type{r['type']}#{r['name_id']&0x7fff}({r['class']})" for r in orphans))
    # post-fixup zero pad: walk segtable -> last segment -> its fixup table
    st = h["segtable_file"]
    last = st + (h["segs"] - 1) * 8
    seg_off = rd16(d, last) << h["shift"]
    seg_len = rd16(d, last + 2)
    fix_cnt = rd16(d, seg_off + seg_len)
    fix_end = seg_off + seg_len + 2 + fix_cnt * 8
    pad = d[fix_end:first << h["shift"]]
    inv["post_fixup_pad"] = {"fixup_table_file": seg_off + seg_len,
                             "fixup_count": fix_cnt, "fixup_end": fix_end,
                             "pad_len": len(pad), "pad_all_zero": set(pad) <= {0}}
    print(f"   POST-FIXUP: last-seg img ends {seg_off+seg_len:#x}, fixups {fix_cnt} recs "
          f"-> table ends {fix_end:#x}; pad to tail {len(pad)} B "
          f"all-zero={inv['post_fixup_pad']['pad_all_zero']}")
    # per-window data-end census (last nonzero byte + 1 within each window)
    for r in inv["resources"]:
        off, win = r["file_off"], r["window_len"]
        body = d[off:off+win]
        nz = max((i for i, b in enumerate(body) if b), default=-1) + 1
        r["data_end"] = nz
        r["window_pad"] = win - nz
    print("   window data-end census: "
          + ", ".join(f"{r['type_name']}#{(r['resolved_name'] or hex(r['name_id']))}:"
                      f"{r['data_end']}/{r['window_len']}" for r in inv["resources"]))
    return inv

def main():
    allinv = {}
    for tag, path in TARGETS.items():
        allinv[tag] = scan(tag, path)
        print()
    os.makedirs(OUTBASE, exist_ok=True)
    out = os.path.join(OUTBASE, "inventory.json")
    with open(out, "w") as f:
        json.dump(allinv, f, indent=1)
    print(f"inventory -> {out}")

if __name__ == "__main__":
    main()
