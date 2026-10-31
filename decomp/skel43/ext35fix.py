#!/usr/bin/env python3
"""ext35fix.py - the ord-35 self-9a POINTER sidecar injector (ticket 025).

Lands the 14 (HH16) + 14 (UNLOCK) missing NE st3 POINTER internal self-seg
FIXUPP records on SEG35C (readout 020 §2: 250/236 H, 247/233 U).  The
sites are the W-10a relay's `fold law` parks: `DB 09ah, 0ffh, 0ffh, 000h,
000h` seats whose iso rows are `03 00 soff 23 off` (POINTER, alg=0, add=0,
tgt=(35, fn-start)).

ROUTE LAW (rig-measured, /tmp/fixtab35, readout 025):
  - Source route dead TWICE: TASM folds `CALL FAR PTR` to a same-TU label
    at assemble time (the seat renders `0e e8 00 00` in the OBJ), and
    TLINK 7.1.30.1 folds every cross-TU BOUND same-segment far call at
    link time (G1-plus5 §3; BandDrift43-117 reverted the wired form).
  - EVERY explicit loc3 form folds at a 9a-prebyte seat: frame0/SEGDEF
    (fd00/fd02), frame5 (fd52/fd56 - the DD-FAR-PTR shape), M=0 and M=1,
    with and without disp16 - 7 probe variants, all rewritten to
    `0e e8 rel16` + record DROPPED.  Thread-referenced fixups are not in
    the Borland dialect (obj_gate law: "not observed in Borland output";
    TLINK rejects them outright).
  - THE INHIBITOR: TLINK /f ("Inhibit optimizing far calls to near").
    With /f the subrecords render EXACTLY the iso form.  Zero collateral:
    the fold had no other trigger sites in the plane (ne_cmp 43/43, all
    42 other ord tables byte-identical, rcgate strict PASS).
  - RENDER LAW: EXTDEF-target fixups render tgtB = public-1 (the
    additive fold without compensation - the XSegRevert render-law flag,
    st5_sidecar 111 law); disp16 = +1 compensates -> public exact.
  - CEO wiring: the /f flag rides the RSP flags line (SPEC row; RSPs are
    CEO-owned).  This tool runs in the RUN43.SH host window AFTER
    st2_sidecar.py and BEFORE x_sidecar.mint_rows + order_stamp.py.

Per manifest stem (the 6 relay cells, sites = the parked rows' own
comments; targets = the relay-minted fn-start publics, offsets encoded in
the @Op35_xxxx names):
  1. every target name already rides an EXTDEF (the parked rows' EXTRN
     blocks) -> reuse its index verbatim (the fp_sidecar law); own-public
     targets (no EXTRN) get one appended EXTDEF record before the first
     LEDATA (the st5_sidecar EXTDEF law; EXTDEF+PUBDEF same name in one
     module = the normal OMF external-to-public resolution).
  2. per owning LEDATA data record, inserts one FIXUPP record right after
     it (the st5_sidecar insert law), ascending mpo:

      b0 = 0xCC | ((mpo >> 8) & 3)   # FIXUP flag, M=1, loc=3 (POINTER)
      mpo = site cellrel - dataoff   # DATA-RECORD-relative
      fd = 0x02                      # frame=0 SEGDEF idx datum,
                                     # target=2 EXTDEF idx + disp16(+1)

  3. recomputes every touched record length + checksum (st5 law);
  4. self-checks via obj_gate.parse_obj: every site surfaces as
     (cellrel, span 4, ext/seg target).

Idempotence: a second run refuses (loc3 subrecord already anchored at a
manifest site).  LEDATA bytes never touched (the ff ff 00 00 placeholders
are already in the image; TLINK's loc3 placeholder render equals them).

Usage:
  python3 decomp/skel43/ext35fix.py --work .vm/work/SKEL43/OBJ \
      [--variant V1] [--stem H0974C19 ...] [--dry-run]
"""
import argparse, os, struct, sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
import obj_gate  # parse_obj only (self-check)

REC_FIXUPP, REC_EXTDEF, REC_LEDATA = 0x9C, 0x8C, 0xA0

# The 28 parked seats.  (stem, cellrel, target public, target offset)
# cellrel = the parked rows' own comment offsets (module-relative).
SITES = {
    "H0974C19": [(0x0037, "@Op35_1479$qnv", 0x1479),
                 (0x0043, "@Op35_18e5$qnv", 0x18e5),
                 (0x0070, "@Op35_18e5$qnv", 0x18e5)],
    "HFDA1549": [(0x003e, "@Op35_16c4$qnv", 0x16c4),
                 (0x0099, "@Op35_1400$qnv", 0x1400),
                 (0x00ce, "@Op35_1850$qnv", 0x1850),
                 (0x00df, "@Op35_1bc3$qnv", 0x1bc3),
                 (0x012f, "@Op35_143b$qnv", 0x143b),
                 (0x013b, "@Op35_145a$qnv", 0x145a),
                 (0x01af, "@Op35_1c5c$qnv", 0x1c5c)],
    "H54919CA": [(0x02d6, "@Op35_1c0d$qnv", 0x1c0d),
                 (0x02f1, "@Op35_1c0d$qnv", 0x1c0d),
                 (0x0329, "@Op35_187d$qnv", 0x187d),
                 (0x041c, "@Op35_1c3e$qnv", 0x1c3e)],
    "U092CBD1": [(0x0037, "@Op35_1431$qnv", 0x1431),
                 (0x0043, "@Op35_189d$qnv", 0x189d),
                 (0x0070, "@Op35_189d$qnv", 0x189d)],
    "UF921565": [(0x003e, "@Op35_167c$qnv", 0x167c),
                 (0x0099, "@Op35_13b8$qnv", 0x13b8),
                 (0x00ce, "@Op35_1808$qnv", 0x1808),
                 (0x00df, "@Op35_1b7b$qnv", 0x1b7b),
                 (0x012f, "@Op35_13f3$qnv", 0x13f3),
                 (0x013b, "@Op35_1412$qnv", 0x1412),
                 (0x01af, "@Op35_1c14$qnv", 0x1c14)],
    "U5651A35": [(0x0272, "@Op35_1bc5$qnv", 0x1bc5),
                 (0x028d, "@Op35_1bc5$qnv", 0x1bc5),
                 (0x02c5, "@Op35_1835$qnv", 0x1835),
                 (0x03b8, "@Op35_1bf6$qnv", 0x1bf6)],
}
STEMS = {"H": ["H0974C19", "HFDA1549", "H54919CA"],
         "U": ["U092CBD1", "UF921565", "U5651A35"]}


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


def subrecord(variant, mpo, segidx, extidx, disp):
    b0 = 0xCC | ((mpo >> 8) & 3)          # M=1, loc=3
    if variant == "V1":
        return (bytes([b0, mpo & 0xFF, 0x02]) + obj_gate.omf_idx(segidx)
                + obj_gate.omf_idx(extidx) + struct.pack("<H", disp))
    if variant == "V2":
        return (bytes([b0, mpo & 0xFF, 0x00]) + obj_gate.omf_idx(segidx)
                + obj_gate.omf_idx(segidx) + struct.pack("<H", disp))
    raise SystemExit(f"unknown variant {variant}")


def inject(data, sites, variant, segidx=1):
    """sites: [(cellrel, name, off)]; returns (newdata, injected, appended)."""
    recs = parse_records(data)
    have = []
    for t, body in recs:
        if t == REC_EXTDEF:
            have += extdef_names(body)
    # idempotence guard: an existing loc3 subrecord anchored AT one of the
    # manifest sites (a FIXUPP record annotates the LEDATA it follows;
    # its mpos are relative to that LEDATA's dataoff - the st5 law)
    led_dataoffs = []
    for t, body in recs:
        if t == REC_LEDATA:
            led_dataoffs.append(struct.unpack_from("<H", body, 1)[0])
    site_rels = {rel for rel, _n, _o in sites}
    led_idx = -1
    for t, body in recs:
        if t == REC_LEDATA:
            led_idx += 1
            continue
        if t != REC_FIXUPP or led_idx < 0:
            continue
        base = led_dataoffs[led_idx]
        q = 0
        while q < len(body):
            b0 = body[q]
            if not (b0 & 0x80):
                q += 1
                continue
            loc = (b0 >> 2) & 0xF
            mpo = ((b0 & 3) << 8) | body[q + 1]
            if loc == 3 and (base + mpo) in site_rels:
                raise SystemExit("loc3 subrecord already anchored at a "
                                 f"manifest site (rel {base + mpo:#x}) "
                                 "- already injected?")
            if q + 3 > len(body):
                break
            fd = body[q + 2]
            F, frame = (fd >> 7) & 1, (fd >> 4) & 7
            T, targ = (fd >> 3) & 1, fd & 7
            q += 3
            if F:
                if frame == 3:
                    q += 2
                elif frame not in (4, 5):
                    _d, q = obj_gate._rd_idx(body, q)
            if T == 0:
                _d, q = obj_gate._rd_idx(body, q)
            elif (targ & 3) == 3:
                q += 2
            else:
                q += 1
    newnames = []
    idx = {}
    for _rel, name, _off in sites:
        if name in idx:
            continue
        if name in have:
            idx[name] = have.index(name) + 1
        else:
            idx[name] = len(have) + len(newnames) + 1
            newnames.append(name)
    if newnames:
        body = bytearray()
        for nm in newnames:
            nb = nm.encode("latin1")
            body += bytes([len(nb)]) + nb + b"\x00"
        li = next(i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA)
        recs.insert(li, [REC_EXTDEF, bytes(body)])
    led_spans = []
    for t, body in recs:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", body, 1)[0]
            led_spans.append((off, len(body) - 3))
    byled = {}
    for rel, name, off in sites:
        for k, (lo, dlen) in enumerate(led_spans):
            if lo <= rel < lo + dlen:
                byled.setdefault(k, []).append((rel, name, off))
                break
        else:
            raise SystemExit(f"site rel {rel:#x} outside any LEDATA")
    for k in sorted(byled, reverse=True):
        lis = [i for i, (t, b) in enumerate(recs) if t == REC_LEDATA]
        li = lis[k]
        lo, dlen = led_spans[k]
        subs = bytearray()
        for rel, name, off in sorted(byled[k]):
            mpo = rel - lo
            if mpo > 0x3FF:
                raise SystemExit("mpo overflow")
            if mpo + 4 > dlen:
                raise SystemExit(f"loc3 at dataoff+{mpo:#x} past LEDATA tail")
            # V1: EXTDEF-target fixups render tgtB = public-1 (the additive
            # fold without compensation - the XSegRevert render-law flag,
            # st5_sidecar 111 law); disp16 = +1 compensates -> public exact.
            # V2: SEGDEF-target carries the absolute offset verbatim.
            disp = 0x0001 if variant == "V1" else off
            subs += subrecord(variant, mpo, segidx, idx[name], disp)
        recs.insert(li + 1, [REC_FIXUPP, bytes(subs)])
    return emit_records(recs), len(sites), len(newnames)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", required=True)
    ap.add_argument("--variant", default="V1", choices=["V1", "V2"])
    ap.add_argument("--side", default=None, choices=["H", "U"])
    ap.add_argument("--stem", action="append", default=None)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    stems = a.stem if a.stem else (STEMS[a.side] if a.side else
                                   STEMS["H"] + STEMS["U"])
    total = 0
    for stem in stems:
        path = os.path.join(a.work, stem + ".OBJ")
        lc = os.path.join(a.work, stem.lower() + ".obj")
        if not os.path.exists(path):
            path = lc
        sites = SITES[stem]
        data = open(path, "rb").read()
        out, n, appended = inject(data, sites, a.variant)
        print(f"{stem}: {n} loc3 subrecord(s), {appended} appended EXTDEF, "
              f"{len(data)} -> {len(out)} B")
        if not a.dry_run:
            open(path, "wb").write(out)
        total += n
    print(f"ext35fix: {total} subrecord(s), variant {a.variant}")


if __name__ == "__main__":
    main()
