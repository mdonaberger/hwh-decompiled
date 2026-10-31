#!/usr/bin/env python3
"""refile_order_sites.py - the order_sites.json re-file (v4, readout 028).

v4 LAW (residual close-out: 98 EQ / 4 MISMATCH / 6 FATAL -> 108/108 EQ):
  sites = EVERY measured post-chain OBJ seat (NO hi filter - the stamp
  sees seats the nominal tiling window misses; v3's `lo <= site < hi`
  dropped the TASM-tail seat sitting exactly AT the tiling hi: 0x55d /
  0x69f cell-rel = the four symmetric MISMATCH extras), ordered in the
  ISO-TABLE SEQUENCE law (descending runs, ascending blocks).  Additive
  seats (OBJ seats absent from the iso [lo,hi) table) value-merge into
  that sequence:
    - a seat inside a run's [min, head] range inserts AT THE DESCENDING
      SLOT of that run (the vendor emission law);
    - a seat in no run becomes a NEW SINGLE-SEAT RUN positioned by
      value between its neighbors (keeping run minima ascending).
  v3's linear `while additive[0] < soff` merge ejected seats ACROSS run
  boundaries -> new descents -> block minima not ascending -> the
  stamp's degenerate-chunk-bounds fail-stop (six FATALs: H/U0000447,
  H/U044786E, H/U0581BD9).  Post-merge the script asserts the FULL
  chunk-plan invariant per stem in cell-relative offsets - the exact
  law order_stamp.stamp() enforces (bounds [0, min_1..min_n, len(img)]
  strictly ascending, run head < next run minimum, every seat inside
  the cell image).  Never soften.

Additive spans come from the FIXUPP fd byte (census printed):
  fd54/fd56 -> 2 (TASM tail ext-call), fd02/fd10/fd46/fd52 -> 4.

Idempotence: output = pure function of (iso, objtree, identity
fields); a stem whose regenerated entry equals the stored entry
(order and spans included) is preserved verbatim; run twice =
byte-identical file.

Usage: python3 refile_order_sites.py --objtree /tmp/stampscan
       [--manifest decomp/skel43/order_sites.json]
       [--iso iso_extract] [--out decomp/skel43/order_sites.json]
"""
import json
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if REPO.endswith(("src2","decomp")):
    REPO = os.path.dirname(REPO)

SPAN = {0: 1, 2: 2, 3: 4, 4: 2, 5: 4, 6: 4}

# Additive-seat span law (readout 028): span from the FIXUPP fd byte.
# fd54/fd56 = TASM tail ext-call fixups (P set, no datum) -> 2;
# fd02/fd10 (segment/frame-absolute) / fd46 / fd52 -> 4.  Anything
# else falls back to 4 and is flagged in the census.
FD_SPAN = {0x54: 2, 0x56: 2, 0x02: 4, 0x10: 4, 0x46: 4, 0x52: 4}

RESIDUAL = {"H0000447", "U0000447", "H044786E", "U044786E",
            "H0581BD9", "U0581BD9", "H086EDCB", "U086EDCB",
            "H33519CF", "U33519CF"}


def iso_records(path, ordinal):
    """[(soff, span, f1, f2, t1, t2)] in TABLE order for the NE ordinal."""
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    segtab = ne + struct.unpack_from("<H", d, ne + 0x22)[0]
    shift = struct.unpack_from("<H", d, ne + 0x32)[0]
    ent = segtab + (ordinal - 1) * 8
    soff, slen, flags, mna = struct.unpack_from("<4H", d, ent)
    base = soff << shift
    cnt = struct.unpack_from("<H", d, base + slen)[0]
    out = []
    for i in range(cnt):
        f1, f2, s, t1, t2 = struct.unpack_from("<BBHHH", d, base + slen + 2 + i * 8)
        out.append((s, SPAN.get(f1 & 7, 4), f1, f2, t1, t2))
    return out


def seat_walk(path, lo):
    """Post-chain OBJ -> ({abs_soff: (span, fd)}, cell image length).
    VINTAGE LAW (order_stamp.stamp): fresh TASM LEDATA enums are
    cell-relative, re-stamped enums segment-absolute; normalize
    cur = enum - lo if enum >= lo else enum; site = lo + cur + mpo."""
    data = open(path, "rb").read()
    seats, cur, img_len = {}, None, 0
    for t, b in order_stamp.parse_records(data):
        if t == order_stamp.REC_LEDATA:
            off = struct.unpack_from("<H", b, 1)[0]
            img_len += len(b) - 3
            cur = off - lo if off >= lo else off
            continue
        if t != order_stamp.REC_FIXUPP or cur is None:
            continue
        for _q0, _q1, mpo, fd, _raw in order_stamp.walk_subrecords(b):
            site = lo + cur + mpo
            if site not in seats:
                seats[site] = (FD_SPAN.get(fd, 4), fd)
    return seats, img_len


def merge_runs(iso_soffs, additive):
    """THE v4 MERGE LAW.  iso_soffs: iso-table seats in table order
    (descending runs, ascending blocks).  additive: OBJ-only seats,
    ascending.  Returns the merged runs (list of descending lists)."""
    runs = []
    for s in iso_soffs:
        if runs and s < runs[-1][-1]:
            runs[-1].append(s)
        else:
            runs.append([s])
    for a in additive:
        for run in runs:
            if run[-1] <= a <= run[0]:
                # descending slot: after every element >= a
                i = 0
                while run[i] >= a:
                    i += 1
                run.insert(i, a)
                break
        else:
            # no containing run: single-seat run between neighbors
            k = 0
            while k < len(runs) and runs[k][0] < a:
                k += 1
            runs.insert(k, [a])
    return runs


def chunk_plan_asserts(stem, runs, img_len, lo):
    """The stamp's chunk-plan law, cell-relative (translation-exact
    mirror of order_stamp.stamp bounds/routing).  Returns mins/heads."""
    heads = [r[0] - lo for r in runs]
    mins = [r[-1] - lo for r in runs]
    bounds = [0] + mins[1:] + [img_len]
    for x, y in zip(bounds, bounds[1:]):
        if y <= x:
            raise SystemExit(
                f"{stem}: degenerate chunk bounds post-merge: mins="
                f"{[hex(x) for x in mins]} heads={[hex(x) for x in heads]} "
                f"img=0x{img_len:x}")
    for k in range(len(runs) - 1):
        if heads[k] >= mins[k + 1]:
            raise SystemExit(
                f"{stem}: run head 0x{heads[k]:x} overruns next run min "
                f"0x{mins[k + 1]:x} (chunk misroute)")
    for r in runs:
        for s in r:
            if s - lo >= img_len:
                raise SystemExit(
                    f"{stem}: seat 0x{s:x} beyond cell image "
                    f"0x{img_len:x} (unroutable)")
    return mins, heads


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "order_sites.json"))
    ap.add_argument("--iso", default=os.path.join(REPO, "iso_extract"))
    ap.add_argument("--objtree", default=None,
                    help="the post-chain staged OBJ tree (the measured "
                         "seat source; sites = iso [lo,hi) seats UNION "
                         "the OBJ subrecord seats per stem)")
    ap.add_argument("--out", default=None,
                    help="default: rewrite the manifest in place")
    a = ap.parse_args()
    man = json.load(open(a.manifest))
    if a.objtree:
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        global order_stamp
        import order_stamp
    iso = {"H": os.path.join(a.iso, "HH16.EXE"),
           "U": os.path.join(a.iso, "UNLOCK.EXE")}
    cache = {}
    changed = skipped = 0
    fd_count = {}
    for stem, e in sorted(man.items()):
        side = e["side"]
        seg = e["seg"]
        lo, hi = e["lo"], e["hi"]
        if not a.objtree:
            key = (side, seg)
            if key not in cache:
                cache[key] = iso_records(iso[side], seg)
            seq_list = [{"soff": r[0], "span": r[1]}
                        for r in cache[key] if lo <= r[0] < hi]
            new = {"side": side, "seg": seg, "lo": lo, "hi": hi,
                   "nsites": len(seq_list), "sites": seq_list}
            if e == new:
                skipped += 1
                continue
            man[stem] = new
            changed += 1
            continue
        key = (side, seg)
        if key not in cache:
            cache[key] = iso_records(iso[side], seg)
        recs = cache[key]
        objp = os.path.join(a.objtree, stem[:-4] + ".OBJ")
        if not os.path.exists(objp):
            print(f"refile: {stem}: no OBJ staged, entry preserved verbatim")
            skipped += 1
            continue
        seats, img_len = seat_walk(objp, lo)
        iso_seq = [(r[0], r[1]) for r in recs
                   if lo <= r[0] < hi and r[0] in seats]
        iso_set = {s for s, _ in iso_seq}
        additive = sorted(s for s in seats if s not in iso_set)
        beyond = [s for s in additive if s >= hi]
        for s in additive:
            fd = seats[s][1]
            fd_count[fd] = fd_count.get(fd, 0) + 1
        runs = merge_runs([s for s, _ in iso_seq], additive)
        mins, heads = chunk_plan_asserts(stem, runs, img_len, lo)
        seq_list = [{"soff": s, "span": seats[s][0]}
                    for run in runs for s in run]
        if beyond:
            print(f"refile: {stem}: beyond-tiling (TASM tail class): "
                  + ", ".join(f"0x{s:x} fd{seats[s][1]:02x} "
                              f"span{seats[s][0]}" for s in beyond))
        if stem[:-4] in RESIDUAL:
            print(f"refile: {stem}: runs={len(runs)} "
                  f"mins={[hex(x) for x in mins]} "
                  f"heads={[hex(x) for x in heads]} (cell-rel)")
        new = {"side": side, "seg": seg, "lo": lo, "hi": hi,
               "nsites": len(seq_list), "sites": seq_list}
        if e == new:
            skipped += 1  # already true (order + spans included): verbatim
            continue
        man[stem] = new
        changed += 1
    if a.objtree:
        print("refile: fd-span census (additive seats): "
              + ", ".join(f"fd{k:02x} span{FD_SPAN.get(k, 4)} x{v}"
                          for k, v in sorted(fd_count.items())))
    out = a.out or a.manifest
    blob = json.dumps(man, indent=1)
    if os.path.exists(out) and open(out).read() == blob:
        print("refile: idempotent (byte-identical rewrite)")
    json.dump(man, open(out, "w"), indent=1)
    print(f"refile: {changed} entries regenerated, {skipped} already "
          f"iso-true (preserved verbatim) -> {out}")


if __name__ == "__main__":
    main()
