#!/usr/bin/env python3
"""comp_fix.py - the U-A comp/add-bit re-stamper (ticket 168, unit U-A of
readout 162's 300-row form-mismatch ladder).

Consumes decomp/skel43/comp_fix_sites.json (built by
gen_comp_fix_sites.py from the /tmp/FMCensus162 machine truth) and
rewrites, per (stem, ledata_off, mpo) seat, the injected fd-5X FIXUPP
subrecord in the staged OBJ to the iso-rendering form:

  segdef-restamp   [b0][mpo][0x50][idx][disp16][70 70]
                   (FM-A same-seg + F-lit; disp = tgt - cell_start + 1;
                   t2 = cell base + disp - 1, the st2a0 rig law - 021.)
  segdisp-inplace  [b0][mpo][0x50][idx][disp16'] [70 70]
                   (D-disp / FM-E fd50 rows; disp -= cell_start.)

The 70 70 THREAD tail is the walk-law pad (021 sec 3.1): legal 1-B
thread defs that keep obj_gate's conservative FIXUPP walk synced when a
disp byte carries bit 7; TLINK consumes the subrecord + two thread defs
with the render unchanged.  LEDATA bytes are never touched (the
DB-verbatim image law); FIXUPP records re-emit with corrected length +
checksum (emit law: (-sum(body)) & 0xFF).  EXTDEF record bodies are
asserted byte-identical (budget 156 sec 5: no EXTDEF added or dropped).

Every index datum is parsed through obj_gate._rd_idx and cross-checked
against obj_gate.omf_idx (the wave-2.5 2-byte OMF index law).

Usage (RUN43.SH host window, after the st2/st5/st2a0/ext* injectors,
BEFORE refile_order_sites/order_stamp):
    python3 decomp/skel43/comp_fix.py --work $WORK/SKEL43/OBJ [--dry-run]
"""
import argparse, importlib.util, json, os, struct, sys
from collections import defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REC_FIXUPP = 0x9C
REC_LEDATA = (0xA0, 0xA2)
REC_EXTDEF = 0x8C


def _load_objgate():
    spec = importlib.util.spec_from_file_location(
        "obj_gate", os.path.join(REPO, "src2", "skel27", "obj_gate.py"))
    og = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(og)
    return og


OG = _load_objgate()
_rd_idx = OG._rd_idx
omf_idx = OG.omf_idx


class Fail(Exception):
    pass


def parse_records(data, path):
    """[(type, body-without-checksum)] with checksum verification."""
    recs, i = [], 0
    while i < len(data):
        if i + 3 > len(data):
            raise Fail(f"{path}: truncated record header at {i:#x}")
        t = data[i]
        ln = struct.unpack_from("<H", data, i + 1)[0]
        if i + 3 + ln > len(data) or ln < 1:
            raise Fail(f"{path}: bad record length {ln} at {i:#x}")
        body = data[i + 3:i + 3 + ln]
        ck = body[-1]
        core = body[:-1]
        if (-sum(core)) & 0xFF != ck:
            raise Fail(f"{path}: checksum mismatch on rec {t:#04x} "
                       f"at {i:#x} (got {ck:#04x}, want "
                       f"{(-sum(core)) & 0xFF:#04x})")
        recs.append((t, core))
        i += 3 + ln
        if t in (0x8A, 0x8B):
            break
    if i != len(data):
        raise Fail(f"{path}: trailing bytes after MODEND")
    return recs


def emit_records(recs):
    out = bytearray()
    for t, body in recs:
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body
        out += bytes([(-sum(body)) & 0xFF])
    return bytes(out)


def walk_fixupp(body, path):
    """LEDATA-aware subrecord walk (rawfix3 law, 2-byte index law).
    Yields (start, end, mpo) per FIXUP subrecord."""
    i = 0
    while i < len(body):
        b0 = body[i]
        if not b0 & 0x80:                  # THREAD: always 1 B
            i += 1
            continue
        if i + 3 > len(body):
            raise Fail(f"{path}: truncated FIXUPP subrecord at {i}")
        mpo = ((b0 & 3) << 8) | body[i + 1]
        fd = body[i + 2]
        Fp = (fd >> 7) & 1
        frame = (fd >> 4) & 7
        Tp = (fd >> 3) & 1
        targ = fd & 7
        q = i + 3
        if Fp:
            if frame == 3:
                q += 2
            elif frame not in (4, 5):
                _d, q = _rd_idx(body, q)
        if Tp == 0:
            if targ == 3:
                q += 2
            else:
                _d, q = _rd_idx(body, q)
                if targ <= 2:
                    q += 2
        else:
            if (targ & 3) == 3:
                q += 2
            else:
                _d, q = _rd_idx(body, q)
                if targ in (5, 7):
                    q += 2
        yield i, q, mpo
        i = q


def process(path, seats, dry, verbose):
    """seats: list for ONE stem.  Returns (patched, skipped) counts."""
    stem = seats[0]["stem"]
    data = open(path, "rb").read()
    recs = parse_records(data, path)
    ledata_before = [bytes(b) for t, b in recs if t in REC_LEDATA]
    extdef_before = [bytes(b) for t, b in recs if t == REC_EXTDEF]
    # pass 1: index every FIXUPP record with its LEDATA context + walked
    # subrecords (several FIXUPP records may follow one LEDATA - chunked
    # streams - so a seat is assigned to the record that actually
    # contains its mpo under the matching LEDATA context).
    fix_recs = []
    last = None
    for ri, (t, body) in enumerate(recs):
        if t in REC_LEDATA:
            last = (body[0], struct.unpack_from("<H", body, 1)[0])
        elif t == REC_FIXUPP:
            fix_recs.append((ri, last, list(walk_fixupp(body, path))))
    # pass 2: assign each seat to its unique containing record
    patch_at = {}      # rec idx -> [(start, end, new, seat)]
    patched = skipped = 0
    for s in seats:
        ctx = (s["seg"], s["ledata_off"])
        cands = [fr for fr in fix_recs
                 if fr[1] == ctx
                 and any(m == s["mpo"] for _a, _b, m in fr[2])]
        if not cands:
            raise Fail(f"{path}: seat {s['side']}{s['ord']} "
                       f"(seg {s['seg']} loff {s['ledata_off']:#x} mpo "
                       f"{s['mpo']:#x}) not found in any FIXUPP record")
        if len(cands) > 1:
            raise Fail(f"{path}: seat {s['side']}{s['ord']} mpo "
                       f"{s['mpo']:#x} ambiguous across "
                       f"{len(cands)} FIXUPP records")
        ri, _ctx, spans = cands[0]
        start, end, mpo = next(sp for sp in spans if sp[2] == s["mpo"])
        body = recs[ri][1]
        new = bytes.fromhex(s["new_bytes"])
        old = bytes.fromhex(s["old_bytes"])
        # the walk's span ends at the disp datum; the 70 70 pad tails are
        # separate THREAD items, so idempotence compares the FULL new
        # form at the seat offset, not the walked span
        if body[start:start + len(new)] == new:
            skipped += 1
            continue
        cur = bytes(body[start:end])
        if cur == old:
            patch_at.setdefault(ri, []).append((start, end, new, s))
        elif body[start:start + len(old)] == old:
            patch_at.setdefault(ri, []).append(
                (start, start + len(old), new, s))
        else:
            raise Fail(f"{path}: seat {s['side']}{s['ord']} mpo "
                       f"{s['mpo']:#x}: bytes {cur.hex(' ')} match neither "
                       f"old {old.hex(' ')} nor new {new.hex(' ')}")
    # pass 3: apply replacements end->start per record, re-emit
    out_recs = list(recs)
    for ri, repl in patch_at.items():
        b = bytearray(recs[ri][1])
        for start, end, new, s in sorted(repl, key=lambda v: -v[0]):
            b[start:end] = new
            patched += 1
            if verbose:
                print(f"  {stem}: {s['side']}{s['ord']} seat "
                      f"{s['soff']:#06x} mpo {s['mpo']:#x} {s['route']} "
                      f"{s['old_bytes']} -> {s['new_bytes']}")
        out_recs[ri] = (recs[ri][0], bytes(b))
    # --- invariants ---
    ledata_after = [bytes(bb) for tt, bb in out_recs if tt in REC_LEDATA]
    if ledata_before != ledata_after:
        raise Fail(f"{stem}: LEDATA bytes changed (image law violated)")
    extdef_after = [bytes(bb) for tt, bb in out_recs if tt == REC_EXTDEF]
    if sorted(extdef_before) != sorted(extdef_after):
        raise Fail(f"{stem}: EXTDEF records changed (budget 156 sec 5)")
    # index-datum law: emitted idx datums must equal omf_idx(seat idx)
    for s in seats:
        ib = omf_idx(s["idx"])
        nb = bytes.fromhex(s["new_bytes"])
        if s["route"] == "segdef-restamp" and nb[3:3 + len(ib)] != ib:
            raise Fail(f"{stem}: segidx datum {nb[3:3 + len(ib)].hex(' ')} "
                       f"!= omf_idx({s['idx']:#x}) (wave-2.5 law)")
        if s["route"] == "segdef-restamp" and s["idx"] > 0x3FFF:
            raise Fail(f"{stem}: segidx {s['idx']:#x} exceeds 14 bits")
    if not dry:
        open(path, "wb").write(emit_records(out_recs))
    return patched, skipped


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", required=True, help="staged OBJ dir")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "comp_fix_sites.json"))
    ap.add_argument("--side", choices=("H", "U"), default=None,
                    help="restrict to one binary side's seats")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    seats = man["seats"]
    if a.side:
        seats = [s for s in seats if s["side"] == a.side]
    by_stem = defaultdict(list)
    for s in seats:
        by_stem[s["stem"]].append(s)
    dup = {k: len(v) for k, v in by_stem.items()
           if len({(x['seg'], x['ledata_off'], x['mpo']) for x in v}) != len(v)}
    if dup:
        raise Fail(f"duplicate manifest seats: {sorted(dup)[:8]}")
    tot_p = tot_s = 0
    for stem in sorted(by_stem):
        path = os.path.join(a.work, stem + ".OBJ")
        if not os.path.exists(path):
            print(f"{stem}: no staged OBJ, skipped", file=sys.stderr)
            continue
        p, s = process(path, by_stem[stem], a.dry_run, a.verbose)
        tot_p += p
        tot_s += s
        if a.verbose:
            print(f"{stem}: patched {p} already-stamped {s}")
    mode = "dry-run" if a.dry_run else "restamped"
    print(f"comp_fix {mode}: {tot_p} patched, {tot_s} already-stamped "
          f"(manifest {len(seats)} seats, {len(by_stem)} stems)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
