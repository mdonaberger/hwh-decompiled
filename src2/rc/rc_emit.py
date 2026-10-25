#!/usr/bin/env python3
"""rc_emit.py - path-B resource emitter + RC-bind merge (ticket 004).

Subcommands:
  verify TAG TARGET   Re-render the resource TABLE + tail WINDOW of target TAG
                      purely from src2/rc/data/ (inventory.json + extracted
                      .bin windows) and byte-compare against the real file.
                      The render never reads the target.
  strip TARGET OUT    Inverse transform: remove table + post-fixup pad + tail,
                      shift header tables / segtable sectors down -> a
                      resource-less candidate-shaped EXE (self-test input).
  merge CAND META OUT The cutover transform (the RC-bind reimplementation):
                      insert the 272/332-B table at the candidate's degenerate
                      NE+0x24 position (before resident names), re-map segtable
                      offSector values (+ds uniformly), zero-pad after the last
                      fixup byte to the tail sector, append the tail.
                      NE+0x24 := NE-relative table offset (Borland convention),
                      NE+0x2C (the one FILE-ABSOLUTE field) += table_len.
                      META JSON: {table_file, tail_file, first_sector, ds}.
                      NOTE: merge is the strip-inverse replay; it shifts the
                      candidate body by table_len bytes and is only self-
                      consistent when the candidate's body was ALREADY
                      shifted by exactly table_len (the selftest input).
  build TAG CAND OUT  Real-candidate RC-bind for a REAL TLINK-linked image
                      (skel43 boot product).  Same header surgery as merge,
                      but the body is SPLIT at its first segment sector so it
                      stays sector-aligned after the table insertion: the
                      segtable is remapped +ds (the sector delta of the body
                      re-alignment), the header chunk (resident..nonres..pre-
                      body pad) and the body+fixup chunk keep their order,
                      then zero-pad to the target's ABSOLUTE tail sector
                      (first_sector<<shift) and append the tail.  The TABLE
                      bytes are load_data's render, so the resource entries'
                      off_sector values stay the target's absolute sector
                      numbers - the tail therefore MUST land at the target's
                      absolute sector for TABLE md5 equality.  WINDOW
                      INVARIANT: TABLE md5 and TAIL md5 == the target's
                      (gated by validate43.py rcgate).
  selftest TAG TARGET strip -> merge -> assert md5(OUT) == md5(TARGET).

Measured laws this encodes (rc_scan.py runs, 2026-10-23):
  * Borland NE table offsets are NE-HEADER-relative; NE+0x2C (nonresident)
    is FILE-ABSOLUTE.  TLINK 7.1 with no resources writes NE+0x24 :=
    resident-name offset (degenerate empty table) and NE+0x34 = 0.
  * The target's resource table sits at file NE+0x198 (both EXEs), 272 B
    (HH16) / 332 B (UNLOCK), followed flush by resident names.
  * Post-fixup zero pad (684 B HH16 / 996 B UNLOCK) precedes the first
    body sector; bodies tile [first_sector<<9 .. EOF) exactly.
"""
import hashlib, json, os, struct, sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA = os.path.join(REPO, "src2/rc/data")
TARGETS = {"hh16": os.path.join(REPO, "iso_extract/HH16.EXE"),
           "unlock": os.path.join(REPO, "iso_extract/UNLOCK.EXE")}

def rd16(d, o): return struct.unpack_from("<H", d, o)[0]
def rd32(d, o): return struct.unpack_from("<I", d, o)[0]
def md5(b): return hashlib.md5(b).hexdigest()

def load_data(tag):
    """Render table + tail from the extracted data dir only."""
    inv = json.load(open(os.path.join(DATA, "inventory.json")))[tag]
    shift = inv["header"]["shift"]
    t = bytearray(struct.pack("<H", shift))
    for g in inv["types"]:
        t += struct.pack("<HHI", g["type_id"], g["count"], 0)
        for r in g["resources"]:
            t += struct.pack("<HHHHI", r["off_sector"], r["len_sectors"],
                             r["flags"], r["name_id"], 0)
    t += struct.pack("<H", 0)
    assert len(t) == inv["table_len"], "table render size mismatch"
    wins = sorted(inv["resources"], key=lambda r: r["off_sector"])
    tail = bytearray()
    for r in wins:
        fn = os.path.join(DATA, tag, f"{r['type']:02d}_"
                          f"{(r['resolved_name'] or 'anon').replace('/', '_')}_"
                          f"{r['off_sector']:03x}.bin")
        w = open(fn, "rb").read()
        assert len(w) == r["window_len"], f"window file size {fn}"
        tail += w
    return bytes(t), bytes(tail), inv

def cmd_verify(tag, target):
    t_open = open(target, "rb").read()
    tbl, tail, inv = load_data(tag)
    h = inv["header"]
    ok1 = tbl == t_open[h["res_table_file"]:h["res_table_file"] + len(tbl)]
    tw = inv["tail_window"]
    ok2 = tail == t_open[tw["file_off"]:]
    print(f"[{tag}] emitted TABLE {len(tbl)} B  md5 {md5(tbl)}  match={ok1}")
    print(f"[{tag}] emitted TAIL  {len(tail)} B  md5 {md5(tail)}  match={ok2}")
    print(f"[{tag}] target file md5 {md5(t_open)}")
    assert ok1 and ok2, "EMIT MISMATCH"
    print(f"[{tag}] VERIFY PASS: emitted section == target bytes")
    return 0

def _remap_segtable(d, ne, ds):
    segs = rd16(d, ne + 0x1C)
    st = ne + rd16(d, ne + 0x22)
    for i in range(segs):
        o = st + i * 8
        struct.pack_into("<H", d, o, rd16(d, o) + ds)

def cmd_strip(target, out):
    d = bytearray(open(target, "rb").read())
    ne = rd32(d, 0x3C)
    t0 = ne + rd16(d, ne + 0x24)
    t1 = ne + rd16(d, ne + 0x26)              # resident names follow flush
    tag = next(k for k, v in TARGETS.items() if os.path.abspath(v) == os.path.abspath(target))
    inv = json.load(open(os.path.join(DATA, "inventory.json")))[tag]
    shift = inv["header"]["shift"]
    first = inv["tail_window"]["first_sector"] << shift
    t_seg0 = rd16(d, ne + rd16(d, ne + 0x22))
    ds = 0                                     # round-trip-faithful: values kept
    prefix = bytearray(d[:t0])
    _remap_segtable(prefix, ne, -ds)
    body = d[t1:first]                         # resident..post-fixup pad
    out_d = bytearray(prefix)
    out_d += body
    ne2 = rd32(out_d, 0x3C)
    # degenerate TLINK shape: every table offset physically moved down by the
    # removed table bytes; NE-relative fields (entry/resident/modref/imported)
    # follow, nonres (absolute) already handled below, and NE+0x24 := the
    # resident's new NE-relative value (TLINK writes res := resident when empty)
    for off in (0x04, 0x26, 0x28, 0x2A):
        struct.pack_into("<H", out_d, ne2 + off, rd16(out_d, ne2 + off) - (t1 - t0))
    struct.pack_into("<H", out_d, ne2 + 0x24, rd16(out_d, ne2 + 0x26))
    struct.pack_into("<I", out_d, ne2 + 0x2C, rd32(out_d, ne2 + 0x2C) - (t1 - t0))
    open(out, "wb").write(out_d)
    print(f"[strip {tag}] {len(d)} -> {len(out_d)} B (table {t1-t0} B @ {t0:#x}, "
          f"ds={ds}) md5 {md5(out_d)}")
    return {"tag": tag, "ds": ds, "first_sector": inv["tail_window"]["first_sector"]}

def cmd_merge(cand, meta_path, out):
    c = bytearray(open(cand, "rb").read())
    meta = json.load(open(meta_path))
    tbl = open(meta["table_file"], "rb").read()
    tail = open(meta["tail_file"], "rb").read()
    first_sector = meta["first_sector"]
    ds = meta["ds"]
    ne = rd32(c, 0x3C)
    res_pos = ne + rd16(c, ne + 0x24)          # degenerate position (= resident)
    assert rd16(c, ne + 0x26) == rd16(c, ne + 0x24), "candidate not resource-less shaped"
    _remap_segtable(c, ne, ds)
    out_d = bytearray(c[:res_pos])
    out_d += tbl
    struct.pack_into("<H", out_d, ne + 0x24, res_pos - ne)  # NE-relative value
    for off in (0x04, 0x26, 0x28, 0x2A):       # restore target NE-relative values
        struct.pack_into("<H", out_d, ne + off, rd16(out_d, ne + off) + len(tbl))
    struct.pack_into("<I", out_d, ne + 0x2C, rd32(out_d, ne + 0x2C) + len(tbl))
    out_d += c[res_pos:]                       # resident..last fixup/pad byte
    pad = (first_sector << rd16(out_d, ne + 0x32)) - len(out_d)
    assert pad >= 0, f"negative pad {pad}"
    out_d += b"\x00" * pad
    out_d += tail
    open(out, "wb").write(out_d)
    print(f"[merge] +table {len(tbl)} B @ {res_pos:#x}, ds={ds}, pad {pad} B, "
          f"tail {len(tail)} B -> {len(out_d)} B md5 {md5(out_d)}")
    return 0

def cmd_build(tag, cand, out):
    """RC-bind a REAL resource-less TLINK candidate (skel43 boot product).

    Layout law (measured on the widened skel43 candidates + both targets,
    2026-10-23): header chunk [0, res_pos) + degenerate table slot, header
    tables [res_pos, first body sector) (resident, modref, imported names,
    entry table, nonresident names, pre-body pad), body sectors (segment
    data), fixup table after the last segment byte, EOF.  Same order as the
    targets minus TABLE and TAIL - so the transform is: insert TABLE at
    res_pos, re-sector-align the body start (pad absorbs table_len % sector),
    remap the segtable +ds sectors, pad to the target's absolute tail sector,
    append the TAIL."""
    tbl, tail, inv = load_data(tag)
    tw = inv["tail_window"]
    shift = inv["header"]["shift"]
    T = len(tbl)
    c = bytearray(open(cand, "rb").read())
    ne = rd32(c, 0x3C)
    assert rd16(c, ne + 0x32) == shift, "candidate align shift != inventory"
    res_pos = ne + rd16(c, ne + 0x24)
    assert rd16(c, ne + 0x26) == rd16(c, ne + 0x24), \
        "candidate not resource-less shaped"
    st = ne + rd16(c, ne + 0x22)
    live = [rd16(c, st + i * 8) for i in range(rd16(c, ne + 0x1C))]
    live = [s for s in live if s]
    assert live, "candidate has no live segments"
    b_sec = min(live)
    B_c = b_sec << shift
    assert res_pos < B_c <= len(c), "degenerate table slot not before body"
    new_B = (B_c + T + (1 << shift) - 1) & ~((1 << shift) - 1)
    ds = (new_B >> shift) - b_sec
    _remap_segtable(c, ne, ds)
    out_d = bytearray(c[:res_pos])
    out_d += tbl
    struct.pack_into("<H", out_d, ne + 0x24, res_pos - ne)
    for off in (0x04, 0x26, 0x28, 0x2A):       # NE-relative tables shifted up
        struct.pack_into("<H", out_d, ne + off, rd16(out_d, ne + off) + T)
    struct.pack_into("<I", out_d, ne + 0x2C, rd32(out_d, ne + 0x2C) + T)
    out_d += c[res_pos:B_c]                    # resident..entry..nonres..pad
    pad = new_B - len(out_d)
    assert pad >= 0, f"negative body pad {pad}"
    out_d += b"\x00" * pad
    out_d += c[B_c:]                           # segments + trailing fixup table
    pad2 = (tw["first_sector"] << shift) - len(out_d)
    assert pad2 >= 0, "candidate body+fixups overrun the target tail sector"
    out_d += b"\x00" * pad2
    out_d += tail
    open(out, "wb").write(out_d)
    print(f"[build {tag}] +table {T} B @ {res_pos:#x}, body {B_c:#x}->{new_B:#x} "
          f"(ds={ds}), pads {pad}+{pad2} B, tail {len(tail)} B @ "
          f"{tw['first_sector'] << shift:#x} -> {len(out_d)} B md5 {md5(out_d)}")
    return 0

def _dump(tag, name, blob):
    p = os.path.join(DATA, f"selftest_{tag}_{name}.bin")
    open(p, "wb").write(blob)
    return p

def cmd_selftest(tag, target):
    work = os.path.join(DATA, f"selftest_{tag}.bin")
    meta = cmd_strip(target, work)
    tbl, tail, inv = load_data(tag)
    dj = os.path.join(DATA, f"selftest_{tag}.json")
    json.dump({"table_file": _dump(tag, "table", tbl),
               "tail_file": _dump(tag, "tail", tail),
               "first_sector": meta["first_sector"], "ds": meta["ds"]},
              open(dj, "w"))
    out = os.path.join(DATA, f"selftest_{tag}.EXE")
    cmd_merge(work, dj, out)
    got = md5(open(out, "rb").read())
    want = md5(open(target, "rb").read())
    ok = got == want
    print(f"[selftest {tag}] merged md5 {got}  target md5 {want}  match={ok}")
    for p in (work, dj, out,
              os.path.join(DATA, f"selftest_{tag}_table.bin"),
              os.path.join(DATA, f"selftest_{tag}_tail.bin")):
        if os.path.exists(p):
            os.remove(p)
    assert ok, "SELFTEST FAIL"
    print(f"[selftest {tag}] PASS: strip->merge round-trip == target")
    return 0

def main():
    a = sys.argv[1:]
    if not a:
        print(__doc__); return 2
    if a[0] == "verify":
        return cmd_verify(a[1], a[2])
    if a[0] == "strip":
        return cmd_strip(a[1], a[2])
    if a[0] == "merge":
        return cmd_merge(a[1], a[2], a[3])
    if a[0] == "build":
        return cmd_build(a[1], a[2], a[3])
    if a[0] == "selftest":
        return cmd_selftest(a[1], a[2])
    print(__doc__); return 2

if __name__ == "__main__":
    sys.exit(main())
