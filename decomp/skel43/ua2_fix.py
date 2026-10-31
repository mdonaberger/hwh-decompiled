#!/usr/bin/env python3
"""ua2_fix.py - the U-A2 cross-seg FM-A provider-stub restamper.

Closes the 20 cross-seg FM-A fm rows per binary (ord-27 x5 -> NE seg 42,
ord-41 x15 -> NE seg 1) by rewriting each seat's ext16fix F3x fd52
EXTDEF subrecord into the fd50 SEGDEF-target form whose index datum is
the IN-MODULE zero-length provider SEGDEF (TASM-emitted from the edited
stems: `_FARDATA` in {H,U}048E843/{H,U}018748E, `_TEXT` in
{H,U}0000E8/{H,U}00E8A2D).  Manifest: ua2_sites.json (gen_ua2_sites.py,
the 176 live-regen law).  Render law = the 185 additive seat-ledword
law (no -1): tgtB = (word_seat + tb + disp) & 0xFFFF - the manifest
seats carry their LEDATA word (asserted against the live OBJ here) and
tb (the stub's MAP segment-table contribution base in the target
physical: _FARDATA -> 0, disp KEPT = iso + 1; _TEXT -> the _TEXT
physical length, disp REWRITTEN = (iso + 1 - tb) & 0xFFFF).

Mechanics mirror comp_fix.py exactly (the 168 restamper): parse_records
checksum-verified, LEDATA-aware FIXUPP walk (the rawfix3 2-byte index
law), unique (ledata_off, mpo) seat assignment across chunked FIXUPP
records, in-place end->start splice, LEDATA/EXTDEF byte-identity
invariants (budget 156 s5), omf_idx datum law, obj_gate re-parse
self-check, site-keyed idempotence (old-or-new bytes).

The 70 70 THREAD tail rides every rewritten subrecord (the 021 s3.1
walk-law pad: the obj_gate walker never consumes a P=0 disp, and a
following head byte with bit 7 set would desync it; TLINK consumes two
legal 1-B thread defs, render unchanged - rig-proven at the 436
comp_fix seats).

Usage (RUN43 host window, after c32fix, before the vintage gate):
    python3 decomp/skel43/gen_ua2_sites.py          # manifest regen (176)
    python3 decomp/skel43/ua2_fix.py --work "$WORK/SKEL43/OBJ" || exit 9
"""
import argparse, importlib.util, json, os, struct, sys
from collections import defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REC_LEDATA = (0xA0, 0xA2)
REC_FIXUPP = 0x9C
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


def _load_fpsidecar():
    spec = importlib.util.spec_from_file_location(
        "fp_sidecar", os.path.join(REPO, "src2", "skel43", "fp_sidecar.py"))
    fp = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(fp)
    return fp


FP = _load_fpsidecar()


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
    """LEDATA-aware subrecord walk - THE canonical fp_sidecar law (the
    003 sec 4 law: raw is the truth; the F-conditional frame law of the
    gcf.walk class desyncs on fd02 datum rows).  Yields (start, end,
    mpo, fd)."""
    for p0, _loc, fd, end, mpo in FP.walk_fixupps(body):
        yield p0, end, mpo, fd


def verify_iso(seats, iso_dir):
    """The render check (fixdiff semantics): per seat the REWRITTEN
    subrecord decodes to (stn=2, alg=0, add=0, tgtA, tgtB=disp-1) and
    must equal the iso row multiset per (side, ord) - and, when the MAP
    bases resolve the soff, equal the iso row AT THAT SOFF."""
    sys.path.insert(0, os.path.join(REPO, "src2", "tools"))
    import fixdiff
    ok = total = 0
    for side in ("H", "U"):
        path = os.path.join(iso_dir,
                            "HH16.EXE" if side == "H" else "UNLOCK.EXE")
        for ordn in (27, 41):
            T = fixdiff.load_ne(path, ordn)
            isom = {}
            for r in T["recs"]:
                if (r["stn"] == 2 and r["alg"] == 0 and not r["add"]
                        and r["t1"] == {27: 42, 41: 1}[ordn]):
                    isom.setdefault(r["t2"], 0)
                    isom[r["t2"]] += 1
            predm = defaultdict(int)
            soff_seen = {}
            for s in seats:
                if s["side"] != side or s["ord"] != ordn:
                    continue
                nb = bytes.fromhex(s["new_bytes"])
                # [b0][mpo][0x50][idx(1-2B)][disp lo][disp hi][70 70]
                assert nb[2] == 0x50
                tidx, q = _rd_idx(nb, 3)
                disp = struct.unpack_from("<H", nb, q)[0]
                # 185 additive seat-ledword law (no -1): the rendered
                # t2 = word_seat + tb + disp, with the manifest-carried
                # word (validated against the live OBJ in process()) and
                # tb (the stub's MAP segment-table contribution base in
                # the target physical).
                t2 = (s["word"] + s["tb"] + disp) & 0xFFFF
                predm[t2] += 1
                soff_seen.setdefault(t2, []).append(s["mpo"])
                total += 1
                if isom.get(t2, 0) >= predm[t2]:
                    ok += 1
            if any(predm[t2] > isom.get(t2, 0) for t2 in predm):
                bad = [t2 for t2 in predm if predm[t2] > isom.get(t2, 0)]
                raise Fail(f"{side} ord {ordn}: predicted targets exceed "
                           f"iso multiset at t2 {bad}")
    return ok, total


def process(path, seats, dry, verbose, rig_stub=False):
    """seats: list for ONE stem.  Returns (patched, skipped) counts."""
    stem = seats[0]["stem"]
    data = open(path, "rb").read()
    recs = parse_records(data, path)
    ledata_before = [bytes(b) for t, b in recs if t in REC_LEDATA]
    extdef_before = [bytes(b) for t, b in recs if t == REC_EXTDEF]
    # pass 1: index every FIXUPP record with its LEDATA context + walked
    # subrecords (chunked FIXUPP streams: a seat belongs to the record
    # that actually contains its mpo under the matching LEDATA context)
    fix_recs = []
    last = None
    last_body = None
    for ri, (t, body) in enumerate(recs):
        if t in REC_LEDATA:
            last = (body[0], struct.unpack_from("<H", body, 1)[0])
            last_body = body
        elif t == REC_FIXUPP:
            fix_recs.append((ri, last, last_body, list(walk_fixupp(body, path))))
    # pass 2: assign each seat to its unique containing record
    patch_at = {}
    patched = skipped = 0
    for s in seats:
        ctx = (s["seg"], s["ledata_off"])
        cands = [fr for fr in fix_recs
                 if fr[1] == ctx
                 and any(m == s["mpo"] for _a, _b, m, _f in fr[3])]
        if not cands:
            raise Fail(f"{path}: seat {s['side']}{s['ord']} (seg "
                       f"{s['seg']} loff {s['ledata_off']:#x} mpo "
                       f"{s['mpo']:#x}) not found in any FIXUPP record")
        if len(cands) > 1:
            raise Fail(f"{path}: seat {s['side']}{s['ord']} mpo "
                       f"{s['mpo']:#x} ambiguous across "
                       f"{len(cands)} FIXUPP records")
        ri, _ctx, lbody, spans = cands[0]
        start, end, mpo, fd = next(sp for sp in spans if sp[2] == s["mpo"])
        body = recs[ri][1]
        # 185 word law: the manifest's seat word must equal the live
        # OBJ's LEDATA image word at the seat (TLINK renders it
        # additively; a stale manifest word would mis-render).
        if lbody is None or 3 + mpo + 2 > len(lbody):
            raise Fail(f"{path}: seat {s['side']}{s['ord']} mpo "
                       f"{s['mpo']:#x}: LEDATA word unrenderable")
        word_live = struct.unpack_from("<H", lbody, 3 + mpo)[0]
        if word_live != s["word"]:
            raise Fail(f"{path}: seat {s['side']}{s['ord']} mpo "
                       f"{s['mpo']:#x}: live LEDATA word "
                       f"{word_live:#06x} != manifest word "
                       f"{s['word']:#06x} (stale manifest? re-run "
                       "gen_ua2_sites)")
        new = bytes.fromhex(s["new_bytes"])
        old = bytes.fromhex(s["old_bytes"])
        if body[start:start + len(new)] == new:
            skipped += 1                    # already restamped (idempotence)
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
                      f"{s['mpo']:#x} {s['route']} {s['old_bytes']} -> "
                      f"{s['new_bytes']}")
        out_recs[ri] = (recs[ri][0], bytes(b))
    # --- invariants ---
    ledata_after = [bytes(bb) for tt, bb in out_recs if tt in REC_LEDATA]
    if ledata_before != ledata_after:
        raise Fail(f"{stem}: LEDATA bytes changed (image law violated)")
    extdef_after = [bytes(bb) for tt, bb in out_recs if tt == REC_EXTDEF]
    if extdef_before != extdef_after:
        raise Fail(f"{stem}: EXTDEF records changed (budget 156 sec 5)")
    # datum law: the stubidx datum must equal omf_idx(stub idx) and the
    # stub SEGDEF must exist in the module with the manifest's name/class
    segdefs = {}
    for t, b in recs:
        if t in (0x98, 0x99):
            acbp = b[0]
            slen = struct.unpack_from("<H", b, 1)[0]
            p = 1
            if (acbp >> 5) == 0:
                p += 2
            p += 2
            ni, p = _rd_idx(b, p)
            ci, p = _rd_idx(b, p)
            segdefs[len(segdefs) + 1] = (ni, ci, slen)
    names = []
    for t, b in recs:
        if t == 0x96:
            p = 0
            while p < len(b):
                nl = b[p]
                names.append(b[p + 1:p + 1 + nl].decode("latin1"))
                p += 1 + nl
    for s in seats:
        ib = omf_idx(s["idx"])
        nb = bytes.fromhex(s["new_bytes"])
        if nb[3:3 + len(ib)] != ib:
            raise Fail(f"{stem}: stubidx datum {nb[3:3 + len(ib)].hex(' ')} "
                       f"!= omf_idx({s['idx']:#x}) (wave-2.5 law)")
        if s["idx"] > 0x3FFF:
            raise Fail(f"{stem}: stubidx {s['idx']:#x} exceeds 14 bits")
        sd = segdefs.get(s["idx"])
        if sd is None and not rig_stub:
            raise Fail(f"{stem}: stub SEGDEF idx {s['idx']} absent - "
                       "stage the provider-stub stems and re-run")
        if sd is not None:
            ni, ci, slen = sd
            nm = names[ni - 1] if ni - 1 < len(names) else f"?n{ni}"
            cl = names[ci - 1] if ci - 1 < len(names) else f"?c{ci}"
            if (nm, cl, slen) != (s["stub"]["name"], s["stub"]["class"], 0):
                raise Fail(f"{stem}: SEGDEF {s['idx']} = ({nm},{cl},{slen}) "
                           f"!= manifest stub {s['stub']}")
    if not dry:
        open(path, "wb").write(emit_records(out_recs))
    return patched, skipped


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ",
                    help="staged OBJ dir")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "ua2_sites.json"))
    ap.add_argument("--side", choices=("H", "U"), default=None,
                    help="restrict to one binary side's seats")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--verbose", action="store_true")
    ap.add_argument("--rig-stub", action="store_true",
                    help="rig-only: the staged OBJs predate the TASM run "
                         "that emits the provider stub; trust the "
                         "manifest's simulated stub idx (the production "
                         "stub-presence assert stays ON without this)")
    ap.add_argument("--no-verify-iso", action="store_true",
                    help="skip the iso render-law check (offline mode)")
    ap.add_argument("--iso-dir", default=os.path.join(REPO, "iso_extract"))
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    seats = man["seats"]
    if a.side:
        seats = [s for s in seats if s["side"] == a.side]
    by_stem = defaultdict(list)
    for s in seats:
        by_stem[s["stem"]].append(s)
    dup = {k: len(v) for k, v in by_stem.items()
           if len({(x["seg"], x["ledata_off"], x["mpo"]) for x in v})
           != len(v)}
    if dup:
        raise Fail(f"duplicate manifest seats: {sorted(dup)[:8]}")
    if not a.no_verify_iso:
        ok, total = verify_iso(seats, a.iso_dir)
        print(f"ua2_fix render check: {ok}/{total} predicted renders == "
              "iso (185 additive law: tgtB = word + tb + disp)")
        if ok != total:
            raise Fail("render check failed - refusing to restamp")
    tot_p = tot_s = 0
    for stem in sorted(by_stem):
        path = os.path.join(a.work, stem + ".OBJ")
        if not os.path.exists(path):
            print(f"{stem}: no staged OBJ, skipped", file=sys.stderr)
            continue
        p, s = process(path, by_stem[stem], a.dry_run, a.verbose,
                       rig_stub=a.rig_stub)
        tot_p += p
        tot_s += s
        if a.verbose:
            print(f"{stem}: patched {p} already-restamped {s}")
    mode = "dry-run" if a.dry_run else "restamped"
    print(f"ua2_fix {mode}: {tot_p} patched, {tot_s} already-restamped "
          f"(manifest {len(seats)} seats, {len(by_stem)} stems)")
    if tot_p + tot_s != len(seats):
        raise Fail(f"seat coverage {tot_p}+{tot_s} != {len(seats)} "
                   "(staged OBJ missing for some stems?)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
