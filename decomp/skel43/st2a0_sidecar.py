#!/usr/bin/env python3
"""st2a0_sidecar.py - the seg-1 class-A P0 re-stamper (ticket 021-ord1-addbit5).

Readout 117's class-A injector law (st2_sidecar: loc2, fd=0x56 EXTDEF+P=1)
renders the NE record as `02 04` - the parked "1-bit P-bit residual".  On the
seg-1 band seats (HH16/UNLOCK ord 1: 4x @Op1_3e36$qnv + @Op1_4daa$qnv) that
residual is a live fixdiff form-mismatch (boot-38: form-mismatch 5 both
binaries), so this pass re-stamps EXACTLY those seats to the probe117-v6
measured law:

    subrecord = [0xC4 | (mpo >> 8), mpo & 0xFF, 0x50, 0x01, dlo, dhi]

loc2 BASE16, fd=0x50 (frame F5 "target's frame", target method T0 SEGDEF,
P=0), segidx 0x01 (the stem's single SEGDEF = the cell's own _TEXT
contribution), disp16 = (tgt - cell_start + 1) & 0xFFFF.

TLINK 7.1.30.1 measured render (rig a5v6/a5x2, both binaries): NE
`02 00 soff 1 <tgt>` - add bit CLEAR, t2 exact - via
`t2 = cell_contribution_base + disp - 1`; the +1 in the disp compensates
(disp wraps mod 64K for backwards targets, measured exact at -0x61).

Walk-law pad (boot-#39 postmortem): obj_gate's FIXUPP walker never
consumes a P=0 displacement - it eats [b0, mpo, fd, target-datum] and
resumes on the disp bytes as next subrecord heads; a disp byte with the
high bit set (HD/UD 0xb0, HE/UE 0x9f) then desyncs the walk ("truncated
FIXUPP subrecord"). Each restamped subrecord therefore carries a 2-B
legal THREAD tail (0x70 0x70, bit6=1 = no datum byte): obj_gate's walk
registers one benign "unspanned loc" note over the 4-B garbage head
(dlo dhi 70 70; LOC_SPAN has no keys 7/12) and resyncs on the next real
head; TLINK consumes the 6-B subrecord + two 1-B thread defs exactly.
The 7-B dup-segidx alternative was rig-falsified BOTH ways (obj_gate
still truncates; TLINK reads disp = LE(01, dlo) and General-errors).

The EXTDEF row-public stays defined-but-unreferenced (TLINK-clean, mint
plane unchanged); LEDATA untouched (the `DB 0ffh,0ffh` image law stands).
Scope guard: ONLY stems whose manifest seg == 1, ONLY cls == "a" seats -
the other band segs' A seats (the 117 informational residual) are NOT this
ticket's plane and stay fd56.

Runs in the RUN43.SH host window AFTER st2_sidecar.py (it consumes the
fd56 subrecords that injector wrote) and BEFORE the re-mint/order_stamp
passes (symbol tables untouched, but keep the window order stable).

Usage:
    python3 decomp/skel43/st2a0_sidecar.py --work $WORK/SKEL43/OBJ
"""
import argparse, json, os, re, struct, sys

REC_FIXUPP = 0x9C
REC_LEDATA = 0xA0


def _rd_idx(c, p):
    """THE 2-BYTE OMF INDEX LAW (fix wave 2.5): a 1-byte index datum is
    the 2-byte [0x80|hi, lo] form iff >= 0x80.  Returns (value, next)."""
    x = c[p]
    if x & 0x80:
        return ((x & 0x7F) << 8) | c[p + 1], p + 2
    return x, p + 1


def parse(data):
    recs, i = [], 0
    while i < len(data):
        t = data[i]
        ln = struct.unpack_from("<H", data, i + 1)[0]
        recs.append([t, data[i + 3:i + 3 + ln - 1]])
        i += 3 + ln
        if t in (0x8A, 0x8B):
            break
    assert i == len(data), "trailing bytes after MODEND"
    return recs


def emit(recs):
    out = bytearray()
    for t, body in recs:
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body
        out += bytes([(-sum(body)) & 0xFF])
    return bytes(out)


def _walk(body):
    """Yield (off, fixup_len) for each FIXUPP subrecord (conservative walk:
    fixups + 1/2-B threads; never raises, callers match exact patterns)."""
    i = 0
    while i < len(body):
        b0 = body[i]
        if not b0 & 0x80:                      # THREAD
            yield i, 1 if b0 & 0x40 else 2
            i += 1 if b0 & 0x40 else 2
            continue
        if i + 3 > len(body):
            return
        fd = body[i + 2]
        fr = (fd >> 4) & 0xF
        T, targ = (fd >> 3) & 1, fd & 7
        j = i + 3
        if fr in (0, 1, 2):
            _d, j = _rd_idx(body, j)
        if T == 0:
            _d, j = _rd_idx(body, j)
        elif (targ & 3) != 3:
            j += 1
        j += 0 if fd & 4 else 2
        yield i, j - i
        i = j


def restamp(path, seats):
    """seats: [(mpo, disp)] cell-relative. Returns (stem, done, skipped)."""
    data = open(path, "rb").read()
    recs = parse(data)
    want = {mpo: disp for mpo, disp in seats}
    done = skipped = 0
    for k, (t, body) in enumerate(recs):
        if t != REC_FIXUPP:
            continue
        b = bytearray(body)
        for off, ln in sorted(_walk(b), reverse=True):
            if off + 4 > len(b):
                continue
            b0 = b[off]
            if not b0 & 0x80 or (b0 >> 2) & 7 != 2:
                continue
            mpo = ((b0 & 3) << 8) | b[off + 1]
            if mpo not in want:
                continue
            if b[off + 2] == 0x50 and b[off + 3] == 0x01:
                d = want.pop(mpo)
                assert b[off + 4] == (d & 0xFF) and b[off + 5] == (d >> 8) & 0xFF, \
                    f"{path}: stale fd50 disp at mpo {mpo:#x}"
                skipped += 1
            elif b[off + 2] == 0x56 and off + 4 <= len(b):
                d = want.pop(mpo)
                b[off:off + 4] = bytes([b0, b[off + 1], 0x50, 0x01,
                                        d & 0xFF, (d >> 8) & 0xFF, 0x70, 0x70])
                done += 1
        recs[k][1] = bytes(b)
    assert not want, f"{os.path.basename(path)}: seats not found: {sorted(want)}"
    out = emit(recs)
    _selfcheck(out, seats)
    open(path, "wb").write(out)
    return done, skipped


def _selfcheck(data, seats):
    recs = parse(data)
    seen = {}
    for t, body in recs:
        if t != REC_FIXUPP:
            continue
        for off, ln in _walk(body):
            if off + 6 > len(body):
                continue
            b0 = body[off]
            if b0 & 0x80 and (b0 >> 2) & 7 == 2 and body[off + 2] == 0x50 \
                    and body[off + 3] == 0x01:
                mpo = ((b0 & 3) << 8) | body[off + 1]
                seen[mpo] = body[off + 4] | (body[off + 5] << 8)
    for mpo, disp in seats:
        assert seen.get(mpo) == (disp & 0xFFFF), \
            f"selfcheck: mpo {mpo:#x} disp {seen.get(mpo)} != {disp:#06x}"


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", required=True)
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "st2_sites.json"))
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    total = skip = 0
    for stem, v in sorted(man.items()):
        if v.get("seg") != 1:
            continue
        seats = [s for s in v.get("sites", []) if s.get("cls") == "a"]
        if not seats:
            continue
        path = os.path.join(a.work, stem[:-4] + ".OBJ")
        if not os.path.exists(path):
            print(f"{stem}: no staged OBJ, skipped")
            continue
        rel = []
        for s in seats:
            mpo = s["off"] - (s["off"] - s["rel"])   # off - cell_start
            cell_start = s["off"] - s["rel"]
            mo = re.match(r"@Op\d+_([0-9a-fA-F]+)\$", s["name"])
            assert mo, f"{stem}: seat name not hex-offset: {s['name']}"
            tgt = int(mo.group(1), 16)
            disp = (tgt - cell_start + 1) & 0xFFFF
            rel.append((mpo, disp))
        done, sk = restamp(path, rel)
        total += done
        skip += sk
        print(f"{stem}: restamped {done} skipped {sk}")
    print(f"st2a0 sidecar total: {total} (already stamped: {skip})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
