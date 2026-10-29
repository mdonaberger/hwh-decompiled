#!/usr/bin/env python3
"""o53_band_gate.py - the ord-53 band-ladder PILOT dry gate (lane
BccPilot, ticket 002-m16-tu step 3).  Runs HOST-SIDE against a
CMPWIN6-produced OBJ, BEFORE any CUT-link boot.  v3 (post boot-4):
loc5 mask fixed to the law (mpo = operand START, masking mpo..mpo+1 -
byte-verified on the vt-store imm of `26 c7 07`, boot-4), the same-seg
call window re-measured at 5 B <-> 5 B (TLINK renders the rewrite
IN PLACE: `9a off16 seg16` -> `90 0e e8 rel16`; iso 0x2c6
`90 0e e8 b2 01`, rel16 target 0x47d = fn4 - the old 4 B/+1-shift
model was stale), and the byte walk re-anchored PER FUNCTION (obj
spans from the PUBDEFs, iso spans fixed) so residual families localize
instead of smearing.  Adds a difflib FAMILY CENSUS (mask-aware,
unmasked streams) that buckets the residual into named blocks.

Verdict layers:
  1. STRUCTURE  - SEG53C (CODE) present; _DATA (DATA) = 1025 zero
     bytes (the DGROUP anchor payload).
  2. CENSUS     - 4x prologue anchors species-strict; vt-store form
     printed; far-POINTER census; same-seg call site located.
  3. LENGTHS    - per-fn obj span vs iso span (the family deltas).
  4. BYTES      - per-fn mask-aware pair walk (resynced at each fn
     anchor; the 5 B self-call window is form-checked, not counted).
  5. FAMILIES   - difflib non-equal blocks per fn (the classification
     input for the readout).
  6. ROW PREDICT-NOTE (unchanged).

rc: 0 = pilot gates GREEN; 1 = length/byte diffs (classified above);
2 = structural (missing OBJ/segments/species violation).
"""
import struct
import sys
import os
import difflib

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(REPO, "src2", "skel27"))
sys.path.insert(0, os.path.join(REPO, "src2", "tools"))
import obj_gate as og            # boot-validated OMF parser
import fixdiff as fd             # boot-validated NE/reloc reader

OBJ = os.path.join(REPO, ".vm", "work", "CMPWIN6", "OBJ", "O53T25C.OBJ")
if len(sys.argv) > 1:
    OBJ = sys.argv[1] if os.path.isabs(sys.argv[1]) else \
        os.path.join(REPO, ".vm", "work", "CMPWIN6", "OBJ", sys.argv[1])
ISO = os.path.join(REPO, "iso_extract", "MAIN16.DLL")

BAND_LO, BAND_HI = 0x25C, 0x4D4          # the O53_025C cell span
TBL_HI = 0x4E8                           # fn4's cs jump table end
LOC_SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 1, 5: 2}   # 6/7 unobserved
# iso band spans: fn1 Op53New, fn2 Op53Free, fn3 Op53Switch,
# fn3's cs table, fn4 Op53Mode, fn4's cs table
ISO_FN = [(0x000, 0x094, "fn1 Op53New"), (0x094, 0x0ed, "fn2 Op53Free"),
          (0x0ed, 0x20d, "fn3 Op53Switch"), (0x20d, 0x221, "fn3tbl"),
          (0x221, 0x278, "fn4 Op53Mode"), (0x278, 0x28c, "fn4tbl")]
PUB_ORDER = ["@Op53New$qlususllus", "@Op53Free$qnvus",
             "@Op53Switch$qnv", "@Op53Mode$qus"]


def census(m):
    """exact-law FIXUPP walk (checksum stripped: bodies are c[:-1]):
    (segidx, loc, mpo, span, F, frame, fdat, targ, tdat).  Borland law:
    no displacement bytes on TARGT 4-6; frame datum 1 B except method 3
    (2 B); methods 4/5 datum-less; threads skipped."""
    b = open(m.path, "rb").read()
    out = []
    last = None
    i = 0
    while i < len(b):
        t = b[i]
        ln = struct.unpack_from("<H", b, i + 1)[0]
        c = b[i + 3:i + 3 + ln - 1]          # checksum inside len
        if t in (0xA0, 0xA2):
            last = (c[0], struct.unpack_from("<H", c, 1)[0], len(c) - 3)
        elif t == 0x9C:
            p = 0
            while p < len(c):
                if p + 3 > len(c):
                    raise SystemExit(f"{m.path}: FIXUPP truncated header "
                                     f"at {p} of {len(c)} - extend the law")
                b0 = c[p]
                if not (b0 & 0x80):
                    p += 1
                    continue
                loc = (b0 >> 2) & 0xF
                mpo = ((b0 & 3) << 8) | c[p + 1]
                fdb = c[p + 2]
                F, frame = (fdb >> 7) & 1, (fdb >> 4) & 7
                T, targ = (fdb >> 3) & 1, fdb & 7
                p += 3
                fdat = None
                if F == 0:
                    if frame == 3:
                        if p + 2 > len(c):
                            raise SystemExit(f"{m.path}: FIXUPP truncated "
                                             f"frame3 at {p}")
                        fdat = struct.unpack_from("<H", c, p)[0]; p += 2
                    elif frame not in (4, 5):
                        if p + 1 > len(c):
                            raise SystemExit(f"{m.path}: FIXUPP truncated "
                                             f"frame at {p}")
                        fdat = c[p]; p += 1
                tdat = None
                if T == 0:
                    if targ == 3:
                        if p + 2 > len(c):
                            raise SystemExit(f"{m.path}: FIXUPP truncated "
                                             f"abs at {p}")
                        tdat = struct.unpack_from("<H", c, p)[0]; p += 2
                    else:
                        if p + 1 > len(c):
                            raise SystemExit(f"{m.path}: FIXUPP truncated "
                                             f"target at {p}")
                        tdat = c[p]; p += 1
                else:
                    raise SystemExit("THREAD subrecord: extend the law")
                out.append((last[0] if last else -1, loc, mpo,
                            LOC_SPAN.get(loc), F, frame, fdat, targ, tdat))
        i = i + 3 + ln
    return out


def pair_walk(img, omask, lo, hi, ilo, ihi, imask, band, selfcall):
    """per-fn mask-aware pair walk.  The 5 B self-call window (obj
    `9a`+4 masked vs iso `90 0e e8`+rel16 linked-in-place) is
    form-checked and skipped, 5<->5.  Returns [(k, ib, obj, iso)]."""
    out = []
    k, ib = lo, ilo
    while k < hi:
        if selfcall is not None and k == selfcall - 1:
            if band[ib:ib + 3] != b"\x90\x0e\xe8":
                out.append((k, ib, img[k], band[ib] if ib < len(band) else -1))
            k += 5
            ib += 5
            continue
        if ib >= ihi or ib >= len(band):
            out.append((k, ib, img[k], -1))
            k += 1
            continue
        if not omask[k] and not imask[ib] and img[k] != band[ib]:
            out.append((k, ib, img[k], band[ib]))
        k += 1
        ib += 1
    return out


def family_blocks(img, omask, lo, hi, ilo, ihi, imask, band):
    """difflib non-equal blocks on the UNMASKED streams, mapped back to
    real offsets.  Returns [(olo, ohi, ilo2, ihi2, tag)]."""
    ou = [k for k in range(lo, min(hi, len(img))) if not omask[k]]
    iu = [k for k in range(ilo, min(ihi, len(band))) if not imask[k]]
    sm = difflib.SequenceMatcher(None, [img[k] for k in ou],
                                 [band[k] for k in iu], autojunk=False)
    blocks = []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        olo = ou[i1] if i1 < len(ou) else hi
        ohi = ou[i2 - 1] + 1 if i2 > i1 else olo
        ilo2 = iu[j1] if j1 < len(iu) else ihi
        ihi2 = iu[j2 - 1] + 1 if j2 > j1 else ilo2
        blocks.append((olo, ohi, ilo2, ihi2, tag))
    return blocks


def main():
    rc = 0
    if not os.path.exists(OBJ):
        print(f"STRUCTURAL: no OBJ at {OBJ} - boot CMPWIN6 first")
        return 2
    m = og.parse_obj(OBJ)
    code = m.seg("SEG53C")
    data = m.seg("_DATA")
    print("== STRUCTURE ==")
    print("segdefs:", {k: (v["name"], v["class"], v["len"])
                       for k, v in m.segdefs.items()})
    # 035 §3.2 (T3 wiring): the 1,025-zero anchor moved from the
    # pilot TU to the dedicated seat TU O53T25CZ.C.  Seat-OBJ mode
    # (path name contains 25CZ): _DATA MUST be the 1,025 zeros,
    # _TEXT 0-len (the 038 first-appearance law), no code expected.
    # Pilot-OBJ mode: _DATA 0-LEN post-strip (accepted: 0-len = the
    # strip law; 1,025 zeros = a legacy pre-strip OBJ, noted).
    if "25CZ" in os.path.basename(OBJ):
        dat = bytes(m.images[data]) if data is not None else b""
        if dat != b"\x00" * 1025:
            print(f"SEAT FAIL: _DATA not 1025 zeros (len {len(dat)})")
            return 2
        print("_DATA: 1025 zero bytes OK (the seat TU, [0x38cc,0x3ccd))")
        txt = m.seg("_TEXT")
        if txt is not None and m.segdefs[txt]["len"] != 0:
            print(f"SEAT FAIL: _TEXT len {m.segdefs[txt]['len']} != 0 "
                  "(the 038 first-appearance law)")
            return 2
        print("_TEXT: 0-len OK (the 038 first-appearance law)")
        return 0
    if code is None or data is None:
        print("STRUCTURAL FAIL: SEG53C/_DATA missing")
        return 2
    img = bytes(m.images[code])
    dat = bytes(m.images[data])
    if dat == b"\x00" * 1025:
        print("_DATA: 1025 zero bytes (LEGACY pre-strip OBJ, 035 §3.2)")
    elif len(dat) == 0:
        print("_DATA: 0-LEN (post-strip, 035 §3.2 - the seat rides "
              "O53T25CZ.C)")
    else:
        nz = [k for k, v in enumerate(dat) if v]
        print(f"CENSUS FAIL: _DATA not 0-len/1025 zeros (len {len(dat)}, "
              f"nonzero {nz[:8]})")
        rc = 2

    print("\n== CENSUS ==")
    fx = census(m)
    mine = [f for f in fx if f[0] == code]
    # prologue anchors: loc2-span2 riding a B8 immediate, dynamically
    pro = [f for f in mine if f[1] == 2 and f[3] == 2
           and f[2] >= 1 and img[f[2] - 1] == 0xB8]
    ok_pro = [f for f in pro if f[4] == 0 and f[5] == 1 and f[6] == 1
              and f[7] == 4 and f[8] == data]
    vt2 = [f for f in mine if f[1] == 2 and f[3] == 2
           and f[2] not in [p[2] for p in pro]]
    vt5 = [f for f in mine if f[1] == 5]
    ptr = [f for f in mine if f[1] == 3 and f[3] == 4]
    selfcall = [f for f in ptr if f[7] == 4 and f[8] == code]
    extptr = [f for f in ptr if f not in selfcall]
    print(f"SEG53C LEDATA len: {len(img)} (boot-2 class: 653 = 632 + 20 "
          f"tbl + 1 unlinked call)")
    print(f"fixups total SEG53C: {len(mine)}")
    print(f"  prologue anchors: {len(pro)} found @ "
          f"{[hex(f[2]) for f in pro]}; species-strict (grp/_DATA): "
          f"{len(ok_pro)}")
    for f in pro:
        if f not in ok_pro:
            print(f"    SPECIES FAIL @ {hex(f[2])}: F={f[4]} frame={f[5]} "
                  f"fdat={f[6]} targ={f[7]} tdat={f[8]} (want grp/1, "
                  f"seg/{data})")
    print(f"  vt stores: loc2 SEG x{len(vt2)} @ "
          f"{[hex(f[2]) for f in vt2]}, loc5 off-ops x{len(vt5)} "
          f"(vendor class = loc2 SEG + loc5 off, the off link-resolves "
          f"to the 0x9af literal, no NE row)")
    print(f"  far POINTER x{len(extptr)}, same-seg POINTER x"
          f"{len(selfcall)}")
    if len(ok_pro) != 4:
        print("CENSUS FAIL: prologue anchors/species")
        rc = 2
    if len(mine) not in (25, 26):
        # 25 = vendor-shape (SEG-stores); 26 = pair-forms (+loc5) etc.
        print(f"CENSUS NOTE: fixup count {len(mine)} vs zone truth 25 - "
              f"the byte walk arbitrates")

    # iso side
    ne = fd.load_ne(ISO, 53)
    band = ne["seg"][BAND_LO:TBL_HI]
    imask = bytearray(len(band))
    for r in ne["recs"]:
        if BAND_LO <= r["soff"] < TBL_HI:
            for k in range(r["span"]):
                imask[r["soff"] - BAND_LO + k] = 1

    # obj side masks
    omask = bytearray(max(len(img), 1))
    selfcall = None
    for f in mine:
        loc, mpo = f[1], f[2]
        if f[3] is None:
            continue
        if loc == 5:
            # v3 law: loc5 mpo = operand START (mask mpo..mpo+1)
            for k in range(mpo, mpo + 2):
                if 0 <= k < len(omask):
                    omask[k] = 1
        else:
            for k in range(f[3]):
                if mpo + k < len(omask):
                    omask[mpo + k] = 1
        if loc == 3 and f[7] == 4 and f[8] == code:
            selfcall = mpo

    # obj fn anchors from PUBDEFs (underscore-stripped acceptance lives
    # in obj_gate; here we match the mangled spellings)
    pm = {}
    for p in m.pubs:
        pm[p[2]] = p[1]
    spans = []
    ok_anchors = all(n in pm for n in PUB_ORDER)
    if ok_anchors:
        for i, n in enumerate(PUB_ORDER):
            lo = pm[n]
            hi = pm[PUB_ORDER[i + 1]] if i + 1 < len(PUB_ORDER) else len(img)
            spans.append((lo, hi))
    else:
        print("ANCHOR NOTE: pubdef spellings not found - per-fn walk off")
        spans = None

    print("\n== LENGTHS (per-fn, obj vs iso band) ==")
    tot_o = tot_i = 0
    if spans:
        fnspans = [(spans[0][0], spans[1][0], "fn1"),
                   (spans[1][0], spans[2][0], "fn2"),
                   (spans[2][0], spans[3][0] - 20, "fn3"),
                   (spans[3][0] - 20, spans[3][0], "fn3tbl"),
                   (spans[3][0], len(img) - 20, "fn4"),
                   (len(img) - 20, len(img), "fn4tbl")]
    else:
        fnspans = []
    for (olo, ohi, nm), (ilo, ihi, ifn) in zip(fnspans, ISO_FN):
        d = (ohi - olo) - (ihi - ilo)
        tot_o += ohi - olo
        tot_i += ihi - ilo
        mark = "" if d == 0 else f"  (delta {d:+d})"
        print(f"  {nm:14s} obj [0x{olo:03x},0x{ohi:03x})={ohi-olo:3d}B  "
              f"iso {ihi-ilo:3d}B{mark}")
    print(f"  {'TOTAL':14s} obj {tot_o:3d}B  iso {tot_i:3d}B  "
          f"(delta {tot_o - tot_i:+d})")

    print("\n== BYTES (per-fn mask-aware walk, self-call 5<->5) ==")
    grand = 0
    for (olo, ohi, nm), (ilo, ihi, ifn) in zip(fnspans, ISO_FN):
        d = pair_walk(img, omask, olo, ohi, ilo, ihi, imask, band,
                      selfcall if nm == "fn1" else None)
        grand += len(d)
        head = f"  {nm:14s} diffs={len(d)}"
        if d:
            print(head + "  first @ " + " ".join(
                f"[0x{k:03x}:{a:02x}v{b:02x}]" for k, ib, a, b in d[:4]))
        else:
            print(head + "  (mask-aware)")
    print(f"  pair-walk total: {grand}")

    print("\n== FAMILIES (difflib blocks, unmasked streams) ==")
    nblocks = 0
    ndiff = 0
    for (olo, ohi, nm), (ilo, ihi, ifn) in zip(fnspans, ISO_FN):
        blocks = family_blocks(img, omask, olo, ohi, ilo, ihi, imask, band)
        for olo2, ohi2, ilo2, ihi2, tag in blocks:
            nblocks += 1
            octx = img[olo2:ohi2]
            ictx = band[ilo2:ihi2]
            kind = "diff"
            if olo2 == ohi2:
                # obj-side empty: phantom if the aligned obj window is
                # entirely fixup-masked (link-supplied bytes)
                alo = ilo2 - ilo + olo
                ahi = ihi2 - ilo + olo
                if alo >= 0 and ahi <= len(omask) and all(omask[k] for k in range(alo, ahi)) \
                        and (ahi - alo) == (ihi2 - ilo2):
                    kind = "linkres"
            if kind == "diff":
                ndiff += 1
            print(f"  {nm:6s} {kind:7s} {tag:7s} obj[0x{olo2:03x},0x{ohi2:03x})"
                  f"={octx.hex() or '-'}  iso[0x{BAND_LO+ilo2:03x},"
                  f"0x{BAND_LO+ihi2:03x})={ictx.hex() or '-'}")
    print(f"  family blocks: {nblocks} ({ndiff} diff, "
          f"{nblocks - ndiff} linkres)")

    if grand or tot_o != tot_i:
        rc = max(rc, 1)
    elif rc == 0:
        pass

    print("\n== SYMBOLS (informational) ==")
    print("pubs:", [p[2] for p in m.pubs][:12])
    print("extdefs:", m.extdefs)
    print("\n== ROW PREDICT-NOTE ==")
    print("the 4 prologue rows render OFFSET alg=0 add=0 -> 57:<this "
          "_DATA base in DGROUP>;")
    print("57:38cc parity additionally requires the tranche seat (this "
          "_DATA at DGROUP 0x38cc,")
    print("DG38CBT shrunk to [0x38cb,0x38cc), RSP order before DG3CCDT).")
    print(f"\nVERDICT rc={rc} " +
          ("(GREEN - byte-parity reachable pending the tranche seat)"
           if rc == 0 else "(DIFFS/STRUCTURAL - see above)"))
    return rc


if __name__ == "__main__":
    sys.exit(main())
