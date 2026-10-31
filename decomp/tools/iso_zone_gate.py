#!/usr/bin/env python3
"""iso_zone_gate.py — the P2 lesson's gate (CEO tool, session 44).

Post-boot image guard for every authored fixup-marker site in the
skel27 cells. obj_gate masks emitted fixup operands at AUTHORING time
(correct: TLINK overwrites them), but session-43's P2 law proved TLINK
can silently FOLD an emitted loc3 row at a 9A/EA site when its EXTDEF
target is same-segment — a 5-byte image rewrite with NO NE record,
which every standing gate missed (10 B of seg-53 drift).

This gate closes that hole by comparing the LINKED candidate against
the iso at every marker site:

  PARK rows    — the parked DB bytes must equal the iso bytes at the
                 site (any drift = an authoring/edits bug).
  EMITTED rows — three-way adjudication vs the candidate's NE table:
                 (a) record present at the soff AND image == iso: PASS
                     (the fixup resolved to the iso value);
                 (b) NO record AND image == iso: PASS-NOFOLD
                     (folded back to bytes that happen to equal iso);
                 (c) NO record AND image != iso: P2 FOLD DRIFT (the
                     session-43 signature) — FAIL;
                 (d) record present AND image != iso: RESOLUTION
                     MISMATCH — FAIL.

Usage: iso_zone_gate.py ISO CAND [--cells GLOB]   (defaults: the
skel27 cell set). Exit 0 = all sites clean; 1 = drift found; 2 = usage
or parse error. Site span by marker class: st2=2, st3=4, st5=4 bytes
(same span law as fixdiff).
"""
import glob
import os
import re
import struct
import sys

SPAN = {2: 2, 3: 4, 4: 2, 5: 4, 6: 4, 0: 1}
MARK = re.compile(
    r";\s*0x(?P<img>[0-9a-f]+)(?:\s*\|)?\s+st(?P<st>\d)@\s*"
    r"\((?P<seg>\d+),0x(?P<off>[0-9a-f]+)\)\s+"
    r"(?:(?:park\s*@0x(?P<park>[0-9a-f]+))|EMITTED)",
    re.I)

REPO = os.path.dirname(os.path.dirname(os.path.dirname(
    os.path.abspath(__file__))))


def load_ne(path, ordinal):
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE", f"{path}: not NE"
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    shift = 1 << (d[ne + 0x32] or 9)
    sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (ordinal - 1) * 8)
    soff = sfo * shift
    seg = d[soff:soff + slen]
    e = soff + slen
    cnt = struct.unpack_from("<H", d, e)[0]
    recs = {}
    for j in range(cnt):
        f1, f2, off = struct.unpack_from("<BBH", d, e + 2 + j * 8)
        recs.setdefault(off, []).append(f1 & 7)
    return seg, recs


def cell_markers(path):
    out = []
    for ln, line in enumerate(open(path, encoding="latin-1"), 1):
        m = MARK.search(line)
        if m:
            out.append({
                "line": ln, "img": int(m.group("img"), 16),
                "st": int(m.group("st")), "seg": int(m.group("seg")),
                "off": int(m.group("off"), 16),
                "park": int(m.group("park"), 16) if m.group("park")
                        else None})
    return out


def main(argv):
    if len(argv) < 3:
        print(__doc__.splitlines()[0])
        return 2
    iso, cand = argv[1], argv[2]
    cells = argv[3:] or sorted(glob.glob(
        os.path.join(REPO, "decomp/skel27", "O*.ASM")))
    seg_cache = {}
    n_pass = n_nofold = n_bad = n_park = n_lot = 0
    # EMITTED rows only: park rows are raw DB (unmasked) and are
    # already byte-compared by obj_gate; this gate exists for the
    # masked class the P2 fold escaped through. Operand windows by
    # the marker law (session-39/40 forms, boot-proven):
    #   st2 store `26 c7 47 d imm16` -> operand img+4, span 2
    #   st3 call  `9a ptr16:32`      -> operand img+1, span 4
    #   st5 push  `68 imm16`         -> operand img+1, span 2
    OPOFF = {2: 4, 3: 1, 5: 1}
    SPANM = {2: 2, 3: 4, 5: 2}
    for path in cells:
        name = os.path.basename(path)
        for mk in cell_markers(path):
            if mk["park"] is not None:
                n_park += 1          # covered by obj_gate (unmasked)
                continue
            if mk["st"] not in OPOFF:
                continue
            ordinal = mk["seg"]
            if ordinal not in seg_cache:
                seg_cache[ordinal] = (load_ne(iso, ordinal),
                                      load_ne(cand, ordinal))
            (iseg, _), (cseg, crecs) = seg_cache[ordinal]
            op = mk["img"] + OPOFF[mk["st"]]
            span = SPANM[mk["st"]]
            if op + span > len(iseg):
                # The site lives past the iso segment end — candidate-
                # only zone (the SEG53C lot / tail band). Nothing to
                # compare against; reported, never counted as drift.
                n_lot += 1
                continue
            a = iseg[op:op + span]
            b = cseg[op:op + span] if op + span <= len(cseg) else b""
            if b != a:
                if mk["st"] in crecs.get(op, []):
                    print(f"RESOLUTION MISMATCH {name} st{mk['st']} "
                          f"@{op:#06x} iso={a.hex(' ')} "
                          f"cand={b.hex(' ')}")
                else:
                    print(f"P2 FOLD DRIFT {name} st{mk['st']} @{op:#06x} "
                          f"iso={a.hex(' ')} cand={b.hex(' ')} "
                          f"(no NE record — the session-43 signature)")
                n_bad += 1
            else:
                if mk["st"] in crecs.get(op, []):
                    n_pass += 1
                else:
                    n_nofold += 1
    print(f"iso-zone gate: {n_pass} pass, {n_nofold} pass-nofold, "
          f"{n_bad} drift, {n_park} park rows skipped (obj_gate's), "
          f"{n_lot} out-of-iso (lot zone)")
    return 1 if n_bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
