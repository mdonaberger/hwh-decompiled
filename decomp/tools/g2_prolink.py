#!/usr/bin/env python3
"""g2_prolink.py - the BandRec43-002 post-link NE patcher (the G2 defeat).

Law (rig 2026-10-29, /tmp/rig-band/verify2): the boot link (MOVEABLE-DEF
TLINK71) folds EVERY same-segment far-call fixup - source rows and
injected fd50/fd56 alike - to `90 0e e8 rel16` + an st=2 OFFSET record.
The iso truth at those seats = image `9a ff ff 00 00` + one st=3 POINTER
alg=0 record (tgt = self seg : target offset).  Both renders are 5 image
bytes + one 8-byte record, so the fold is IN-PLACE reversible after the
link: restore the 5 image bytes, rewrite the record's (f1, f2, t1, t2).

Manifest: decomp/skel43/st3_sites.json  (side, seg, lo,
sites[{off, rel, name, cls}]); seg = the NE ordinal of the cell's
segment in the BOOT binary; rel/lo = the cell-local iso offsets.

Usage: g2_prolink.py --exe /tmp/s43out/HH16.EXE --manifest st3_sites.json
Idempotent: seats already POINTER with the iso image are skipped.
"""
import argparse, json, struct, sys

IMG = b"\x9a\xff\xff\x00\x00"


def patch(data, man):
    segcache = {}

    def load(ordinal):
        if ordinal not in segcache:
            ne = int.from_bytes(data[0x3C:0x40], "little")
            cseg = int.from_bytes(data[ne + 0x1C:ne + 0x1E], "little")
            assert ordinal <= cseg, f"ordinal {ordinal} > cseg {cseg}"
            shift = 1 << (data[ne + 0x32] or 9)
            sfo, slen = struct.unpack_from("<HH", data, ne + 0x22 + (ordinal - 1) * 8)
            soff = sfo * shift
            e = soff + slen
            cnt = int.from_bytes(data[e:e + 2], "little")
            recs = {}
            for j in range(cnt):
                b = data[e + 2 + j * 8: e + 10 + j * 8]
                f1, f2, off, t1, t2 = struct.unpack("<BBHHH", b)
                recs[off] = (e + 2 + j * 8, f1, f2, t1, t2)
            segcache[ordinal] = (soff, slen, e, cnt, recs)
        return segcache[ordinal]

    buf = bytearray(data)
    done = missed = 0
    for stem, v in sorted(man.items()):
        ordinal = v["seg"]
        soff0, slen, tab, cnt, recs = load(ordinal)
        import re as _re
        for s in v["sites"]:
            a = s["off"]  # segment-relative seat (operand) offset (iso-keyed)
            if a < 1 or a + 4 > soff0 + slen:
                missed += 1
                continue
            if bytes(buf[a - 1:a + 4]) == IMG:
                rec = recs.get(a)
                if rec and rec[1] & 7 == 3 and rec[2] == 0:
                    done += 1
                    continue  # already iso-form
            # 1) image restore
            buf[a - 1:a + 4] = IMG
            # 2) record: prefer an existing record at a (the fold's OFFSET
            #    render), else the fold's record at a-1..a+3 shifted -1, else
            #    append.
            rec = None
            for d in (0, -1, 1, -2, 2, -3, 3):
                rec = recs.get(a + d)
                if rec is not None:
                    break
            if rec is not None:
                pos, _, _, _, _ = rec
            else:
                pos = tab + 2 + cnt * 8
                # insert: shift the table tail, rebase nothing (records are
                # fixed 8 B; the table grows by one slot)
                buf[pos:pos] = b"\x00" * 8
                cnt += 1
                struct.pack_into("<H", buf, tab, cnt)
                # the caller's data changed length: abort rebasing here and
                # require the pre-link route for seat sets that need inserts
                raise SystemExit("g2_prolink: table insert needed (no fold "
                                 "record at seat) - use the pre-link sidecar "
                                 "for this seat or re-run on a folded link")
            _mm = _re.match(r"@Op\d+_([0-9a-fA-F]+)\$", s["name"])
            _t2 = int(_mm.group(1), 16) if _mm else s["off"]
            struct.pack_into("<BBBBHH", buf, pos, 3, 0, a & 0xFF,
                             (a >> 8) & 0xFF, ordinal, _t2)
            # keep the walk cache honest for the rest of this segment
            segcache[ordinal] = (soff0, slen, tab, cnt,
                                 {**recs, a: (pos, 3, 0, ordinal, s["off"])})
            done += 1
    return bytes(buf), done, missed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exe", required=True)
    ap.add_argument("--manifest", required=True)
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    data = open(a.exe, "rb").read()
    new, done, missed = patch(data, man)
    if missed:
        print(f"g2_prolink: {missed} seats out of range - ABORT, file unchanged")
        sys.exit(1)
    open(a.exe, "wb").write(new)
    print(f"g2_prolink: {done} seats patched in {a.exe}")


if __name__ == "__main__":
    main()
