#!/usr/bin/env python3
"""dgroup_fixups.py — ord-43 (auto-DGROUP) post-image NE fixup-table verifier.

Encodes the laws measured in decomp/target/dgroup-s1-2026-10-21.md and
dgroup-ticket-2026-10-21.md (v2):

  L1  TLINK emits NO pre-image relocation block for ord 43; the image starts
      at soff<<align (align=9). PAST the image sits a WORD count followed by
      count x 8-byte records — ord 43's own NE fixup table.
  L2  record = (stype, rflags, soff, tseg, toff). stype 3 = 32-BIT POINTER
      class: the loader patches BOTH the offset word at soff and the segment
      word at soff+2 (probe-verified: pFar/gLit render ff ff + 00 00).
  L3  every patched site renders 0xFFFF (offset half) + 0x0000 (segment half)
      in the file image (144/144 and 140/140 on the targets, 59/59 on PC1).
  L4  near-qualified pointer initializers are NOT sites: offset-only FIXUPP
      resolved statically at link (probe words 0xC2/0xC4 = 0x0076/0x008F).
  L5  counts: HH16 144, UNLOCK 140; the delta is block 1's two extra far
      pointers (soffs 0x01C2/0x01C6 and 0x06FA/0x06FE).
  L6  all 140 shared records pair 1:1 across the twins under the
      block-anchored cumulative shift chain (EDGES below); cross-seg targets
      (seg 1/8/E/0x28) keep IDENTICAL toffs; DGROUP-self toffs move by the
      same zone shift. The HH16 residue over the reference = the 4 HH16-only
      Theatrix records — the expected unpaired set.

Usage:
  python3 decomp/tools/dgroup_fixups.py targets --iso iso_extract [--json OUT]
  python3 decomp/tools/dgroup_fixups.py exe PATH [--expect N] [--json OUT]
Exit 0 = all encoded laws hold; nonzero with a reason otherwise.
"""
import argparse
import json
import struct
import sys

EDGES = [  # (H-offset where the shift takes effect, shift): delta-block ends 0..8
    (0x0000, 0x0000),      # identical head
    (0x07CA, 1810),        # block 1 end (Theatrix, 1810 B: [0x00B8,0x07CA))
    (0x11FA, 1804),        # block 2 (16 H B / 22 U B zero array)
    (0x1B9A, 1811),        # block 3 ("Main Activity" / "UnMain")
    (0x1BC8, 1812),        # block 4
    (0x330A, 1816),        # block 5
    (0x34FF, 1823),        # block 6 ("Min Memory" / "%ld")
    (0x368B, 2031),        # block 7 ("Name\0Error\0"+prefs / 2nd "UnMain")
    (0x378E, 2030),        # block 8
]

THEATRIX_H_SOVFS = {0x01C2, 0x01C6, 0x06FA, 0x06FE}


def shift_at(hoff):
    s = 0
    for edge, val in EDGES:
        if hoff >= edge:
            s = val
    return s


def ne_header(data):
    ne = struct.unpack_from("<I", data, 0x3C)[0]
    if data[ne:ne + 2] != b"NE":
        raise SystemExit(f"no NE magic at 0x{ne:x}")
    h = {}
    for name, off in (("enttab", 0x04), ("entlen", 0x06), ("flags", 0x0C),
                      ("autods", 0x0E), ("heap", 0x10), ("stack", 0x12),
                      ("segcnt", 0x1C), ("segoff", 0x22)):
        h[name] = struct.unpack_from("<H", data, ne + off)[0]
    h["ne"] = ne
    return h


def dgroup_table(data):
    """Returns (img, slen, flags, cnt, [(stype, rflags, soff, tseg, toff)])."""
    h = ne_header(data)
    rows = [struct.unpack_from("<HHHH", data, h["ne"] + h["segoff"] + 8 * i)
            for i in range(h["segcnt"])]
    if not (1 <= h["autods"] <= len(rows)):
        raise SystemExit(f"bad autoDS {h['autods']} of {len(rows)} rows")
    soff, slen, flags, _minal = rows[h["autods"] - 1]
    img = soff << 9
    p = img + slen
    cnt = struct.unpack_from("<H", data, p)[0]
    recs = [struct.unpack_from("<BBHHH", data, p + 2 + 8 * i) for i in range(cnt)]
    return img, slen, flags, cnt, recs


def word_at(data, img, soff):
    return struct.unpack_from("<H", data, img + soff)[0]


def verify(data, name, expect_count=None, expect_pair=None, report=None):
    img, slen, flags, cnt, recs = dgroup_table(data)
    print(f"{name}: DGROUP flags {flags:#06x} slen {slen} table count {cnt}")
    bad = []
    stypes = sorted({r[0] for r in recs})
    if stypes != [3]:
        bad.append(f"L2 stypes {stypes} != [3]")
    ff = sum(1 for r in recs if word_at(data, img, r[2]) == 0xFFFF
             and word_at(data, img, r[2] + 2) == 0x0000)
    if ff != cnt:
        bad.append(f"L3 ff ff/00 00 sites {ff} != {cnt}")
    if expect_count is not None and cnt != expect_count:
        bad.append(f"L5 count {cnt} != {expect_count}")
    if report is not None:
        report[name] = {
            "flags": flags, "slen": slen, "count": cnt,
            "records": [{"stype": r[0], "rflags": r[1], "soff": r[2],
                         "tseg": r[3], "toff": r[4],
                         "img_off": word_at(data, img, r[2]),
                         "img_seg": word_at(data, img, r[2] + 2)} for r in recs],
        }
    if expect_pair is not None:
        hmap = {r[2]: r for r in expect_pair}   # reference (UNLOCK) records
        matched = set()
        for r in recs:                          # HH16: H = U + shift_at(H)
            for q, hh in hmap.items():
                if q in matched:
                    continue
                same_class = hh[:2] == r[:2] and hh[3] == r[3]
                if not same_class or r[2] - q != shift_at(r[2]):
                    continue
                if r[3] == 0x2B and r[4] - hh[4] != shift_at(r[2]):
                    continue
                matched.add(q)
                break
        residue = [r[2] for r in recs if not any(
            r[2] - q == shift_at(r[2]) and hmap[q][:2] == r[:2]
            and hmap[q][3] == r[3] for q in hmap)]
        print(f"  pairing vs reference: {len(matched)}/{cnt}"
              f"; HH16-only residue: {[hex(s) for s in sorted(residue)]}")
        if len(matched) != len(hmap):
            bad.append(f"L6 paired {len(matched)} != shared {len(hmap)}")
        if cnt - len(matched) != len(THEATRIX_H_SOVFS) or \
                set(residue) != THEATRIX_H_SOVFS:
            bad.append(f"L5 residue {sorted(hex(s) for s in residue)} "
                       f"!= Theatrix {sorted(hex(s) for s in THEATRIX_H_SOVFS)}")
    for b in bad:
        print(f"  FAIL {name}: {b}")
    if not bad:
        print(f"  OK {name}: laws L1-L4 hold"
              + (" (+L5 count)" if expect_count is not None else "")
              + (" (+L6 pairing)" if expect_pair is not None else ""))
    return not bad


def cmd_targets(args):
    hh = open(f"{args.iso}/HH16.EXE", "rb").read()
    un = open(f"{args.iso}/UNLOCK.EXE", "rb").read()
    report = {}
    _i, _s, _f, _c, recsU = dgroup_table(un)
    ok = verify(un, "UNLOCK", expect_count=140, report=report)
    ok &= verify(hh, "HH16", expect_count=144, expect_pair=recsU, report=report)
    if args.json:
        with open(args.json, "w") as f:
            json.dump(report, f, indent=1)
        print("json ->", args.json)
    return 0 if ok else 1


def cmd_exe(args):
    data = open(args.path, "rb").read()
    report = {}
    ok = verify(data, args.path, expect_count=args.expect, report=report)
    if args.json:
        with open(args.json, "w") as f:
            json.dump(report, f, indent=1)
        print("json ->", args.json)
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    t = sub.add_parser("targets", help="verify the two ISO targets' laws")
    t.add_argument("--iso", default="iso_extract")
    t.add_argument("--json")
    t.set_defaults(fn=cmd_targets)
    e = sub.add_parser("exe", help="verify/dump one built EXE's DGROUP table")
    e.add_argument("path")
    e.add_argument("--expect", type=int, default=None,
                   help="require this record count (144 HH16 / 140 UNLOCK)")
    e.add_argument("--json")
    e.set_defaults(fn=cmd_exe)
    args = ap.parse_args()
    sys.exit(args.fn(args))


if __name__ == "__main__":
    main()
