#!/usr/bin/env python3
"""o53_ladder_gate.py - the ord-53 band-ladder TRANCHE-1 dry gate
(lane BccLadder, ticket 009-m16-ladder, run 20261027-1100).

HOST-SIDE.  Runs against CMPWIN7-produced OBJs BEFORE any CUT link.
Imports the pilot's laws BY VALUE (o53_band_gate census + resync
walk; obj_gate OMF parser; fixdiff NE reader) - o53_band_gate.py is
NEVER edited.

Tranche-1 TUs (the 1732-cell vendor module family, shared Times seat
DGROUP 0x3cfc):

  TU   file          iso window        seg            len   rows
  Z    O53T32Z.C   57:[3cfc,3d04)   _DATA (8 B)      8     0
  A    O53T32A.C   53:[1732,17c8)   SEG53C code    150     st2a0 x2 + st5 x1
  B    O53T32B.C   53:[1804,1887)   SEG53C code    131     st2a0 x2 + st5 x1
  C    O53T32C.C   53:[18c3,19b9)   SEG53C code    246     st2a0 x3 + st5 x1
  D    O53T32D.C   53:[17c8,1804)   SEG53C data     60     st3 x3 + st5 x2
  E    O53T32E.C   53:[1887,18c3)   SEG53C data     60     st3 x3 + st5 x2

Open species rows (boot-1 measures, gate prints, NOT hard-failed):
  - the fd-0x46 pair words (A@0x13/0x16, B@0x13/0x16, C@0x13/0x16):
    authored as inline-asm `dw SYM`; the vendor species = NE OFFSET
    (load-deferred) + NE PTR32 (2-B loc5 site).
  - the data-TU self-seg slots (D@0x32/0x3a, E@0x32/0x3a): authored
    as 4-B far-ptr statics; the vendor = 2-B loc5 sites.  A +2 B
    length drift here is the documented iteration fork.
Hard layers (rc 2): per-TU segdefs/lengths, prologue species-strict
counts (grp-frame / own-_DATA target = the PERROR law), row census
counts, expected-missing Q4/P2 classes absent.

rc: 0 = GREEN (pending the seat tranche); 1 = byte/census diffs
(exact list); 2 = structural.  --pilot re-runs o53_band_gate on the
surviving CMPWIN6 OBJs first (by value, read-only).
"""
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(REPO, "src2", "skel27"))
sys.path.insert(0, os.path.join(REPO, "src2", "tools"))

import obj_gate as og            # boot-validated OMF parser
import fixdiff as fd             # boot-validated NE/reloc reader
import o53_band_gate as bg       # the pilot's census + resync laws (BY VALUE)

W7 = os.path.join(REPO, ".vm", "work", "CMPWIN7", "OBJ")
ISO = os.path.join(REPO, "iso_extract", "MAIN16.DLL")

# stem -> (kind, iso-ord, lo, hi, ledata_len, prologue_offsets,
#          resync_sites(ledata), pair_sites, slot_sites, dd_count)
TUS = {
    "O53T32Z": ("data57", 57, 0x3CFC, 0x3D04, 8, [], [], [], 0),
    "O53T32A": ("code",   53, 0x1732, 0x17C8, 150, [0x01], [], [0x13, 0x16], 0),
    "O53T32B": ("code",   53, 0x1804, 0x1887, 131, [0x01], [0x43], [0x13, 0x16], 0),
    "O53T32C": ("code",   53, 0x18C3, 0x19B9, 246, [0x01, 0x84], [0x43], [0x13, 0x16], 0),
    "O53T32D": ("data",   53, 0x17C8, 0x1804, 60, [], [], [0x32, 0x3A], 3),
    "O53T32E": ("data",   53, 0x1887, 0x18C3, 60, [], [], [0x32, 0x3A], 3),
}


def seg_by_class(m, name, cls):
    """First segdef index whose NAME matches and CLASS matches (the data TUs
    carry a DATA-class SEG53C alongside a 0-size CODE-class one)."""
    for idx, sd in m.segdefs.items():
        if sd["name"] == name and sd["class"] == cls:
            return idx
    return None


# --- --src: HOST-SIDE source-structural checks (boot-2 iteration, 024) ---
# The OBJ-side census below consumes the STAGED boot products; --src checks
# the authored SOURCES against the boot-2 closed laws so the boot request
# carries a measurable pre-boot row.  Existing OBJ-side paths are untouched.
SRC_CHECKS = {
    "O53T32A": [("} O53T_frm;", 1),
                ("WORD pad1[6];", 1),
                ("char pad2[16];", 1),
                ("O53T_frm.flag = 6;", 1),
                ("O53T_frm.flag = 0x0e;", 2),
                ("O53T_frm.flag = 0x16;", 1),
                ("O53T_frm.lvar += 4;", 1),
                ("O1_4106", 0),
                ("volatile char O53T_pad", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("db 083h, 046h, 0eah", 0),
                ("db 0b8h, 02eh, 000h", 0)],
    "O53T32B": [("} O53T_frm;", 1),
                ("WORD pad1[6];", 1),
                ("char pad2[16];", 1),
                ("O53T_frm.flag = 6;", 2),
                ("O53T_frm.flag = 0x0e;", 1),
                ("O53T_frm.lvar += 4;", 1),
                ("O1_4106", 0),
                ("volatile char O53T_pad", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("db 0b8h, 02eh, 000h", 0),
                ("call far ptr Op53Title1", 1)],
    "O53T32C": [("} O53T_frm;", 1),
                ("WORD pad1[6];", 1),
                ("char pad2[16];", 1),
                ("O53T_frm.flag = 6;", 2),
                ("O53T_frm.flag = 0x0e;", 1),
                ("O53T_frm.lvar += 4;", 1),
                ("O1_4106", 0),
                ("volatile char O53T_pad", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("db 033h, 0c0h", 0),
                ("call far ptr O1_402a", 1),
                ("call far ptr O53_1832", 1)],
    "O53T32D": [("WORD O53T_s5a = (unsigned)&O53T_q1;", 1),
                ("WORD O53T_s5b = (unsigned)&O53T_q3;", 1),
                ("void far * far", 0)],
    "O53T32E": [("WORD O53T2_s5a = (unsigned)&O53T2_q1;", 1),
                ("WORD O53T2_s5b = (unsigned)&O53T2_q3;", 1),
                ("void far * far", 0)],
}


def src_check():
    import re
    rc = 0
    srcdir = os.path.dirname(os.path.abspath(__file__))
    for stem, checks in SRC_CHECKS.items():
        path = os.path.join(srcdir, stem + ".C")
        text = open(path).read()
        code = re.sub(r"/\*.*?\*/", "", text, flags=re.S)   # strip comments
        bad = []
        for needle, want in checks:
            got = code.count(needle)
            if got != want:
                bad.append(f"{needle!r} x{got} (want {want})")
        if bad:
            print(f"SRC FAIL {stem}: " + "; ".join(bad))
            rc = 2
        else:
            print(f"SRC OK {stem}")
    print(f"--src rc={rc} " + ("(all authored laws present)" if rc == 0
                              else "(fix the source rows above)"))
    return rc


def gate_one(stem, spec):
    kind, ordn, lo, hi, want_len, pros, resyncs, pairs, dds = spec
    path = os.path.join(W7, stem + ".OBJ")
    print(f"\n===== {stem} ({kind}) iso {ordn}:[{lo:04x},{hi:04x}) want {want_len} B =====")
    if not os.path.exists(path):
        print("STRUCTURAL: no OBJ (boot CMPWIN7 first)")
        return 2
    rc = 0
    m = og.parse_obj(path)
    print("segdefs:", {k: (v["name"], v["class"], v["len"])
                      for k, v in m.segdefs.items()})
    # class-aware SEG53C resolution: the data TUs (D/E) carry their payload
    # in a DATA-class SEG53C segdef; m.seg() returns the first (CODE, 0-size,
    # no LEDATA record) and KeyErrors.
    code = seg_by_class(m, "SEG53C", "CODE" if kind == "code" else "DATA")
    dat = m.seg("_DATA")
    if kind == "data57":
        if dat is None:
            print("STRUCTURAL FAIL: _DATA missing")
            return 2
        img = bytes(m.images[dat])
        # the seat payload via the NE reader (ord 57)
        ne = fd.load_ne(ISO, 57)
        want = ne["seg"][lo:hi]
        if img != want:
            diffs = [(k, img[k], want[k]) for k in range(min(len(img), len(want)))
                     if img[k] != want[k]]
            print(f"BYTE DIFFS: {len(diffs)} {diffs[:8]} (lens {len(img)} vs {len(want)})")
            rc = 1
        else:
            print(f"_DATA: {len(img)} B seat payload byte-exact (Times anchor)")
        pubs = [p[2] for p in m.pubs]
        # BCC underscore law (014 fix-pass 1): the OBJ renders the pubdef as
        # `_sTimes3CFC`; the bare `sTimes3CFC` demanded by the 25 live o54
        # EXTDEFs is the CEO's wall re-bind (mint/alias), byte-invisible here.
        if not any(p.lstrip("_") == "sTimes3CFC" for p in pubs):
            print("CENSUS FAIL: PUBDEF sTimes3CFC missing (the 25 o54 demands)")
            rc = 2
        else:
            print("PUBDEF sTimes3CFC present")
        return rc

    if code is None:
        print("STRUCTURAL FAIL: SEG53C missing")
        return 2
    img = bytes(m.images[code])
    # the OBJ LEDATA carries +1 B per same-seg call site (the pre-TLINK
    # 9a+4B form; the pilot law: 653 = 632 + 20 tbl + 1 unlinked call)
    want_obj = want_len + len(resyncs)
    print(f"SEG53C LEDATA len: {len(img)} (want {want_obj} = {want_len} "
          f"iso + {len(resyncs)} unlinked same-seg calls)")
    if len(img) != want_obj:
        print("CENSUS FAIL: LEDATA length")
        rc = 1
    if kind == "code" and dat is not None \
            and len(bytes(m.images.get(dat, b""))) != 0:
        print("CENSUS FAIL: code TU _DATA must be 0-len (the anchor law)")
        rc = 2

    fx = bg.census(m)
    mine = [f for f in fx if f[0] == code]
    # prologue anchors: loc2-span2 riding a B8 immediate, dynamically,
    # EXCLUDING the authored pair sites (a dw operand after b8 mimics
    # the same shape - the pair species is the open row, not a
    # prologue)
    pro = [f for f in mine if f[1] == 2 and f[3] == 2
           and f[2] >= 1 and img[f[2] - 1] == 0xB8
           and f[2] not in pairs]
    ok_pro = [f for f in pro if f[4] == 0 and f[5] == 1 and f[6] == 1
              and f[7] == 4 and dat is not None and f[8] == dat]
    print(f"fixups total SEG53C: {len(mine)}")
    print(f"  prologue anchors: {len(pro)} @ {[hex(f[2]) for f in pro]}; "
          f"species-strict (grp/_DATA): {len(ok_pro)} (want {len(pros)})")
    if kind == "code" and len(pro) != len(pros):
        print("CENSUS FAIL: prologue count")
        rc = 2
    if kind == "code" and len(ok_pro) != len(pros):
        print("CENSUS FAIL: prologue anchors species-strict "
              "(the PERROR law: F=0 frame=GRDEF fdat=1 targ=SEGDEF "
              "tdat=own _DATA)")
        rc = 2
    for f in pro:
        if f not in ok_pro:
            print(f"    SPECIES NOTE @ {hex(f[2])}: F={f[4]} frame={f[5]} "
                  f"fdat={f[6]} targ={f[7]} tdat={f[8]}")
    ptr = [f for f in mine if f[1] == 3 and f[3] == 4]
    print(f"  far POINTER (st3 class): {len(ptr)} (D/E want {dds})")
    if kind == "data" and len(ptr) != dds:
        print("CENSUS FAIL: run DD count")
        rc = 1
    pairf = [f for f in mine if f[1] in (2, 5)
             and f[2] in pairs]
    print(f"  pair/species rows at the dw sites: {len(pairf)} "
          f"@ {[hex(f[2]) for f in pairf]} (want 2; open species row)")
    if kind == "data":
        # slot mpo shape printed, not hard-failed (the species is the
        # open row); with mpo = operand START the authored slots sit
        # at the table sites
        slots = [f for f in mine if f[2] in pairs]
        print(f"  slot law: {len(slots)} fixups at the slot sites "
              f"{[hex(f[2]) for f in slots]} "
              f"(vendor = 2-B loc5 [mpo,mpo+2); 4-B pair = the A-side)")

    # byte walk, mask-aware
    ne = fd.load_ne(ISO, ordn)
    band = ne["seg"][lo:hi]
    omask = bytearray(max(len(img), 1))
    for f in mine:
        if f[3] is None:
            continue
        # plain span mask (BccPilot boot-13: loc5 mpo = operand START,
        # like every loc - the earlier end-form law was retracted)
        for k in range(f[3]):
            if f[2] + k < len(omask):
                omask[f[2] + k] = 1
    imask = bytearray(len(band))
    for r in ne["recs"]:
        if lo <= r["soff"] < hi:
            for k in range(r["span"]):
                if r["soff"] - lo + k < len(imask):
                    imask[r["soff"] - lo + k] = 1
    # prologue imms: OBJ 00 00 vs iso ff ff -> mask both halves
    for p0 in pros:
        for k in (0, 1):
            omask[p0 + k] = 1
            imask[p0 + k] = 1
    diffs = []
    rs = sorted(resyncs)
    k = 0
    ib = 0
    while k < len(img):
        if rs and k == rs[0]:
            if img[k] == 0x9A:
                # the pre-TLINK far-call form: opcode 9a + 4 masked
                # operand bytes vs the iso's rendered 0e e8 + rel16
                # (4 B) - skip the opcode comparison, resync strides.
                k += 5
                ib += 4
                rs.pop(0)
                continue
            if img[k] == 0x0E:
                k += 4
                ib += 4
                rs.pop(0)
                continue
        if ib >= len(band):
            diffs.append((k, img[k], None))
            k += 1
            continue
        if not omask[k] and not imask[ib] and img[k] != band[ib]:
            diffs.append((k, img[k], band[ib]))
        k += 1
        ib += 1
    shift = sum(1 for s in resyncs if img[s] == 0x9A)
    if shift:
        print(f"same-seg resync sites: {shift} (OBJ 9a+4B vs iso 0e e8+rel16)")
    if len(img) - shift != len(band):
        print(f"LENGTH: LEDATA {len(img)} - {shift} resync vs iso-window "
              f"{len(band)} (delta {len(img) - shift - len(band)})")
    if diffs:
        print(f"BYTE DIFFS: {len(diffs)}")
        for k, a, bb in diffs[:40]:
            print(f"   LEDATA 0x{k:04x} obj={a:02x} "
                  + (f"iso={bb:02x} (iso ~0x{lo + k:04x})" if bb is not None
                     else "iso=<past window>"))
        rc = 1
    else:
        print("residual byte diffs: 0 (mask-aware)")

    print("pubs:", [p[2] for p in m.pubs][:12])
    print("extdefs:", m.extdefs)
    return rc


def main():
    if "--src" in sys.argv:
        return src_check()
    if "--pilot" in sys.argv:
        for nm in ("O53T25A.OBJ", "O53T25C.OBJ", "O53T25CO.OBJ"):
            p = os.path.join(REPO, ".vm", "work", "CMPWIN6", "OBJ", nm)
            if os.path.exists(p):
                print(f"===== pilot OBJ pass-through: {nm} =====")
                bg.OBJ = p
                bg.main()
    rcs = {}
    for stem, spec in TUS.items():
        rcs[stem] = gate_one(stem, spec)
    print("\n===== LADDER TRANCHE-1 VERDICT =====")
    for stem, r in rcs.items():
        print(f"  {stem}: rc={r}")
    worst = max(rcs.values())
    print(f"rc={worst} " + ("(GREEN pending the seat tranche)" if worst == 0
                            else "(DIFFS/STRUCTURAL - see above)"))
    return worst


if __name__ == "__main__":
    sys.exit(main())
