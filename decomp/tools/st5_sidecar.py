#!/usr/bin/env python3
"""st5_sidecar.py - the skel27 ord-53 PTR32/imm16 sidecar injector (host-side).

The 54 ord-53 iso st5 rows (readout 104 §1 PARK-ST5 + the 0x1748 row the
readout table dropped; ground truth = fixdiff --ord 53, PTR32 x54) are NOT
TASM-emit-able: TASM's imm16 operand fixups are loc2/BASE (the s2b boot-3
law), `DD` renders loc3 (=st3, wrong species), `DW` renders the dropped/
add-1 loc1 class, and 0 of 54 sites has a mov-imm opcode prefix (104 §0
item 2).  The vendor (BCC) emits OMF loc5 subrecords (fd=0x54 seg-target /
0x56 EXTDEF-target, zero displacement), which TLINK renders as NE st5
(fixpar-2026-10-23 Class B).  Exactly like the skel43 054/079 FP hints and
the XLane0715 sidecars, the subrecords are injected host-side AFTER TASM
and BEFORE TLINK - ported verbatim from decomp/skel43/st5_sidecar.py
(lane LaneLC54, readout 111) into the skel27 boot-#24 two-phase window.

Per manifest stem (decomp/skel27/st5_sites.json, generated from the measured
iso census):
  1. appends one EXTDEF record (the site target names, deduped) before
     the first LEDATA - indices continue after existing EXTDEFs (the
     EXTDEF-before-FIXUPP read-time law, REBUILD session 26);
  2. per LEDATA data record, inserts one FIXUPP record right after it
     carrying one subrecord per site anchored in that record, ascending
     mpo (the TASM single-run convention, 054 sec 5 F-ORD):

         b0 = 0xC0 | (5 << 2) | ((mpo >> 8) & 3)  # loc=5, bit6 SET, mpo hi
         mpo = site cellrel - dataoff             # DATA-RECORD-relative
         fd = 0x52                                # EXTDEF + 16-bit disp
         datum = 1-B EXTDEF index, disp = +1      # the 111 additive law

     (RIG-MEASURED iso-true on the boot-#24 scratch link, readout 111:
     TLINK's loc5 render folds the site image word ff ff additively, so
     the +1 displacement lands the EXTDEF's public offset EXACTLY - NE
     `05 00 <soff:2> <seg:2> <off:2>`, img `ff ff` KEPT - all 54 iso
     rows measured, fixdiff.load_ne.  NOTE: the skel43 0x94|k /
     fd=0x56 / no-disp shape this tool was ported from renders GARBAGE
     targets on the skel27 link - bit6 and the +1 compensation are both
     REQUIRED; the skel43 lane owns its own re-gate.);
  3. recomputes every touched record's length + checksum
     (chk = (-sum(payload)) & 0xFF, the probe-template law);
  4. self-checks by re-parsing the rewritten OBJ: every site must
     surface as a loc5/0x52 subrecord at led_off+mpo == cellrel.

The LEDATA image is never touched (mask-0 on-wait law: the st5 site bytes
are already in the image, TASM-assembled DB-verbatim, and TLINK's st5
placeholder render `ff ff` equals them).

The target publics are DEFINED-side mints in the owning O53_/O8_ stems
(image-neutral labels/publics; the census law, 104 §2): same-seg targets
mint @Op53_<off>$qnv at the owning cell; the two cross-seg targets
(8:1a05, 8:1bf3) reuse the standing @Op8_1a05/@Op8_1bf3 mints
(002-s2bconv already applied them in O8_190F/O8_1A20).  The three
`ff ff 00 00` sites (0x10f1/0x128d/0x1437) are EXCLUDED from the
manifest: DD = st3 != st5 (wrong species even if the carrier works,
104 §5 L-C) - they stay parked.

Usage (boot-#24 host window, RUNCUT.SH, AFTER the TASM phase):
  python3 decomp/tools/st5_sidecar.py --work $WORK/SKEL27/OBJ
"""
import argparse, json, os, struct, sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
import obj_gate  # noqa: F401  (parse_obj parity with the skel43 port)

REC_FIXUPP = 0x9C
REC_EXTDEF = 0x8C
REC_LEDATA = 0xA0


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


def extdef_names(body):
    names, p = [], 0
    while p < len(body):
        n = body[p]
        names.append(body[p + 1:p + 1 + n].decode("latin1"))
        p += 1 + n + 1
    return names


def inject(data, sites):
    """sites: [{rel, name}] cell-relative; returns (newdata, injected)."""
    recs = parse_records(data)
    have = []
    for t, body in recs:
        if t == REC_EXTDEF:
            have += extdef_names(body)
    todo = [s for s in sites]
    newnames = []
    idx = {}
    for s in todo:
        if s["name"] in have:
            # the target EXTDEF already exists in this module (a standing
            # EXTRN, e.g. the landed @Op8_1bf3 demand in O53_10A5): the
            # sidecar reuses its 1-B cumulative index - no second EXTDEF
            idx[s["name"]] = have.index(s["name"]) + 1
        elif s["name"] not in idx:
            idx[s["name"]] = len(have) + len(newnames) + 1
            newnames.append(s["name"])
    # idempotence guard: any existing loc5/0x56 subrecord = already injected
    for t, body in recs:
        if t != REC_FIXUPP:
            continue
        q = 0
        while q < len(body):
            b0 = body[q]
            if not (b0 & 0x80):
                q += 1
                continue
            loc = (b0 >> 2) & 0xF
            if q + 3 > len(body):
                break
            fd = body[q + 2]
            if loc == 5:
                raise SystemExit("loc5 fixup already present - already injected?")
            F, frame = (fd >> 7) & 1, (fd >> 4) & 7
            T, targ = (fd >> 3) & 1, fd & 7
            q += 3
            if F:
                if frame == 3:
                    q += 2
                elif frame not in (4, 5):
                    q += 1
            if T == 0:
                q += 1
            elif (targ & 3) == 3:
                q += 2
            else:
                q += 1
    # insert EXTDEF before the first LEDATA (fp_sidecar law)
    if newnames:
        body = bytearray()
        for nm in newnames:
            nb = nm.encode("latin1")
            body += bytes([len(nb)]) + nb + b"\x00"
        li = next(i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA)
        recs.insert(li, [REC_EXTDEF, bytes(body)])
    # group sites per LEDATA record
    byled = {}
    spans = []
    for t, body in recs:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", body, 1)[0]
            dlen = len(body) - 3
            spans.append((off, dlen))
    for s in todo:
        for k, (off, dlen) in enumerate(spans):
            if off <= s["rel"] < off + dlen:
                byled.setdefault(k, []).append(s)
                break
        else:
            raise SystemExit(f"st5 site rel 0x{s['rel']:x} outside any LEDATA")
    # insert FIXUPP after each LEDATA (walk backwards to keep indices)
    out_by_key = sorted(byled.items(), reverse=True)
    for k, ss in out_by_key:
        li = [i for i, (t, b) in enumerate(recs) if t == REC_LEDATA][k]
        off, dlen = spans[k]
        subs = bytearray()
        for s in sorted(ss, key=lambda x: x["rel"]):
            mpo = s["rel"] - off
            if mpo > 0x3FF:
                raise SystemExit("mpo overflow")
            if mpo + 2 > dlen:
                raise SystemExit(
                    f"loc5 at dataoff+{mpo:#x} within {dlen}B record: past tail")
            # THE 111 LAW (rig-measured iso-true, readout 111): b0 = 0xC0 |
            # (loc5<<2) | mpoHi - bit6 SET (TASM's own fixup bytes and the
            # boot-7 x_sidecar 0x88|k all carry it; the skel43 0x94|k shape
            # lacked it and rendered garbage), fd = 0x52 (EXTDEF + 16-bit
            # displacement), datum = idx, disp = +1: TLINK's loc5 render
            # folds the site image word (ff ff = -1) additively, so the +1
            # lands the EXTDEF's public offset EXACTLY - NE render
            # `05 00 soff tgtA tgtB`, img ff ff KEPT (rig 06FB proof:
            # 05 00 ee 09 35 00 b8 09 == iso 0x9ee byte-exact).
            b0 = 0xC0 | (5 << 2) | ((mpo >> 8) & 3)
            subs += bytes([b0, mpo & 0xFF, 0x52, idx[s["name"]], 0x01, 0x00])
        recs.insert(li + 1, [REC_FIXUPP, bytes(subs)])
    return emit_records(recs), len(todo)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default=".vm/work/SKEL27/OBJ")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "skel27",
        "st5_sites.json"))
    ap.add_argument("--stem", action="append", default=[])
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    # tolerate manifest keys spelled with the .ASM suffix (generator output)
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
        sites = man[stem]["sites"]
        new, n = inject(data, sites)
        if new == data:
            print(f"{stem}: already injected (idempotence guard), skipped")
            continue
        nrecs = parse_records(new)
        # self-check: exact subrecord walk, mpo resolved through the
        # OWNING LEDATA (record-local mpos collide across records -
        # boot-#11 scratch: HCDD46D1 rel 1518 (LEDATA off 0x3d6) and
        # rel 2514 (LEDATA off 0x7ba) both sit at mpo 0x218).  loc5 span
        # per obj_gate is 4, but TLINK's effective st5 render is the
        # 2-byte imm - tail-edge sites are legal.
        got = set()
        led_off = None
        for t, b in nrecs:
            if t == REC_LEDATA:
                led_off = struct.unpack_from("<H", b, 1)[0]
                continue
            if t != REC_FIXUPP or led_off is None:
                continue
            q = 0
            while q < len(b):
                b0 = b[q]
                if not (b0 & 0x80):
                    q += 1
                    continue
                loc = (b0 >> 2) & 0xF
                mpo = ((b0 & 3) << 8) | b[q + 1]
                fd = b[q + 2]
                F, frame = (fd >> 7) & 1, (fd >> 4) & 7
                T, targ = (fd >> 3) & 1, fd & 7
                q += 3
                if F:
                    if frame == 3:
                        q += 2
                    elif frame not in (4, 5):
                        q += 1
                if T == 0:
                    q += 1
                elif (targ & 3) == 3:
                    q += 2
                else:
                    q += 1
                if loc == 5 and fd == 0x52:
                    got.add(led_off + mpo)
                if fd in (0x50, 0x52):  # SEG/EXT + 16-bit displacement
                    q += 2
        if got != {s["rel"] for s in sites}:
            raise SystemExit(f"{stem}: self-check {len(got)} loc5 vs "
                             f"{len(sites)} sites")
        open(p, "wb").write(new)
        tot += n
        print(f"{stem}: injected {n} loc5 sidecar(s), parse-verified")
    print(f"st5 sidecar total: {tot}")


if __name__ == "__main__":
    main()
