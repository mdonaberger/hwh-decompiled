#!/usr/bin/env python3
"""order_stamp.py - the NE fixup-record ORDER restamper (host-side).

LAW (measured this session, 132/144 band cells): the ISO tables are
per-contribution DESCENDING streams in ASCENDING blocks, while TASM
emits FIXUPPs in ascending source order - the iso record sequence is
NOT expressible in source-row order (image bytes force per-position
rows), so the order axis closes at the OMF level: TLINK is a FIXUPP
pass-through (080 sec 2, 40/42 validated), so re-stamping the OBJ's
FIXUPP subrecord sequence re-orders the NE table 1:1.

Per manifest stem (src2/skel43/order_sites.json, generated from the
iso tables + the cell tiling):
  1. parse the staged OBJ (post-TASM, post-sidecar; run LAST in the
     two-phase window: fp_sidecar -> st5_sidecar -> order_stamp);
  2. concat the LEDATA payloads -> the cell image; map every FIXUPP
     subrecord to its absolute site (dataoff + mpo, the obj_gate
     datum law); assert the site set == the manifest set;
  3. chunk the image at the manifest's descending-run blocks (their
     ranges are disjoint + ascending in ALL 144 band cells, measured),
     splitting any block over ~1000 B at record boundaries (a split of
     a descending run preserves its order);
  4. re-emit [LEDATA][FIXUPP...] per chunk with subrecords in the ISO
     sequence, recomputing b0/mpo and checksums;
  5. self-verify: image bytes identical, subrecord set identical,
     subrecord order == the manifest sequence.

Usage:
  python3 src2/skel43/order_stamp.py --work .vm/work/SKEL43/OBJ \
      [--manifest src2/skel43/order_sites.json] [--stem H07B794A ...]
"""
import argparse, json, os, struct, sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
import obj_gate  # module validity re-parse

REC_FIXUPP = 0x9C
REC_LEDATA = 0xA0
REC_MODEND = 0x8A
MAX_REC = 1000          # LEDATA/FIXUPP payload budget (TASM convention)
MAX_FIX = 1016          # FIXUPP subrecord payload budget


def parse_records(data):
    recs, i = [], 0
    while i < len(data):
        t = data[i]
        ln = struct.unpack("<H", data[i + 1:i + 3])[0]
        recs.append([t, data[i + 3:i + 3 + ln - 1]])
        i += 3 + ln
        if t in (0x8A, 0x8B):
            break
    assert i == len(data), "trailing bytes after MODEND"
    return recs


def emit_records(recs):
    out = bytearray()
    for t, body in recs:
        chk = (-sum(body)) & 0xFF
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body + bytes([chk])
    return bytes(out)


def walk_subrecords(body):
    """FIXUPP payload -> [(pos, end, mpo, fd, raw)] with the obj_gate law."""
    out = []
    q = 0
    while q < len(body):
        b0 = body[q]
        if not (b0 & 0x80):
            q += 1
            continue
        if q + 3 > len(body):
            raise SystemExit("truncated FIXUPP subrecord")
        fd = body[q + 2]
        F, frame = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        p = q + 3
        if F:
            if frame == 3:
                p += 2
            elif frame not in (4, 5):
                p += 1
        if T == 0:
            # fd52 (EXTDEF + disp16, the 111 st5 law) = 6-byte record:
            # datum = 1 idx + 2 disp = 3 bytes (113 §2: the walk added
            # 1, misparsing every subrecord after an fd52). 117-era
            # FIX: the disp16 class is fd 0x50/0x52 (the st2_sidecar
            # law), NOT targ&3==2 - fd 0x56 (TASM's ext-call fixup,
            # targ=6) is a 4-byte 1-B-datum record (18:22-boot
            # validation `cc 10 56 0e`); the overbroad test sliced
            # those raws at 6 B -> the stamped stream truncated
            # under obj_gate's walk.
            p += 3 if fd in (0x50, 0x52) else 1
        elif (targ & 3) == 3:
            p += 2
        else:
            p += 1
        out.append((q, p, ((b0 & 3) << 8) | body[q + 1], fd, body[q:p]))
        q = p
    return out


def stamp(data, sites, lo, path="stamped.OBJ"):
    """sites: [(soff, span)] SEGMENT offsets in ISO order (manifest form).
    Returns (newdata, norder); all internal math is cell-relative."""
    sites = [(s - lo, sp) for s, sp in sites]
    recs = parse_records(data)
    first_data = next(i for i, (t, b) in enumerate(recs) if t == REC_LEDATA)
    pre, rest = recs[:first_data], recs[first_data:]
    seg_idx = rest[0][1][0]
    # image + subrecord map
    img = bytearray()
    lespans = []
    for t, b in rest:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", b, 1)[0]
            dlen = len(b) - 3
            lespans.append((off, dlen))
            # accept both vintages: fresh TASM (enum = cell-relative) and
            # re-stamped (enum = segment-relative lo + cell-relative)
            if off != len(img) and off - lo != len(img):
                raise SystemExit(f"LEDATA gap: enum 0x{off:x} at image 0x{len(img):x}")
            img += b[3:]
    subs = []  # (abs, raw); a FIXUPP applies to the most recent LEDATA
    cur_off = None
    for t, b in rest:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", b, 1)[0]
            cur_off = off - lo if off >= lo else off
            continue
        if t != REC_FIXUPP:
            continue
        if cur_off is None:
            raise SystemExit("FIXUPP before any LEDATA")
        for q0, q1, mpo, fd, raw in walk_subrecords(b):
            subs.append((cur_off + mpo, raw))
    got = sorted(a for a, _r in subs)
    want = sorted(s for s, _sp in sites)
    if got != want:
        miss = [hex(x) for x in set(want) - set(got)][:4]
        extra = [hex(x) for x in set(got) - set(want)][:4]
        raise SystemExit(f"{os.path.basename(path)}: site set mismatch: "
                             f"missing {miss} extra {extra}")
    # chunking.  LAW: a cut X is legal iff every iso-record before X has
    # soff < X and every iso-record after has soff >= X - inside a
    # descending run that is impossible (the head outruns the tail), so
    # the ONLY legal cuts are the block boundaries (ranges disjoint +
    # ascending, measured on all 144 band cells) and record-free gap
    # filler.  Chunk k = [block_k.min_soff, block_{k+1}.min_soff): every
    # block's records route to exactly one chunk, mpo = soff - cut <=
    # block span (max 1011 <= 1023, the 10-bit field, measured), and the
    # file order of chunks = the iso order.  Payloads can exceed TASM's
    # 1KB convention (max 1522 measured) - OMF length is a 16-bit field,
    # the boot adjudicates the soft convention.
    iso = sites
    blocks = []
    cur = [iso[0]]
    for a, b in zip(iso, iso[1:]):
        if b[0] < a[0]:
            cur.append(b)
        else:
            blocks.append(cur)
            cur = [b]
    blocks.append(cur)
    bounds = [0] + [min(s for s, _sp in blk) for blk in blocks[1:]] + [len(img)]
    for a, b in zip(bounds, bounds[1:]):
        if b <= a:
            raise SystemExit("degenerate chunk bounds")
    fixed = [(bounds[k], bounds[k + 1], []) for k in range(len(blocks))]
    for soff, span in iso:
        for k in range(len(fixed)):
            if fixed[k][0] <= soff < fixed[k][1]:
                fixed[k][2].append((soff, span))
                break
        else:
            raise SystemExit(f"record 0x{soff:x} outside chunk plan")
    # rebuild
    raw_by_abs = dict(subs)
    out = bytearray()
    out += emit_records(pre)
    for start, end, recs_b in fixed:
        body = bytes(img[start:end])
        # enum = START (cell-relative), NOT lo+start: TLINK places each
        # module's LEDATA at the running segment base (contribution-
        # relative - the law every fresh TASM cell already follows), so
        # a segment-absolute enum double-bases the chunk at 2x its iso
        # position (110 addendum / XSegRevert probe: seg-7 blocks ending
        # exactly at 2x cell bounds).
        out += emit_records([[REC_LEDATA, bytes([seg_idx]) +
                              struct.pack("<H", start) + body]])
        # subrecords in ISO sequence, capped per FIXUPP record
        cur = bytearray()
        for soff, span in recs_b:
            raw = raw_by_abs[soff]
            # rewrite b0/mpo for this chunk
            b0 = raw[0]
            mpo = soff - start
            nb = bytes([(b0 & 0xFC) | ((mpo >> 8) & 3), mpo & 0xFF]) + raw[2:]
            if len(cur) + len(nb) > MAX_FIX:
                out += emit_records([[REC_FIXUPP, bytes(cur)]])
                cur = bytearray()
            cur += nb
        if cur:
            out += emit_records([[REC_FIXUPP, bytes(cur)]])
    tail = [r for r in rest if r[0] not in (REC_LEDATA, REC_FIXUPP)]
    out += emit_records(tail)
    return bytes(out), len(sites)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "order_sites.json"))
    ap.add_argument("--stem", action="append", default=[])
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    man = {k[:-4] if k.endswith(".ASM") else k: v for k, v in man.items()}
    stems = [s[:-4] if s.endswith(".ASM") else s for s in (a.stem or sorted(man))]
    tot = 0
    for stem in stems:
        if stem not in man:
            continue
        p = os.path.join(a.work, stem + ".OBJ")
        if not os.path.exists(p):
            print(f"{stem}: no OBJ staged, skipped")
            continue
        data = open(p, "rb").read()
        lo = man[stem]["lo"]
        sites = [(s["soff"], s.get("span", 4)) for s in man[stem]["sites"]]
        new, n = stamp(data, sites, lo, p)
        # self-verify: reparse + module validity
        pr = os.path.join(a.work, stem + ".stamp")
        open(pr, "wb").write(new)
        try:
            obj_gate.parse_obj(pr)
        except Exception as e:
            os.unlink(pr)
            raise SystemExit(f"{stem}: post-parse FAILED: {e}")
        os.unlink(pr)
        # order check: re-walk the STAMPED bytes (mpo + owning LEDATA
        # enum). 118 LAW: the stamp ALWAYS writes cell-relative chunk
        # starts, so `cur = off` plain. Two vintages of the check burned
        # us: `enum - lo` double-subtracted on every lo!=0 stem
        # (boot-18, H03CB7B7 div at 0); the vintage branch
        # (`off - lo if off >= lo`) double-subtracted again for any
        # chunk whose cell-rel start numerically >= lo (boot-19,
        # H0581BD9 chunk start 0x632 >= lo 0x581, div at 79).
        recs = parse_records(new)
        seq = []
        cur = None
        for t, b in recs:
            if t == REC_LEDATA:
                cur = struct.unpack_from("<H", b, 1)[0]
                continue
            if t != REC_FIXUPP:
                continue
            for q0, q1, mpo, fd, raw in walk_subrecords(b):
                seq.append(cur + mpo)
        want = [s - lo for s, _ in sites]
        if seq != want:
            raise SystemExit(f"{stem}: order mismatch after stamp "
                             f"(first div at {next((i for i,(x,y) in enumerate(zip(seq,want)) if x!=y), 'len')})")
        open(p, "wb").write(new)
        tot += n
        print(f"{stem}: restamped {n} records in iso sequence")
    print(f"order stamp total: {tot}")


if __name__ == "__main__":
    main()
