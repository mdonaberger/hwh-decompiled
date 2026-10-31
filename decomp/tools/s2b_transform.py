#!/usr/bin/env python3
"""s2b transform — convert the S2B rows (st2 add=1 img `00 00`, ords
21/33 of MAIN16.DLL) to the probe-proven code-position SEG spellings
(ticket 002-s2bconv, org run 20261024-1000).

Evidence chain: probe s2b boot-1 TASM-assembled every spelling; boot-3
ruled EMITTABLE (exit 0) — `MOV WORD PTR ES:[BX+d], SEG name` renders
`26 c7 47 d 00 00` + base16 fd56 extidx -> NE `02 04` alg0 add=1
t2=off(name) img `00 00` KEPT; `PUSH SEG name` renders `68 00 00` the
same way. The base16-from-CODE-position law (session-39) is the form
guard: this tool asserts every site is an instruction immediate (store
`26 c7 47 d` prefix / push `68` prefix) — a data-position site aborts.

Per row (from iso_rows.json: f1==2, add==1, ord 21/33):
  1. shape check against iso_extract/MAIN16.DLL (33 stores / 4 pushes),
  2. consumer cell = owner of the site offset; provider cell = owner of
     the (t1,t2) target; provider public minted offset-pinned as
     `@Op<seg>_<off:04x>$qnv` (the landed-EMITTED hub law),
  3. the 2-byte site's DB bytes are DB-split and replaced by the
     spelling op line; same-cell providers are referenced directly
     (no EXTRN — TASM forbids EXTRN of an in-module label; the
     SEGDEF-target base16 flavor is law-generalized from the position
     law, extidx+grpdef boot-proven, flagged for the next boot's NE
     census), cross-cell providers get a sorted EXTRN line,
  4. provider cells gain the label + PUBLIC (offset-pinned) + a MINTS
     header block.

Edit discipline (st3_transform contract): row-preserving — only DB
rows containing a converted site or a mint-label insertion point are
split; marker comments redistribute by site offset (the converted
row's own park marker is superseded by the op's EMITTED comment);
everything else passes through verbatim. The tool re-parses each
candidate (via st3_census.parse_cell, which knows the two spellings)
and asserts the cell image is byte-identical before writing. Gates are
obj_gate.py --asm per touched cell (run separately), pad_check 48/0,
and the next boot's NE census (+37 additive: 24 ord-21 + 13 ord-33).
"""
import json
import os
import re
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from st3_census import parse_cell  # noqa: E402
from fixdiff import load_ne  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.dirname(
    os.path.abspath(__file__))))
SKEL = os.path.join(REPO, "decomp/skel27")
ISO = os.path.join(REPO, "iso_extract/MAIN16.DLL")
ROWS_JSON = os.path.join(REPO, ".omc/org/20261024-0800/scratch/iso_rows.json")
TICKET = "002-s2bconv"

MINT_TAG = re.compile(r"^; MINTS\s")
OPNAME = "@Op{ord}_{off:04x}$qnv"
BYTE_KINDS = {"db", "call", "dd", "dw", "movseg", "pushseg"}


def cell_table():
    """ord -> sorted [(start, stem)] from skel27 O<ord>_<off>.ASM names."""
    tab = {}
    for fn in os.listdir(SKEL):
        m = re.match(r"O(\d+)_([0-9A-Fa-f]+)\.ASM$", fn)
        if m:
            tab.setdefault(int(m.group(1)), []).append(
                (int(m.group(2), 16), fn[:-4]))
    for o in tab:
        tab[o].sort()
    return tab


def cell_of(tab, ordn, off):
    lo, stem = 0, None
    for start, s in tab.get(ordn, []):
        if start <= off:
            lo, stem = start, s
        else:
            break
    if stem is None:
        raise SystemExit(f"no cell owns ord {ordn} offset 0x{off:04x}")
    return stem, lo


def cell_span(tab, ordn, seglen, stem):
    starts = [s for s, _ in tab[ordn]]
    i = starts.index(int(stem.split("_")[1], 16))
    lo = starts[i]
    hi = starts[i + 1] if i + 1 < len(starts) else seglen
    return lo, hi


def load_rows():
    rows = []
    for r in json.load(open(ROWS_JSON)):
        if r["f1"] == 2 and r["add"] == 1 and r["ord"] in (21, 33):
            t1s, t2s = r["tgt"].split(":")
            rows.append({"ord": r["ord"], "idx": r["idx"],
                         "soff": r["soff"], "t1": int(t1s),
                         "t2": int(t2s, 16)})
    rows.sort(key=lambda r: (r["ord"], r["soff"]))
    return rows


def shape_of(seg, soff):
    """-> (kind, op_start, disp) or None. op span = [op_start, soff+2)."""
    if seg[soff - 4:soff - 1] == b"\x26\xc7\x47":
        return ("store", soff - 4, seg[soff - 1])
    if seg[soff - 1] == 0x68:
        return ("push", soff - 1, None)
    return None


def fmt_db(data):
    return ", ".join(f"0{b:02x}h" for b in data)


def rebuild_cell(stem, cell_lo, cell_hi, lines, c, ops, labels_ins):
    """Splice op spans + label insertions into the cell's line list.

    ops: {abs_opstart: (kind, op_end, disp, name, site, t1, t2)}
    labels_ins: {rel_off: name} — each label is placed EXACTLY once,
    immediately before the first byte-producing row at its offset (or
    mid-DB-row via the event walk). Returns new lines (no newlines)."""
    img = c["img"]
    # markers by explicit soff (normalized to cell-relative); row-anchored
    # (soff None) keep their row
    mk_by_soff = {}
    rowless = {}  # original lineno -> [markers with soff None]
    for m in c["markers"]:
        if m[4] is not None:
            mk_by_soff.setdefault(m[4] - cell_lo, []).append(m)
        else:
            rowless.setdefault(m[6], []).append(m)
    # original row span -> raw text (for row-anchored markers)
    row_txt = {r[0]: lines[r[0] - 1].rstrip("\n") for r in c["rows"]}
    ccol = 0
    for r in c["rows"]:
        if r[1] == "db" and ";" in row_txt[r[0]]:
            ccol = max(ccol, row_txt[r[0]].index(";"))
    ccol = ccol if ccol >= 40 else 62

    out = []

    def emit_db(a, b, marks):
        data = img[a:b]
        body = f"        DB {fmt_db(data)}".rstrip()
        body = body.ljust(ccol) + f"; 0x{cell_lo + a:04x}"
        if marks:
            body += " | " + "; ".join(m[9] for m in marks)
        out.append(body)

    def emit_op(a, kind, op_end, disp, name, site, t1, t2):
        if kind == "store":
            dtok = f"{disp}" if disp < 10 else f"{disp:x}h"
            op = f"MOV    WORD PTR ES:[BX+{dtok}], SEG {name}"
        else:
            op = f"PUSH   SEG {name}"
        cmt = f"; 0x{cell_lo + a:04x} st2@ ({t1},0x{t2:x}) EMITTED"
        out.append(f"        {op}".ljust(ccol) + cmt)

    def emit_label(name):
        out.append(f"{name}:")

    pending = dict(labels_ins)  # rel_off -> name, placed exactly once

    # walk parse_cell rows (in source order); events sorted by offset
    events = {}
    for a, spec in ops.items():
        events.setdefault(a, []).append(("op", spec))
    for a, name in labels_ins.items():
        events.setdefault(a, []).append(("label", name))
    run = []  # consecutive DB rows [(a, b, lineno)]

    def flush_run():
        if not run:
            return
        pos = run[0][0]
        # contiguity
        for a, b, _ln in run:
            assert a == pos, f"{stem}: DB row gap at 0x{a:04x}"
            pos = b
        for a, b, ln in run:
            evs = sorted(
                [(p, it) for p, its in events.items()
                 for it in its if a <= p < b],
                key=lambda x: x[0])
            if not evs:
                out.append(row_txt[ln])
                continue
            if ln in rowless:
                raise SystemExit(f"{stem}: split row {ln} carries a "
                                 "row-anchored (soff-less) marker — "
                                 "redistribution undefined")
            cur = a
            for p, it in evs:
                if p > cur:
                    seg_marks = [m for s, ms in mk_by_soff.items()
                                 if cur <= s < p for m in ms]
                    emit_db(cur, p, seg_marks)
                elif p < cur:
                    raise SystemExit(f"{stem}: overlapping events at "
                                     f"0x{p:04x}")
                if it[0] == "label":
                    emit_label(it[1])
                    pending.pop(p, None)
                else:
                    kind, op_end, disp, name, site, t1, t2 = it[1]
                    # exactly one marker inside the op span: the row's
                    # own park marker at the site (superseded)
                    inside = [m for s, ms in mk_by_soff.items()
                              if p <= s < op_end for m in ms]
                    for m in inside:
                        if not (m[0] == "st2" and m[4] - cell_lo == site
                                and m[5] == "park"):
                            raise SystemExit(
                                f"{stem}: unexpected marker inside op "
                                f"span at 0x{m[4]:04x}: {m[9]}")
                    emit_op(p, kind, op_end, disp, name, site, t1, t2)
                cur = op_end if it[0] == "op" else p
            if cur < b:
                seg_marks = [m for s, ms in mk_by_soff.items()
                             if cur <= s < b for m in ms]
                emit_db(cur, b, seg_marks)
        run.clear()

    for r in c["rows"]:
        ln, kind, payload, off = r
        if kind == "db":
            data = payload[0]
            run.append((off, off + len(data), ln))
            continue
        flush_run()
        raw = row_txt[ln]
        # a label landing at a byte-producing row goes here (directive
        # rows produce no bytes and must never trigger — a cell-start
        # mint would otherwise land outside the SEGMENT body)
        if kind in BYTE_KINDS and off in pending:
            emit_label(pending.pop(off))
        out.append(raw)
    flush_run()
    if pending:
        bad = ", ".join(f"{n}@0x{o:04x}" for o, n in pending.items())
        raise SystemExit(f"{stem}: labels with no byte row: {bad}")
    # label at end-of-image would be a zero-length mint: reject
    for a in labels_ins:
        if a >= len(img):
            raise SystemExit(f"{stem}: label offset 0x{a:04x} at/past "
                             "cell end")
    if not ops and not labels_ins:
        return None
    return out


def add_extrns(out_lines, new_names):
    """Insert sorted EXTRN name:FAR lines into the existing EXTRN block."""
    if not new_names:
        return out_lines
    exre = re.compile(r"^        EXTRN\s+([@$?\w]+):(\w+)\s*$")
    idxs = [i for i, l in enumerate(out_lines) if exre.match(l)]
    if not idxs:
        raise SystemExit("no EXTRN block found")
    first, last = idxs[0], idxs[-1]
    ins = sorted(new_names)
    for nm in reversed(ins):
        at = None
        for i in idxs:
            m = exre.match(out_lines[i])
            if m and m.group(1) > nm:
                at = i
                break
        if at is None:
            at = last + 1
        out_lines.insert(at, f"        EXTRN   {nm}:FAR")
        idxs = [i for i, l in enumerate(out_lines) if exre.match(l)]
        first, last = idxs[0], idxs[-1]
    return out_lines


def add_publics(out_lines, mints):
    """Merge mints into a sorted PUBLIC block (one or more wrapped
    lines) replacing any existing PUBLIC lines; with none existing, the
    block is inserted after the ASSUME line."""
    pubre = re.compile(r"^        PUBLIC\s+(.*)$")
    names = []
    for l in out_lines:
        m = pubre.match(l)
        if m:
            names += [x.strip() for x in m.group(1).split(",") if x.strip()]
    names = sorted(set(names) | set(mints))
    block = wrap_public(names)
    out2, placed = [], False
    for l in out_lines:
        if pubre.match(l):
            if not placed:
                out2 += block
                placed = True
            continue
        out2.append(l)
    if not placed:
        out3 = []
        for l in out2:
            out3.append(l)
            if re.match(r"^        ASSUME\s", l):
                out3.append("")
                out3 += block
                placed = True
        out2 = out3
    if not placed:
        raise SystemExit("no ASSUME anchor for PUBLIC block")
    return out2


def wrap_public(names, col=120):
    """Sorted comma lists, one `PUBLIC` directive per line, wrapped so no
    line ever carries a trailing comma (TASM continuation semantics are
    not used) and every line parses standalone in obj_gate's gate."""
    lines = []
    cur = "        PUBLIC  "
    for i, nm in enumerate(names):
        sfx = ", " if i < len(names) - 1 else ""
        if len(cur) + len(nm) + 1 > col and cur.strip() != "PUBLIC":
            lines.append(cur.rstrip())
            cur = "        PUBLIC  "
        cur += nm + sfx
    lines.append(cur.rstrip())
    return lines


def add_mints_block(out_lines, mints):
    """Insert a MINTS header comment block before the .286 line."""
    blk = [f"; MINTS {TICKET} (fn=0, data={len(mints)}, record-demand "
           f"asserted; probe s2b boot-3 EMITTABLE):"]
    items = [f"{n}@0x{o:04x}" for n, o in mints]
    cur = ";   "
    for i, it in enumerate(items):
        tok = it + (", " if i < len(items) - 1 else "")
        if len(cur) + len(tok) > 78:
            blk.append(cur.rstrip())
            cur = ";   "
        cur += tok
    if cur.strip():
        blk.append(cur.rstrip())
    out2 = []
    for l in out_lines:
        if re.match(r"^\s*\.286\s*$", l):
            while out2 and out2[-1] == "":
                out2.pop()
            out2 += blk
            out2.append("")
        out2.append(l)
    return out2


def verify(stem, path_new, cell_lo, old_c, ops, labels_ins, extrn_add,
           pub_names):
    """Re-parse the candidate and assert every law before cutover."""
    new_c = parse_cell(path_new)
    if new_c["desync_at"] is not None:
        raise SystemExit(f"{stem}: candidate desyncs at parse line "
                         f"{new_c['desync_at'][0]}")
    if any(re.match(r"^\s*PUBLIC\s*$", l)
           for l in open(path_new, encoding="latin1")):
        raise SystemExit(f"{stem}: empty PUBLIC line")
    old_c_img = old_c["img"]
    if new_c["img"] != old_c_img:
        for i, (x, y) in enumerate(zip(old_c_img, new_c["img"])):
            if x != y:
                raise SystemExit(f"{stem}: IMAGE DRIFT at 0x{cell_lo + i:04x}"
                                 f" ({x:02x}->{y:02x})")
        raise SystemExit(f"{stem}: image length {len(old_c_img)} -> "
                         f"{len(new_c['img'])}")
    for a, (kind, op_end, disp, name, site, t1, t2) in ops.items():
        rel = a
        if kind == "store":
            if new_c["img"][rel:rel + 6] != \
                    bytes([0x26, 0xC7, 0x47, disp, 0, 0]):
                raise SystemExit(f"{stem}: store bytes wrong at 0x{a:04x}")
        elif kind == "push":
            if new_c["img"][rel:rel + 3] != b"\x68\x00\x00":
                raise SystemExit(f"{stem}: push bytes wrong at 0x{a:04x}")
        else:
            raise SystemExit(f"{stem}: unknown op kind {kind}")
        mk = [m for m in new_c["markers"]
              if m[0] == "st2" and m[5] == "emitted"
              and m[1] == "internal" and m[2] == t1 and m[3] == t2
              and m[4] == cell_lo + site]
        if len(mk) != 1:
            raise SystemExit(f"{stem}: emitted marker not re-derived for "
                             f"site 0x{cell_lo + site:04x} ({len(mk)})")
    for a, nm in labels_ins.items():
        got = new_c["labels"].get(nm, "MISSING")
        if got != a:
            raise SystemExit(f"{stem}: label {nm} at {got} != 0x{a:04x}")
    # the label LINES must sit inside the SEGMENT..ENDS body
    txt_lines = open(path_new, encoding="latin1").read().splitlines()
    seg_at = next(i for i, l in enumerate(txt_lines)
                  if re.match(r"^\s*\w+\s+SEGMENT\b", l))
    ends_at = next(i for i, l in enumerate(txt_lines)
                   if re.match(r"^\s*\w+\s+ENDS\s*$", l))
    for nm in labels_ins.values():
        at = next((i for i, l in enumerate(txt_lines)
                   if l.split(";")[0].strip() == f"{nm}:"), None)
        if at is None or not (seg_at < at < ends_at):
            raise SystemExit(f"{stem}: label line {nm}: outside the "
                             f"SEGMENT body (line {at})")
    for nm in pub_names:
        if nm not in new_c["publics"]:
            raise SystemExit(f"{stem}: PUBLIC {nm} missing")
    for nm in extrn_add:
        if nm not in new_c["extrns"]:
            raise SystemExit(f"{stem}: EXTRN {nm} missing")
    # park markers for converted sites must be gone
    for a, (kind, op_end, disp, name, site, t1, t2) in ops.items():
        for m in new_c["markers"]:
            if m[4] == cell_lo + site and m[5] == "park":
                raise SystemExit(f"{stem}: park marker survived at "
                                 f"0x{cell_lo + site:04x}")
    # marker completeness: every pre-edit explicit-soff marker must
    # survive verbatim, except the converted sites' own park markers
    pre = {(m[4], m[9]) for m in old_c["markers"] if m[4] is not None}
    post = {(m[4], m[9]) for m in new_c["markers"] if m[4] is not None}
    superseded = set()
    for (kind, op_end, disp, name, site, t1, t2) in ops.values():
        for m in old_c["markers"]:
            if (m[0] == "st2" and m[5] == "park" and m[1] == "internal"
                    and m[2] == t1 and m[3] == t2
                    and m[4] == cell_lo + site):
                superseded.add((m[4], m[9]))
    lost = pre - post - superseded
    if lost:
        raise SystemExit(f"{stem}: markers lost in split: "
                         + "; ".join(sorted(s for _, s in lost)))


def main():
    import glob
    tab = cell_table()
    rows = load_rows()
    ne = {o: load_ne(ISO, o) for o in (8, 21, 32, 33)}
    cellplans = {}

    def plan_for(stem):
        return cellplans.setdefault(stem, {"ops": {}, "labels": {},
                                           "extrn": set(), "mints": []})

    for r in rows:
        seg = ne[r["ord"]]["seg"]
        sh = shape_of(seg, r["soff"])
        if sh is None:
            raise SystemExit(
                f"row ord{r['ord']} idx{r['idx']}: site 0x{r['soff']:04x} "
                f"is not a code-position SEG immediate (bytes "
                f"{seg[r['soff']-4:r['soff']+2].hex(' ')}) — "
                "base16-from-CODE law violation")
        kind, op_start, disp = sh
        if seg[r["soff"]:r["soff"] + 2] != b"\x00\x00":
            raise SystemExit(f"row ord{r['ord']} idx{r['idx']}: site img "
                             f"{seg[r['soff']:r['soff']+2].hex(' ')} "
                             "!= 00 00")
        cstem, clo = cell_of(tab, r["ord"], r["soff"])
        pstem, plo = cell_of(tab, r["t1"], r["t2"])
        name = OPNAME.format(ord=r["t1"], off=r["t2"])
        same = pstem == cstem
        cp = plan_for(cstem)
        cp["ops"][op_start - clo] = (kind, r["soff"] + 2 - clo, disp, name,
                                     r["soff"] - clo, r["t1"], r["t2"])
        pp = plan_for(pstem)
        if r["t2"] - plo in pp["labels"] \
                and pp["labels"][r["t2"] - plo] != name:
            raise SystemExit("two names at one mint offset")
        pp["labels"][r["t2"] - plo] = name
        if name not in [n for n, _ in pp["mints"]]:
            pp["mints"].append((name, r["t2"]))
        if not same:
            cp["extrn"].add(name)
        print(f"plan ord{r['ord']} idx{r['idx']:3d} site 0x{r['soff']:04x} "
              f"{kind:5s} -> {pstem} {name}{' (same-cell)' if same else ''}")
    # cross-check the mint names are fresh across ALL of skel27
    newnames = {nm for cp in cellplans.values() for nm, _ in cp["mints"]}
    for pth in sorted(glob.glob(os.path.join(SKEL, "*.ASM"))):
        for nm in parse_cell(pth)["publics"]:
            if nm in newnames:
                raise SystemExit(f"{pth}: {nm} already public")
    n_consumer = sum(1 for cp in cellplans.values() if cp["ops"])
    print(f"\n{len(rows)} rows planned; {n_consumer} consumer cells, "
          f"{len(cellplans)} touched cells, "
          f"{len(newnames)} mint publics")

    written = []  # (ordn, spec, stem, nops, nlabels, extrn, mints)
    for stem, cp in sorted(cellplans.items()):
        path = os.path.join(SKEL, stem + ".ASM")
        head = open(path, encoding="latin1").read(400)
        m = re.search(r"cell\s*\[0x([0-9a-f]+),0x([0-9a-f]+)\)", head, re.I)
        if not m:
            raise SystemExit(f"{stem}: no cell span in header")
        lo, hi = int(m.group(1), 16), int(m.group(2), 16)
        ordn = int(re.search(r"ord-(\d+)", head).group(1))
        c = parse_cell(path)
        if len(c["img"]) != hi - lo:
            raise SystemExit(f"{stem}: header span {hi - lo} != image "
                             f"{len(c['img'])}")
        lines = open(path, encoding="latin1").read().splitlines()
        for off, nm in cp["labels"].items():
            if nm in c["labels"]:
                raise SystemExit(f"{stem}: label {nm} already exists")
        new = rebuild_cell(stem, lo, hi, lines, c, cp["ops"], cp["labels"])
        assert new is not None, stem
        new = add_extrns(new, sorted(cp["extrn"]))
        pub_here = sorted(nm for nm, _ in cp["mints"])
        if pub_here:
            new = add_publics(new, pub_here)
            new = add_mints_block(new, sorted(cp["mints"],
                                              key=lambda x: x[1]))
        assert max(len(l) for l in new) <= 250, f"{stem}: line >250"
        assert all(ord(ch) < 128 for l in new for ch in l), \
            f"{stem}: non-ASCII line"
        tmp = tempfile.NamedTemporaryFile("w", suffix=".ASM", delete=False,
                                          encoding="latin1", dir="/tmp")
        tmp.write("\n".join(new) + "\n")
        tmp.close()
        verify(stem, tmp.name, lo, c, cp["ops"], cp["labels"],
               cp["extrn"], pub_here)
        os.replace(tmp.name, path)
        written.append((ordn, f"{stem}.ASM={lo:#06x}-{hi:#06x}", stem,
                        len(cp["ops"]), len(cp["labels"]),
                        sorted(cp["extrn"]), cp["mints"]))
        print(f"WROTE {stem}.ASM: {len(cp['ops'])} ops, "
              f"{len(cp['labels'])} mints, extrn +{len(cp['extrn'])}, "
              f"publics {pub_here}")
    print("\nGATE COMMANDS (obj_gate.py --asm, per touched ord):")
    byord = {}
    for ordn, spec, *_ in written:
        byord.setdefault(ordn, []).append(spec)
    for ordn in sorted(byord):
        specs = " ".join(f"--asm decomp/skel27/{s}"
                         for s in sorted(byord[ordn]))
        print(f"python3 decomp/skel27/obj_gate.py --target "
              f"iso_extract/MAIN16.DLL --ordinal {ordn} {specs}")


if __name__ == "__main__":
    main()
