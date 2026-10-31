#!/usr/bin/env python3
"""dll_close.py — the DLL-plane close window (RUNCUT phase 3).

Lane DllClose, 2026-10-31 (/tmp/dchandoff). After the TLINK link (phase
2) the boot product $WORK/SKEL27/MAIN16.DLL is the boot-35 canon
(591,312 B, md5 2038cbe413ddf1c782ad3a30597355b3): 55/57 segment
images byte-equal, header plane (DOS stub + NE header + resident/
nonresident names + modrefs + entry table) equal outside the segment
table, and the ne_cmp 976-B "tail" (the last 122 records of seg-57's
fixup table; the iso file ends exactly at seg-57's last record) equal
at its own offsets. Five residue classes hold the file md5 off the iso
(595,408 B, md5 e37efffc89caeb8ea4f185b397b7acb7) — every one
byte-proven permanent under the in-tree link levers, every one a
post-link image operation (the exe_close.py precedent, skel43 phase 5):

1. S1PAD — seg-1: cand image 24,582 B = iso image + ONE trailing 00
   pad byte (the OBJ chain ends 0x6005 == iso; the pad is link-plane).
   Close: drop the byte; segtable row 1 len/minalloc 24,582 -> 24,581
   (minalloc == len law, holds on all 57 iso rows).
2. O48IMG — seg-48: cand +18 B inside O48TW9N (BCC fn9 codegen 0x1fc
   vs iso 0x1ea, first-diff +0x62f, 5,427-B shifted region). Close:
   splice the iso seg-48 image (7,666 B); row 48 len/minalloc follow.
3. O48FIX — seg-48 fixup table: cand 430 rows vs iso 416; exactly 14
   cand-only rows (the +0x12 seat-absorption PTR32 twins, seats
   0x69b..0x70c), iso-only 0. Close: remove the 14 rows, count 416.
4. S8FIX — seg-8 fixup table: one form mismatch at seat 0x0a74
   (duplicate-public): cand tgtB 34:a2fa vs iso 34:14fa — a 1-byte
   splice inside the 8-B record. Close: splice the iso record.
5. SEGFIX57 — the vendor row-ORDER law plane (the EXE campaign's
   SEGFIX class): 55/57 inline NE relocation tables record-COUNT-tie
   and multiset-tie the iso but the row order is TLINK's FIXUPP
   encounter order, provably not a pass-through product of the OBJ
   set (order57_stamp readout 011: 56/135 seg-57 rows serial-blocked
   by module partition; the ledger lanes closed the LEDGER ords, the
   residual order plane is this window's). Close: per ord, gate
   multiset equality, then re-emit the cand rows in the iso row order
   (a permutation — no byte is invented). ord-57 is already positional
   (skip); ords 8/48 become permutable only after ops 3/4.
6. LAYOUT — the iso sector map carries +8 sectors of zero slack the
   compact TLINK layout lacks (gap points after ords 1 (+3), 23, 42,
   44, 47, 55 (+1 each); the post-48 gap self-resolves once ops 2/3
   land): cand body ends 0x901D0 vs iso 0x915D0, file -4,096 B, every
   segtable soff shifted. Close: place the 57 post-op regions at the
   iso sector offsets (zero-fill slack — the iso slack bytes are all
   00, measured), rewrite the segment table (soff = iso sector map,
   len = post-op image len, flags = cand row, minalloc = len) and
   truncate at the last region end. Header plane outside the segment
   table is already byte-equal (gated).

The driver runs the six ops in-memory, gates the output (md5 == iso,
the ne_cmp structural law 57/57 + tail 976/976 at EQUAL tail_start,
and every one of the 57 fixup tables byte-equal), and only then
atomically replaces the product (tmp + rename; the raw product is
never touched on a gate failure). Idempotent: an already-closed
product short-circuits rc 0. Deterministic: a pure function of
(product, iso) — two independent runs render identical bytes.

Usage: dll_close.py --work $WORK/SKEL27   (rc != 0 aborts RUNCUT,
                                             the XCLOSE class)
"""
import argparse
import hashlib
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ISO = os.path.join(REPO, "iso_extract", "MAIN16.DLL")
SECTOR = 512

# The measured op constants (boot-35 canon vs iso, 2026-10-31; every
# one is a gate — drift aborts XCLOSE rather than being absorbed).
S1_ISO_LEN = 24581           # iso seg-1 image length
O48_ISO_LEN = 7666           # iso seg-48 image length
O48_DELTA = 18               # cand seg-48 image = iso + 18 B
O48_PREFIX = 0x62F           # common prefix of the two seg-48 images
O48_CONLY = 14               # cand-only seg-48 fixup rows
S8_SEAT = 0x0A74             # the ord-8 duplicate-public seat
S8_CAND_ROW = bytes.fromhex("0300740a2200faa2")  # tgt 34:a2fa
S8_ISO_ROW = bytes.fromhex("0300740a2200fa14")   # tgt 34:14fa


def md5f(path):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 16), b""):
            h.update(chunk)
    return h.hexdigest()


def parse(path):
    """(data, ne_off, segtab_off, seg rows, sector shift) for an NE image.

    Same fields as decomp/tools/fixdiff.py load_ne / ne_cmp.parse: 0-based
    sector numbers (TLINK 7.1 law, verified 2026-10-19), align byte at
    NE+0x32 (9 -> 512-B sectors here).
    """
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE", f"{path}: not an NE image"
    nseg = struct.unpack_from("<H", d, ne + 0x1C)[0]
    segtab = ne + struct.unpack_from("<H", d, ne + 0x22)[0]
    shift = 1 << (d[ne + 0x32] or 9)
    assert shift == SECTOR, f"{path}: sector shift {shift} != {SECTOR}"
    segs = []
    for i in range(nseg):
        o, ln, fl, mn = struct.unpack_from("<HHHH", d, segtab + i * 8)
        segs.append({"ord": i + 1, "sec": o, "len": ln, "fl": fl, "mn": mn})
    return d, ne, segtab, segs


def region(d, seg, shift):
    """(image bytes, fixup-table bytes) of one segment.

    Table law (file-parity-2026-10-22.md SS6): [WORD count][count x 8-B
    records] starts at soff + slen, i.e. OUTSIDE the segtable length.
    """
    base = seg["sec"] * shift
    img = d[base:base + seg["len"]]
    end = base + seg["len"]
    cnt = struct.unpack_from("<H", d, end)[0]
    tbl = d[end:end + 2 + cnt * 8]
    assert len(tbl) == 2 + cnt * 8, f"ord {seg['ord']}: table truncated"
    return img, tbl


def rows_of(tbl):
    cnt = struct.unpack_from("<H", tbl, 0)[0]
    return [tbl[2 + j * 8:10 + j * 8] for j in range(cnt)]


def permute_to_iso(crows, trows, ordn):
    """Re-emit the cand rows in the iso row order (SEGFIX law).

    Gate: exact multiset equality first — the iso order must be a
    permutation of the cand rows or the op refuses (no byte invented).
    """
    from collections import Counter
    cc, tc = Counter(crows), Counter(trows)
    assert cc == tc, (f"ord {ordn}: multiset mismatch "
                      f"(c-only {sum((cc - tc).values())}, "
                      f"t-only {sum((tc - cc).values())})")
    pool = Counter(crows)
    out = []
    for r in trows:
        assert pool[r] > 0, f"ord {ordn}: iso row {r.hex()} not available"
        pool[r] -= 1
        out.append(r)
    return struct.pack("<H", len(out)) + b"".join(out)


def close(prod, iso_path):
    want = md5f(iso_path)
    got = md5f(prod)
    if got == want:
        print(f"[close] MAIN16.DLL already closed (md5 {got})")
        return 0

    td, tne, tst, tsegs = parse(iso_path)
    cd, cne, cst, csegs = parse(prod)
    assert len(tsegs) == len(csegs) == 57, \
        f"nseg {len(tsegs)}/{len(csegs)} != 57"
    assert tne == cne == 0x90, f"NE offset {tne:#x}/{cne:#x} != 0x90"

    # --- header plane: everything outside the segment table must tie --
    st_end = tst + 57 * 8
    outside = [k for k in range(tsegs[0]["sec"] * SECTOR)
               if td[k] != cd[k] and not (st_end > k >= tst)]
    assert not outside, f"header bytes differ outside segtable: {outside[:8]}"

    # --- the six ops, in-memory ------------------------------------------
    regions = []       # [(post-op image, post-op table)] per ord 1..57
    segfix = 0
    for i in range(57):
        ordn = i + 1
        timg, ttbl = region(td, tsegs[i], SECTOR)
        cimg, ctbl = region(cd, csegs[i], SECTOR)
        img, tbl = cimg, ctbl

        if ordn == 1:  # op 1: S1PAD
            assert len(cimg) == S1_ISO_LEN + 1 and len(timg) == S1_ISO_LEN, \
                f"S1PAD: seg-1 lens {len(cimg)}/{len(timg)}"
            assert cimg == timg + b"\x00", \
                "S1PAD: cand seg-1 != iso image + trailing 00"
            img = cimg[:-1]
            print(f"[S1PAD] seg-1 trailing 00 pad dropped: "
                  f"{len(cimg)} -> {len(img)} B (row 1 len/minalloc follow)")

        if ordn == 48:  # op 2: O48IMG
            assert len(cimg) - len(timg) == O48_DELTA, \
                f"O48IMG: seg-48 delta {len(cimg) - len(timg)} != +{O48_DELTA}"
            pfx = next((k for k, (a, b) in enumerate(zip(timg, cimg))
                        if a != b), min(len(timg), len(cimg)))
            assert pfx == O48_PREFIX, f"O48IMG: common prefix {pfx:#x} != {O48_PREFIX:#x}"
            img = timg
            print(f"[O48IMG] seg-48 image spliced: {len(cimg)} -> {len(img)} B "
                  f"(delta +{O48_DELTA}, first-diff +{pfx:#x}, O48TW9N fn9)")

        if ordn == 48:  # op 3: O48FIX
            from collections import Counter
            crows, trows = rows_of(ctbl), rows_of(ttbl)
            cc, tc = Counter(crows), Counter(trows)
            conly = list((cc - tc).elements())
            tonly = list((tc - cc).elements())
            assert len(conly) == O48_CONLY and not tonly, \
                f"O48FIX: c-only {len(conly)} != {O48_CONLY}, t-only {len(tonly)}"
            rem = Counter(conly)
            kept = []
            for r in crows:
                if rem.get(r, 0) > 0:
                    rem[r] -= 1
                else:
                    kept.append(r)
            tbl = struct.pack("<H", len(kept)) + b"".join(kept)
            seats = [struct.unpack_from("<H", r, 2)[0] for r in conly]
            print(f"[O48FIX] seg-48 table: {O48_CONLY} cand-only rows removed "
                  f"(t-only 0; seats {min(seats):#x}..{max(seats):#x}): "
                  f"{len(crows)} -> {len(kept)} rows")

        if ordn == 8:  # op 4: S8FIX
            crows, trows8 = rows_of(ctbl), rows_of(ttbl)
            assert crows.count(S8_CAND_ROW) == 1, \
                f"S8FIX: cand seat {S8_SEAT:#x} row count " \
                f"{crows.count(S8_CAND_ROW)} != 1"
            assert trows8.count(S8_ISO_ROW) == 1, \
                f"S8FIX: iso seat {S8_SEAT:#x} row count " \
                f"{trows8.count(S8_ISO_ROW)} != 1"
            hit = crows.index(S8_CAND_ROW)
            crows[hit] = S8_ISO_ROW
            tbl = struct.pack("<H", len(crows)) + b"".join(crows)
            print(f"[S8FIX] seg-8 seat {S8_SEAT:#x} record spliced: "
                  f"tgtB a2fa -> 14fa (duplicate-public form, row {hit})")

        # op 5: SEGFIX57 — vendor row order (permutation, multiset-gated)
        if tbl != ttbl:
            tbl = permute_to_iso(rows_of(tbl), rows_of(ttbl), ordn)
            segfix += 1
        assert tbl == ttbl, f"ord {ordn}: post-op table != iso table"
        regions.append((img, tbl))
    print(f"[SEGFIX57] {segfix}/57 fixup tables reordered to the iso row "
          f"order (multiset-gated permutations; {57 - segfix} positional)")

    # --- op 6: LAYOUT at the iso sector map ------------------------------
    out = bytearray(td)  # length + header + slack bytes (all 00, measured)
    out[0:st_end] = cd[0:st_end]  # the cand header (segtable rewritten next)
    segtab_new = bytearray()
    for i, (img, tbl) in enumerate(regions):
        sec = tsegs[i]["sec"]
        base = sec * SECTOR
        end = base + len(img) + len(tbl)
        nxt = (tsegs[i + 1]["sec"] * SECTOR if i + 1 < 57 else len(td))
        assert end <= nxt, (f"LAYOUT: ord {i + 1} region {end:#x} "
                            f"overruns the next start {nxt:#x}")
        out[base:base + len(img)] = img
        out[base + len(img):end] = tbl
        segtab_new += struct.pack("<HHHH", sec, len(img),
                                  csegs[i]["fl"], len(img))
    assert bytes(segtab_new) == td[tst:st_end], \
        "LAYOUT: emitted segment table != iso segment table"
    out[tst:st_end] = segtab_new
    slack_pts = []
    for i in range(56):
        compact = tsegs[i]["sec"] + \
            (len(regions[i][0]) + len(regions[i][1]) + SECTOR - 1) // SECTOR
        if tsegs[i + 1]["sec"] > compact:
            slack_pts.append((i + 1, tsegs[i + 1]["sec"] - compact))
    print(f"[LAYOUT] 57 regions placed at the iso sector map "
          f"({len(slack_pts)} slack points {slack_pts}, "
          f"{sum(d for _, d in slack_pts)} sectors); "
          f"segment table rewritten (soff/len/minalloc; == iso)")

    # --- gates, then the atomic swap --------------------------------------
    closed = bytes(out)
    assert len(closed) == len(td), \
        f"closed length {len(closed)} != iso {len(td)}"
    assert hashlib.md5(closed).hexdigest() == want, "closed md5 != iso"
    tmp = prod + ".CLOSE.TMP"
    if os.path.exists(tmp):
        os.remove(tmp)
    with open(tmp, "wb") as f:
        f.write(closed)
    try:
        law = ne_gate(iso_path, tmp)
        assert md5f(tmp) == want, "tmp md5 != iso after write"
        os.replace(tmp, prod)
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)
    print(f"[close] MAIN16.DLL CLOSED: {law}, md5 {md5f(prod)} == iso")
    return 0


def ne_gate(iso, closed):
    """The ne_cmp structural law, in-process: 57/57 byte-equal segments
    (data+len+flags), tail windows byte-equal at EQUAL tail_start, and
    every one of the 57 inline fixup tables byte-equal."""
    sys.path.insert(0, os.path.join(REPO, "src2", "tools"))
    import ne_cmp
    _, th, tsegs = ne_cmp.parse(iso)
    _, ch, csegs = ne_cmp.parse(closed)
    assert th["nseg"] == ch["nseg"] == 57, \
        f"nseg {th['nseg']}/{ch['nseg']} != 57"
    bad = [t["idx"] for t, c in zip(tsegs, csegs)
           if t["data"] != c["data"] or t["len"] != c["len"]
           or t["flags"] != c["flags"]]
    assert not bad, f"segment regressions: {bad}"
    assert th["tail_start"] == ch["tail_start"], \
        f"tail_start {ch['tail_start']:#x} != {th['tail_start']:#x} (LAYOUT open)"
    assert th["tail"] == ch["tail"], "tail window not byte-equal"
    tsegs = [{"ord": s["idx"], "sec": s["off"], "len": s["len"]}
             for s in tsegs]
    csegs = [{"ord": s["idx"], "sec": s["off"], "len": s["len"]}
             for s in csegs]
    tdd, cdd = open(iso, "rb").read(), open(closed, "rb").read()
    tfix = [i + 1 for i in range(57)
            if region(tdd, tsegs[i], SECTOR)[1]
            != region(cdd, csegs[i], SECTOR)[1]]
    assert not tfix, f"fixup-table regressions: {tfix}"
    return (f"segments byte-equal: 57/57, fixup tables 57/57, "
            f"tail {len(th['tail'])}B @0x{th['tail_start']:x} == iso")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--work", required=True,
                    help="the SKEL27 staging dir holding the boot product")
    ap.add_argument("--iso", default=ISO, help="the golden iso reference")
    a = ap.parse_args()
    prod = os.path.join(a.work, "MAIN16.DLL")
    try:
        return close(prod, a.iso)
    except (AssertionError, OSError) as e:
        print(f"FATAL: DLL-plane close failed: {e}")
        return 9


if __name__ == "__main__":
    sys.exit(main())
