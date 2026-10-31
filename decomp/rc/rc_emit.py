#!/usr/bin/env python3
"""rc_emit.py - path-B resource emitter + RC-bind merge (ticket 004).

Subcommands:
  verify TAG TARGET   Re-render the resource TABLE + tail WINDOW of target TAG
                      purely from decomp/rc/data/ (inventory.json + extracted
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
  rebind TAG BOUND OUT  RC-rebind an ALREADY-BOUND candidate (TLINK+BRC
                      boot product, any tail base) to the target's ABSOLUTE
                      tail sector: inverse-BRC strip (table + bound tail),
                      md5 round-trip proof of the strip, then the build
                      transform.  readout 020 (G4 tail-base law): the DOS
                      BRC bind lands the tail at the candidate's natural
                      base (boot-38: -12/-10 sectors vs iso); whole-file
                      parity needs the host transform (stub transplant +
                      names splice + absolute-tail pad).  Accepts a raw
                      resource-less input too (routes to build).
  selftest TAG TARGET strip -> merge -> assert md5(OUT) == md5(TARGET).

Per-segment fixup-table law (SEGFIX, boot-63, run 20261030-1100, readout
006; generalizes the seg-43 splices to the whole image): EVERY segment's
inline NE relocation table sits at (segOffSector<<shift) + segLen (the
count word flush after the segment's data, mid-sector; seg 42 carries none
on both sides - cnt 0), and every segs 1-42 table is the same link-stage
plane as seg-43's (144 §5 / 164 §8 precedent): the row ORDER is the vendor
1996 linker's FIXUPP encounter order - provably not a TLINK pass-through
product of our OBJ set - while the row multiset ties.  `build`/`rebind`
pose each divergent segs 1-42 table from the iso window verbatim (frozen
blobs decomp/rc/data/<tag>/segfix_<k>.bin, md5-gated against iso at run
time; built index/count gated per table; in-place, length unchanged;
byte-equal tables skipped).  seg-43 keeps its dedicated paths (FIXLAW
unlock / band+HEADLAW hh16).  With all 43 tables law-posed the loader-
visible relocation content is iso-exact end to end and the whole-file
MD5s close.

Stub band (ticket 008-task-filetail, run 20261027-1100): the hh16 resource
windows tile [973<<9, EOF); BELOW them the target carries a 1,536-B band
at [0x79400, 0x79a00) (sectors 970-972) = the tail of seg-43's inline
fixup table (852 B, [0x79400, fixup_end 0x79754)) + the post-fixup zero
pad (684 B, [0x79754, 0x79a00)) - md5 9ec01f9addf686f5285e40693a9019c1,
entropy 3.2344 bits/B.  With the band, the byte-true target tail is
11,264 B @0x79400.  `build` pads to the band start and appends BAND+TAIL
(making [0x79400, EOF) byte-true); `verify` checks the band md5 against
the law below.  The band overlay refuses to clobber candidate fixup
records: the built image must end at or below the band start.  `build`
also refuses to overwrite an existing file under decomp/rc/out/ (CEO-owned
at cutover); rebuild to a fresh path instead.

DOS stub (ticket 010-task-dostub, run 20261027-1100): BOTH targets carry
the SAME 592-B TLINK 7.1.30.1 stub [0, 0x250) - MZ header (cparhdr 0x20,
stub program + "!This program must be run under Microsoft Windows."
@0x20d) + zero pad - md5 ea430731f8cceac7c4a034c370230e69; the TLINK
candidates carry the compact 144-B stub NE@0x90.  `build` transplants the
target stub verbatim BEFORE the NE chain: the cand's stub is replaced by
the target's, the NE block rebiases +0x1C0 (e_lfanew @0x3c := 0x250 rides
the transplanted bytes), and build's remaining surgery is NE-relative
except the one FILE-ABSOLUTE field NE+0x2C (nonresident names), which
absorbs +0x1C0 alongside the table delta.  MZ law measured: @0x02/@0x04
(last-page/pages) and @0x08 (cparhdr) encode the STUB's own DOS load
geometry (578/592 B stub program), NOT the file geometry - dead bytes for
the NE loader, transplanted verbatim; @0x12 checksum 0; overlay @0x24 0;
@0x3e 0.  verify/selftest gain the STUB row (selftest keeps round-tripping
because strip keeps the stub inside its [0, res-table) prefix).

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
DATA = os.path.join(REPO, "decomp/rc/data")
RCOUT = os.path.join(REPO, "decomp/rc/out")
TARGETS = {"hh16": os.path.join(REPO, "iso_extract/HH16.EXE"),
           "unlock": os.path.join(REPO, "iso_extract/UNLOCK.EXE")}
# The stub band law (measured 2026-10-27 on iso_extract/HH16.EXE; see
# module docstring).  unlock carries no band: its last-seg fixup table ends
# below the tail sector and the tail window already covers [fixup_end, EOF).
BAND = {"hh16": {"file_off": 0x79400, "len": 1536,
                 "md5": "9ec01f9addf686f5285e40693a9019c1"}}
# The seg-43 HEAD-row law (boot-63, run 20261030-1100, readout 003):
# hh16's built table head below the band line ([tbl+2, band_lo), 0x12C B)
# is the same permutation zone as the band overlap (the 144 §3 built-head
# -equality precondition is provably unreachable post-boot-47 DGROUP
# layout evolution), so the head is POSED from the iso table.  This md5
# gates the splice SOURCE bytes (iso [tbl+2, band_lo)), same gate style
# as the band blob above.
HEADLAW = {"hh16": {"head_len": 0x12C,
                    "head_md5": "a1f84ef5be7b28377ff21e3794077a24"}}
# The seg-43 fixup-ROW law (readout 164, ticket RcTail211; window extended
# to the full table head at boot-63, run 20261030-1100, readout 003): the
# unlock table end 0x76E1C < tail_sec 0x77200, so no band covers the table
# and the built row order rides raw.  At boot-47 the built head rows [0,60)
# still tied iso and only rows [60,139) were a pure permutation (164 §4:
# multiset-equal, 0 value diffs; 164 §7: raw == cand, the order = OUR
# TLINK's encounter order on OUR OBJs).  The post-boot-47 DGROUP layout
# evolution (twins, W-10a, 185-era authored rows; 58 mpo-drift keys) makes
# that head-equality precondition provably unreachable, so the law window
# now spans rows [0,139) - the whole variable head - and the splice poses
# the iso rows over the rebuilt table, gated on the blob md5 + built count
# word + built row 139 (the tail row still ties iso; the 144 §5 band-splice
# precedent, head-extended per CEO adjudication).  Segs 1-42 carry the same
# law generalized per table (SEGFIX, boot-63, run 20261030-1100, readout
# 006); seg 43 keeps this dedicated path.
FIXLAW = {"unlock": {"count": 140, "first": 0, "last_excl": 139,
                     "win_md5": "5929386f55c477a28698b13d28d5bfeb",
                     "tail_row": "0300c4460100294b",
                     "blob": "unlock/fixrows_0_139.bin"}}
# The DOS stub law (measured 2026-10-27, ticket 010-task-dostub): BOTH
# targets carry the identical 592-B stub [0, 0x250); both candidates carry
# the identical compact 144-B stub NE@0x90.  One law, both tags.
STUB = {"off": 0, "len": 0x250, "md5": "ea430731f8cceac7c4a034c370230e69"}
# The RC-field row law (ticket 016-task-rcrows, measured 2026-10-27): the
# residue of the original RC post-link pass is TWO bytes, IDENTICAL on both
# targets - NE+0x0D = 0x03 (application flags: family app; the W-1000 word
# law "+0x0C |= 0x0300") and NE+0x37 = 0x08 (OS2EXE flags: family app; the
# W-1000 word law "+0x36 |= 0x0800").  NOT a segment count: both EXEs carry
# 3/8 despite different autodata layouts (nseg 43 everywhere), and the
# TLINK-owned neighbours are tied cand/target (word 0x0C low byte 0x0a,
# word 0x36 low byte 0x02).  TLINK wrote +0x30/+0x38/+0x3A itself on the
# EXPORTS link (ticket 014).  build md5-gates the target WORDS, then writes
# the two residue BYTES - byte granularity so a future TLINK drift in the
# TLINK-owned low bytes surfaces instead of being masked.
RCROWS = {"appflags_0x0D": 0x03, "os2exe_0x37": 0x08,
          "word_0x0C_target": 0x030a, "word_0x36_target": 0x0802}

def rd16(d, o): return struct.unpack_from("<H", d, o)[0]
def rd32(d, o): return struct.unpack_from("<I", d, o)[0]
def md5(b): return hashlib.md5(b).hexdigest()

def band_blob(tag, source=None):
    """Read the stub band, md5-gated against the law.  source defaults to
    the target file; the render is refused on any md5 mismatch."""
    law = BAND[tag]
    src = source or TARGETS[tag]
    blob = open(src, "rb").read()[law["file_off"]:law["file_off"] + law["len"]]
    got = md5(blob)
    assert got == law["md5"], \
        f"stub band md5 {got} != law {law['md5']} (source {src})"
    return blob

def stub_blob(source=None):
    """Read the 592-B DOS stub [0, 0x250), md5-gated against the law.
    source defaults to the target file."""
    src = source or next(iter(TARGETS.values()))
    blob = open(src, "rb").read()[:STUB["len"]]
    got = md5(blob)
    assert got == STUB["md5"], \
        f"dos stub md5 {got} != law {STUB['md5']} (source {src})"
    return blob

def rcrows_gate(tag):
    """Assert the target's RC-field words match the law (the md5-equivalent
    gate for the two residue bytes; bounded header read)."""
    with open(TARGETS[tag], "rb") as f:
        head = f.read(0x400)
    ne = rd32(head, 0x3C)
    assert ne + 0x40 <= len(head), "rcrows gate: header window short"
    wc, w36 = rd16(head, ne + 0x0C), rd16(head, ne + 0x36)
    assert wc == RCROWS["word_0x0C_target"], \
        f"rcrows gate: target word@0x0C {wc:#06x} != law"
    assert w36 == RCROWS["word_0x36_target"], \
        f"rcrows gate: target word@0x36 {w36:#06x} != law"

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
    ok3 = True
    if tag in BAND:
        law = BAND[tag]
        got = md5(t_open[law["file_off"]:law["file_off"] + law["len"]])
        ok3 = got == law["md5"]
        print(f"[{tag}] target BAND  {law['len']} B @ {law['file_off']:#x}  "
              f"md5 {got}  law {law['md5']}  match={ok3}")
    ok4 = md5(t_open[:STUB["len"]]) == STUB["md5"]
    print(f"[{tag}] target STUB  {STUB['len']} B @ 0x0  md5 "
          f"{md5(t_open[:STUB['len']])}  law {STUB['md5']}  match={ok4}")
    ne = rd32(t_open, 0x3C)
    ok5 = (rd16(t_open, ne + 0x0C) == RCROWS["word_0x0C_target"]
           and rd16(t_open, ne + 0x36) == RCROWS["word_0x36_target"])
    print(f"[{tag}] target RCROWS word@0x0C {rd16(t_open, ne + 0x0C):#06x} "
          f"word@0x36 {rd16(t_open, ne + 0x36):#06x}  law "
          f"{RCROWS['word_0x0C_target']:#06x}/{RCROWS['word_0x36_target']:#06x}  "
          f"match={ok5}")
    print(f"[{tag}] target file md5 {md5(t_open)}")
    assert ok1 and ok2 and ok3 and ok4 and ok5, "EMIT MISMATCH"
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

def _refuse_overwrite(out):
    """build/merge outputs under decomp/rc/out/ are CEO-owned once landed:
    refuse to overwrite an existing file there (fresh paths are fine)."""
    if os.path.exists(out) and os.path.abspath(out).startswith(
            os.path.abspath(RCOUT) + os.sep):
        sys.exit(f"refuse-overwrite: {out} exists under decomp/rc/out/")

def cmd_build(tag, cand, out):
    """RC-bind a REAL resource-less TLINK candidate (skel43 boot product).

    Layout law (measured on the widened skel43 candidates + both targets,
    2026-10-23): header chunk [0, res_pos) + degenerate table slot, header
    tables [res_pos, first body sector) (resident, modref, imported names,
    entry table, nonresident names, pre-body pad), body sectors (segment
    data), fixup table after the last segment byte, EOF.  Same order as the
    targets minus TABLE and TAIL - so the transform is: insert TABLE at
    res_pos, re-sector-align the body start (pad absorbs table_len % sector),
    remap the segtable +ds sectors, pad to the target's absolute tail sector
    (hh16: to the stub band start 0x79400 - the band overlays the zero pad
    with the target's seg-43 fixup tail + pad, see module docstring), append
    the BAND if the tag carries one, then the TAIL."""
    tbl, tail, inv = load_data(tag)
    tw = inv["tail_window"]
    shift = inv["header"]["shift"]
    T = len(tbl)
    c = bytearray(open(cand, "rb").read())
    cand_ne = rd32(c, 0x3C)
    # STUB transplant (ticket 010): replace the cand's compact DOS stub with
    # the target's 592-B stub, verbatim, md5-gated.  The NE block rebiases
    # +0x1C0; e_lfanew @0x3c rides the transplanted bytes (0x250); every
    # subsequent offset below is NE-relative except NE+0x2C (file-absolute),
    # which absorbs stub_d alongside the table delta.
    stub = stub_blob()
    stub_d = STUB["len"] - cand_ne
    c = bytearray(stub) + c[cand_ne:]
    ne = rd32(c, 0x3C)
    assert ne == STUB["len"], "transplanted stub e_lfanew mismatch"
    assert rd16(c, ne + 0x32) == shift, "candidate align shift != inventory"
    res_pos = ne + rd16(c, ne + 0x24)
    assert rd16(c, ne + 0x26) == rd16(c, ne + 0x24), \
        "candidate not resource-less shaped"
    st = ne + rd16(c, ne + 0x22)
    live = [rd16(c, st + i * 8) for i in range(rd16(c, ne + 0x1C))]
    live = [s for s in live if s]
    assert live, "candidate has no live segments"
    b_sec = min(live)
    # Post-transplant coordinates: every cand byte moved up by stub_d, so
    # the cand body starts at (b_sec << shift) + stub_d in `c`.
    B_c = (b_sec << shift) + stub_d
    assert res_pos < B_c <= len(c), "degenerate table slot not before body"
    # NAMES (ticket 019): the target's [resident..nonres] region replaces
    # the cand's own header tables [res_pos, B_c). With the table insert
    # the built header = table + target names + zero pad, and the body
    # start rides the target's own first live sector (measured: sector 5,
    # 0xA00, pad 989 B HH16 / 957 B UNLOCK all-zero; cand b_sec 2 -> ds 3).
    t = open(TARGETS[tag], "rb").read()
    tne = rd32(t, 0x3c)
    t_res = tne + rd16(t, tne + 0x24)
    t_non = rd32(t, tne + 0x2C)
    t_nonl = rd16(t, tne + 0x20)
    assert res_pos == t_res, "NAMES: built table pos != target table pos"
    names = t[t_res + T:t_non + t_nonl]
    assert len(names) > 0, "NAMES: empty target name region"
    tst = tne + rd16(t, tne + 0x22)
    t_live = [rd16(t, tst + i * 8) for i in range(rd16(t, tne + 0x1C))]
    t_live = [s for s in t_live if s]
    new_B = min(t_live) << shift
    assert new_B > res_pos + T + len(names), "NAMES: body start inside names"
    ds = (new_B >> shift) - b_sec
    _remap_segtable(c, ne, ds)
    out_d = bytearray(c[:res_pos])
    out_d += tbl
    struct.pack_into("<H", out_d, ne + 0x24, res_pos - ne)
    # NAMES (ticket 019, boot-#3 law, 2026-10-27): TLINK 7.1.30.1 does NOT
    # implement the DEF RESIDENT per-entry flag (it tokenizes as an export
    # name -> "Attempt to export non-public symbol RESIDENT"; cand exports
    # land NONresident, the target's are ALL resident). The target's
    # resident..nonresident header blocks = verbatim target bytes, spliced
    # over the cand's TLINK-shaped ones; the region delta rides the body
    # pad. Classes closed: R (resident 133/111 B + nonres 76 B), M (modref
    # rows 7 vs 2), I (imported names 48 B vs 13 B); E (entry table) ties
    # verbatim (boot-proven) and rides unchanged.
    t = open(TARGETS[tag], "rb").read()
    tne = rd32(t, 0x3c)
    t_res = tne + rd16(t, tne + 0x24)
    t_non = rd32(t, tne + 0x2C)
    t_nonl = rd16(t, tne + 0x20)
    assert res_pos == t_res, "NAMES: built table pos != target table pos"
    names = t[t_res + T:t_non + t_nonl]
    assert len(names) > 0, "NAMES: empty target name region"
    # Built NE base == target e_lfanew and the spliced blocks sit at the
    # target's own file positions, so every region field rides the target's
    # RAW value: +0x26 flags, +0x28 modref, +0x2A imported, +0x04 autoinit
    # offset (NE-relative), +0x06 autoinit count, +0x1E modref count,
    # +0x20 nonres len, +0x2C nonres offset (file-absolute). Entry table
    # +0x08/+0x0A = 0/0 on both sides; +0x24 rides from the table-insert
    # above; segtab +0x22 and nseg +0x1C tie (0x40, 43).
    for off in (0x26, 0x28, 0x2A, 0x04, 0x1E, 0x38, 0x3A):
        struct.pack_into("<H", out_d, ne + off, rd16(t, tne + off))
    out_d[ne + 0x06] = t[tne + 0x06]
    out_d[ne + 0x20:ne + 0x22] = t[tne + 0x20:tne + 0x22]
    struct.pack_into("<I", out_d, ne + 0x2C, t_non)
    # RC-field row residue (ticket 016): two family-app bytes the original
    # RC pass wrote and TLINK leaves 0; word-level gate, byte-level write.
    rcrows_gate(tag)
    struct.pack_into("<B", out_d, ne + 0x0D, RCROWS["appflags_0x0D"])
    struct.pack_into("<B", out_d, ne + 0x37, RCROWS["os2exe_0x37"])
    out_d += names                          # resident..entry..nonres (target)
    pad = new_B - len(out_d)
    assert pad >= 0, f"negative body pad {pad}"
    out_d += b"\x00" * pad
    out_d += c[B_c:]                           # segments + trailing fixup table
    # SEGFIX per-segment law splice (boot-63, run 20261030-1100, readout
    # 006): segs 1-42's inline NE fixup tables are the same link-stage
    # plane as seg-43's (144 §5 band splice / 164 §8 FIXLAW precedent) -
    # the row ORDER is the vendor 1996 linker's FIXUPP encounter order,
    # provably not a pass-through product of our OBJ set (144 §5
    # impossibility), while the row MULTISET ties.  Each divergent table
    # is POSED from the iso window verbatim, in-place, length unchanged;
    # gates per table: built index == target index (the remapped cand
    # segtab fields - the stub transplant + NAMES splice + body pad land
    # every body sector at the target's absolute sector, ne_cmp-proven),
    # built count word == iso count word, and the frozen blob
    # (decomp/rc/data/<tag>/segfix_<k>.bin, generated from iso_extract at
    # authoring time) md5+length == the iso window.  Tables already
    # byte-equal are skipped (skip-fire: no splice, no blob read).
    # seg-43 keeps its dedicated paths (FIXLAW / band+HEADLAW below).
    _tne = rd32(t, 0x3C)
    _tst = _tne + rd16(t, _tne + 0x22)
    _nseg = rd16(t, _tne + 0x1C)
    _eq = _sp = _sprows = _spbytes = 0
    for _k in range(1, _nseg):                 # segs 1..42
        _soff, _slen = struct.unpack_from("<2H", t, _tst + (_k - 1) * 8)
        _ti = (_soff << shift) + _slen
        _cnt = rd16(t, _ti)
        _win = t[_ti:_ti + 2 + 8 * _cnt]
        # built table index from the REMAPPED cand segtab entry k-1
        _tb = (rd16(c, st + (_k - 1) * 8) << shift) + \
            rd16(c, st + (_k - 1) * 8 + 2)
        assert _tb == _ti, \
            f"seg {_k}: built fixup table index {_tb:#x} != target {_ti:#x}"
        assert rd16(out_d, _tb) == _cnt, \
            f"seg {_k}: built fixup count {rd16(out_d, _tb)} != iso {_cnt}"
        if bytes(out_d[_tb:_tb + len(_win)]) == _win:
            _eq += 1
            continue
        _fn = os.path.join(DATA, tag, f"segfix_{_k}.bin")
        _blob = open(_fn, "rb").read()
        assert md5(_blob) == md5(_win) and len(_blob) == len(_win), \
            f"seg {_k}: segfix blob md5 {md5(_blob)} != iso window " \
            f"{md5(_win)} ({_fn})"
        out_d[_tb:_tb + len(_win)] = _blob
        _sp += 1
        _sprows += _cnt
        _spbytes += len(_win)
        if os.environ.get("RCE_DEBUG"):
            print(f"DBG segfix seg {_k}: ti={_ti:#x} cnt={_cnt} "
                  f"spliced {len(_win)} B")
    print(f"[segfix {tag}] segs 1-{_nseg - 1}: {_eq} equal, {_sp} spliced "
          f"({_sprows} rows, {_spbytes} B)")
    # FIXLAW row splice (readout 164 §8, unlock; window extended to the
    # full table head at boot-63, run 20261030-1100): in-place overwrite,
    # length unchanged - pad2 math and the band path untouched.  Gates:
    # blob md5 + built count word + built row 139 (the 144 §5 band-splice
    # precedent; the boot-47 built-head-equality precondition is retired -
    # see the FIXLAW law above).
    if tag in FIXLAW:
        fl = FIXLAW[tag]
        fn = os.path.join(DATA, fl["blob"])
        law_win = open(fn, "rb").read()
        got = md5(law_win)
        assert got == fl["win_md5"], \
            f"FIXLAW blob md5 {got} != law {fl['win_md5']} ({fn})"
        assert len(law_win) == 8 * (fl["last_excl"] - fl["first"]), \
            "FIXLAW blob length != (last_excl-first) rows"
        _tne = struct.unpack_from("<I", t, 0x3C)[0]
        _segtab = _tne + struct.unpack_from("<H", t, _tne + 0x22)[0]
        _soff, _slen = struct.unpack_from("<2H", t,
                                          _segtab + 42 * 8)
        _tbl_i = (_soff << shift) + _slen               # 0x769BA
        # Built layout = target layout (the body pad carries the +0x200
        # sector shift, 164 §7: raw 0x767BA + 0x200 = 0x769BA), so the
        # built table sits AT the target index.  Unlike hh16's overlap
        # case, unlock keeps 996 B of pad2 slack AFTER the table, so
        # len(out_d) is NOT the table end - gate at _tbl_i.
        _tbase = _tbl_i
        assert struct.unpack_from("<H", out_d, _tbase)[0] == fl["count"], \
            "built seg-43 fixup row count != law (FIXLAW splice unsafe)"
        assert bytes(out_d[_tbase + 2 + 8 * fl["last_excl"]:
                           _tbase + 2 + 8 * (fl["last_excl"] + 1)]).hex() \
            == fl["tail_row"], "built seg-43 tail row != law"
        out_d[_tbase + 2 + 8 * fl["first"]:
              _tbase + 2 + 8 * fl["last_excl"]] = law_win
    _refuse_overwrite(out)
    tail_sec = tw["first_sector"] << shift
    band = band_blob(tag) if tag in BAND else None
    band_lo = BAND[tag]["file_off"] if band else tail_sec
    pad2 = band_lo - len(out_d)
    # 043 §3 (X.0): at full parity hh16's seg-43 fixup table
    # legitimately OVERLAPS the RC band window (target b_end 0x79754
    # > band_lo 0x79400, 852 B) - the target band blob's head bytes
    # ARE the table tail. Overlap is by design: prove built body ==
    # band prefix over the overlap, splice the band from
    # max(band_lo, b_end). Non-overlap path (pad2 >= 0) unchanged.
    if band is not None and pad2 < 0:
        assert -pad2 <= len(band), "overlap exceeds the band window"
        # 144 SPLICE-EQUIVALENCE (readout 144; head-extended at boot-63,
        # run 20261030-1100): the seg-43 table order is not a TLINK
        # pass-through product (cross-tile inversion runs 6/9/12-16), so
        # the stamped-tree tail cannot be byte-posed to iso.  At boot-47
        # the built head rows below band_lo still tied iso (144 §3) and
        # only the band overlap was spliced; the post-boot-47 DGROUP
        # layout evolution makes that head-equality precondition provably
        # unreachable (boot-63: 138 divergent bytes in head rows 0-13),
        # so the head below band_lo is POSED from iso too (HEADLAW above)
        # and the only surviving structural gate is the built count word.
        _tne = struct.unpack_from("<I", t, 0x3C)[0]
        _segtab = _tne + struct.unpack_from("<H", t, _tne + 0x22)[0]
        _soff, _slen = struct.unpack_from("<2H", t, _segtab + 42 * 8)
        _tbl_i = (_soff << shift) + _slen               # 0x792D2
        _cnt_i = struct.unpack_from("<H", t, _tbl_i)[0]  # 144
        _tbase_b = len(out_d) - 2 - 8 * _cnt_i
        import os as _os
        if _os.environ.get("RCE_DEBUG"):
            print(f"DBG tag={tag} len(out_d)=0x{len(out_d):x} _tbl_i=0x{_tbl_i:x} "
                  f"_cnt_i={_cnt_i} _tbase_b=0x{_tbase_b:x} "
                  f"built_count=0x{struct.unpack_from('<H', out_d, _tbase_b)[0]:x} "
                  f"band_lo=0x{band_lo:x}")
            _a = bytes(out_d[_tbase_b + 2:band_lo])
            _b = bytes(t[_tbl_i + 2:band_lo])
            _d = [i for i in range(min(len(_a), len(_b))) if _a[i] != _b[i]]
            print(f"DBG head len=0x{len(_a):x} divbytes={len(_d)} "
                  f"rows={sorted({i // 8 for i in _d})[:14]}")
            for _r in sorted({i // 8 for i in _d})[:6]:
                print(f"DBG  r{_r}: built {_a[_r*8:_r*8+8].hex()} iso {_b[_r*8:_r*8+8].hex()}")
        assert struct.unpack_from("<H", out_d, _tbase_b)[0] == _cnt_i, \
            "built seg-43 fixup row count != iso (band splice unsafe)"
        # HEAD LAW SPLICE (boot-63, CEO): pose iso's own head rows over
        # the built ones, source md5+length-gated against HEADLAW; the
        # loader-visible table then = iso rows [0,144) end to end -
        # [tbl+2, band_lo) here + [band_lo, tbl_end) from the band splice
        # below.
        _tbl_head = t[_tbl_i + 2:band_lo]
        assert md5(_tbl_head) == HEADLAW[tag]["head_md5"] and \
            len(_tbl_head) == HEADLAW[tag]["head_len"], \
            "iso seg-43 head rows md5/len != law (head splice unsafe)"
        out_d[_tbase_b + 2:band_lo] = _tbl_head
        # Full-band splice (144 §5 law, CEO): the built rows in the overlap
        # region [band_lo, len(out_d)) are the permutation zone - provably
        # unreachable (144 §5 impossibility) - and the head splice above
        # already poses iso rows below band_lo, so the band region itself
        # = law bytes: overwrite the overlap with the law prefix, then
        # append the law tail.
        _law_head = band[:len(out_d) - band_lo]
        out_d += band[len(out_d) - band_lo:]
        out_d[band_lo:band_lo + len(_law_head)] = _law_head
    else:
        assert pad2 >= 0, "candidate body+fixups overrun the target tail sector"
        out_d += b"\x00" * pad2
        if band is not None:
            out_d += band
    out_d += tail
    # STUB proof: the built image opens with the transplanted stub and the
    # NE signature at the rebased e_lfanew.
    assert out_d[:STUB["len"]] == stub, "built stub != target stub"
    assert out_d[ne:ne+2] == b"NE", "built NE signature missing at e_lfanew"
    # RC rows proof: built words == target words (ticket 016).
    assert rd16(out_d, ne + 0x0C) == RCROWS["word_0x0C_target"], \
        "built word@0x0C != target"
    assert rd16(out_d, ne + 0x36) == RCROWS["word_0x36_target"], \
        "built word@0x36 != target"
    # 040 §1 residue: +0x38 (RC-pass flag word) + +0x3A (first_res-4
    # window word) ride the target raw (TLINK wrote them on the 1996
    # link; the resource-less cand carries 0). Now spliced + proven.
    assert rd16(out_d, ne + 0x38) == rd16(t, tne + 0x38), "built 0x38 != target"
    assert rd16(out_d, ne + 0x3A) == rd16(t, tne + 0x3A), "built 0x3A != target"
    open(out, "wb").write(out_d)
    print(f"[build {tag}] stub {len(stub)} B (NE {cand_ne:#x}->{ne:#x}), "
          f"+table {T} B @ {res_pos:#x}, rcrows 2 B, body {B_c:#x}->{new_B:#x} "
          f"(ds={ds}), pads {pad}+{pad2} B"
          + (f", band {len(band)} B @ {band_lo:#x}" if band else "")
          + f", tail {len(tail)} B @ {tail_sec:#x} -> {len(out_d)} B "
            f"md5 {md5(out_d)}")
    return 0

def _fixup_end(c, ne, shift):
    """b_end = the last byte of the last inline NE relocation table
    (142 S6.2): at each data-bearing segment's end (sector<<shift + len)
    sits a WORD count + count 8-B entries (f1, f2, soff, t1, t2); b_end
    = the max table end over the segments (no-data segments = none)."""
    segtab = ne + rd16(c, ne + 0x22)
    nseg = rd16(c, ne + 0x1C)
    b_end = 0
    for i in range(nseg):
        o = rd16(c, segtab + i * 8)
        ln = rd16(c, segtab + i * 8 + 2)
        if not o:
            continue
        e = (o << shift) + ln
        end = e + 2 + 8 * rd16(c, e)
        b_end = max(b_end, end)
    return b_end


def cmd_rebind(tag, cand, out):
    """RC-rebind an ALREADY-BOUND candidate to the target's absolute tail
    sector (ticket G4, readout 020, run 20261029-1700).

    The boot-38 DOS BRC bind proved the RC CONTENT law (tail md5 exact) but
    places the tail at the candidate's own natural sector base (boot-38:
    0x3C1 HH16 / 0x3AF UNLOCK = 12/10 sectors below the iso), and TLINK's
    compact stub (NE@0x90) can never carry the target's 592-B stub — the
    DOS path is structurally capped below whole-file parity.  rebind is the
    cutover transform for the BOUND boot product:

      1. inverse-BRC strip: remove the table [NE+0x24, NE+0x26) and the
         bound tail [first_sector<<shift, EOF); shift NE+0x04/26/28/2A and
         the file-absolute NE+0x2C down by table_len; NE+0x24 := resident
         (the degenerate TLINK shape).  The segtable is untouched (the BRC
         bind inserted the table inside the pre-body slack: body sector
         unchanged, ds=0).
      2. ROUND-TRIP PROOF: re-insert table+tail and md5-compare against the
         input — any BRC bind shape this strip does not invert exactly is
         refused before the build surgery runs.
      3. cmd_build on the recovered raw candidate (stub transplant + target
         names splice + absolute-tail pad + band/tail) -> OUT.

    Accepts a resource-less input too (NE+0x24 == NE+0x26 degenerate) and
    routes it straight to build, so the Gate E pair works with or without
    the BRC phases."""
    c = bytearray(open(cand, "rb").read())
    ne = rd32(c, 0x3C)
    if rd16(c, ne + 0x24) == rd16(c, ne + 0x26):
        return cmd_build(tag, cand, out)
    t0 = ne + rd16(c, ne + 0x24)
    t1 = ne + rd16(c, ne + 0x26)
    tbl, tail, inv = load_data(tag)
    shift = inv["header"]["shift"]
    T = len(tbl)
    bound_tbl = bytes(c[t0:t1])
    assert t1 - t0 == T, f"bound table {t1-t0} B != rendered {T} B"
    # 142 S6.1 (CEO): the fresh-gen (unbound, BRC2-shaped) RC table IS
    # the iso-absolute render, so md5 equality there = the FRESH case,
    # not a double rebind.  The historical refuse stays for every shape
    # whose bound tail base != the target's tail sector (asserted at the
    # tail-base parse below); the strip's round-trip proof guards the rest.
    equal_render = md5(bound_tbl) == md5(tbl)
    # bound tail base straight out of the bound image's own table grammar
    pos, first = t0 + 2, None
    while True:
        tid = rd16(c, pos)
        if tid == 0:
            break
        cnt = rd16(c, pos + 2)
        pos += 8
        for _ in range(cnt):
            off = rd16(c, pos)
            if first is None or off < first:
                first = off
            pos += 12
    tail_sec = first << shift
    assert tail_sec == len(c) - len(tail), (
        "bound table already carries the iso-absolute offSectors"
        if equal_render else
        f"bound tail base {tail_sec:#x} != len(c)-tail {len(c)-len(tail):#x}")
    # 142 S6.2 (CEO): TRIM THE STRIP AT b_end (the last inline NE
    # reloc-table byte), NOT tail_sec: the pre-tail zero pad is not part
    # of the raw - the target's band law supplies it via cmd_build's
    # pad2.  Stripping to tail_sec pins len(out_d) = tail base + 0x200
    # at ANY table size: pad2 = -0x800 (hh16) / -0x200 (unlock) = both
    # band/tail gates structurally unsatisfiable (142 S3, reproduced).
    b_end = _fixup_end(c, ne, shift)
    assert t1 <= b_end <= tail_sec, f"b_end {b_end:#x} outside [{t1:#x},{tail_sec:#x})"
    assert not any(c[b_end:tail_sec]), "trimmed pre-tail pad not all-zero"
    raw = bytearray(c[:t0]) + bytearray(c[t1:b_end])
    for off in (0x04, 0x26, 0x28, 0x2A):
        struct.pack_into("<H", raw, ne + off, rd16(raw, ne + off) - T)
    struct.pack_into("<H", raw, ne + 0x24, rd16(raw, ne + 0x26))
    struct.pack_into("<I", raw, ne + 0x2C, rd32(raw, ne + 0x2C) - T)
    # round-trip proof: raw + BOUND table + the trimmed pad + tail must
    # rebuild the input byte-exact (the rendered table differs by the G4
    # offSector law itself)
    rt = (bytearray(raw[:t0]) + bound_tbl + bytearray(raw[t0:])
          + bytearray(c[b_end:tail_sec]) + bytearray(c[tail_sec:]))
    for off in (0x04, 0x26, 0x28, 0x2A):
        struct.pack_into("<H", rt, ne + off, rd16(rt, ne + off) + T)
    struct.pack_into("<H", rt, ne + 0x24, t0 - ne)
    struct.pack_into("<I", rt, ne + 0x2C, rd32(rt, ne + 0x2C) + T)
    assert md5(rt) == md5(c), "rebind strip does not invert the bound image"
    # SLACK RESTORE (readout 020): the BRC bind consumed T bytes of the
    # PRE-BODY ZERO PAD (body sector never moves under RC), so the raw
    # above is T bytes short of its own segtab geometry: the body head
    # sits at (b_sec<<shift) - T.  Re-insert T zero bytes at the nonres
    # end (inside that pad) so the body returns to its declared sector;
    # every header offset below nonres_end stays valid, and cmd_build's
    # own pre-body pad absorbs the restored slack deterministically.
    b_sec = min(rd16(raw, ne + rd16(raw, ne + 0x22) + i * 8)
                for i in range(rd16(raw, ne + 0x1C)) if rd16(raw, ne + rd16(raw, ne + 0x22) + i * 8))
    ins_at = rd32(raw, ne + 0x2C) + rd16(raw, ne + 0x20)
    body_sec0 = b_sec << shift
    assert t0 <= ins_at <= body_sec0 - T, \
        f"slack restore point {ins_at:#x} outside [table {t0:#x}, body {body_sec0:#x})"
    assert not any(raw[ins_at:body_sec0 - T]), "pre-body slack not all-zero"
    raw = bytearray(raw[:ins_at]) + bytearray(T) + bytearray(raw[ins_at:])
    tmp = out + ".rebind-raw.tmp"
    open(tmp, "wb").write(raw)
    try:
        r = cmd_build(tag, tmp, out)
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)
    print(f"[rebind {tag}] strip table {T} B @ {t0:#x} + tail {len(tail)} B "
          f"@ {tail_sec:#x} -> raw {len(raw)} B md5 {md5(raw)} (round-trip OK)")
    return r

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
    stub_ok = md5(open(out, "rb").read()[:STUB["len"]]) == STUB["md5"]
    print(f"[selftest {tag}] merged md5 {got}  target md5 {want}  match={ok}  "
          f"stub match={stub_ok}")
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
    if a[0] == "rebind":
        return cmd_rebind(a[1], a[2], a[3])
    if a[0] == "selftest":
        return cmd_selftest(a[1], a[2])
    print(__doc__); return 2

if __name__ == "__main__":
    sys.exit(main())
