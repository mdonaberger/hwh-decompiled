#!/usr/bin/env python3
"""st3 transform — convert zero-mint st3 park rows in the wired wave cells
to call/DD FAR PTR ops (lane St3Scale, ticket 004-st3-scale).

Row-preserving edit: untouched lines pass through verbatim; only DB rows
containing a converted site are split, with their marker comments
redistributed by site offset. Equal-length ops guarantee image identity;
the script re-parses the result and asserts the cell image is
byte-identical before writing.

Self-segment exclusion law (007-foldpark, boot-proven 2026-10-24):
a converted call-operand slot whose fixup target resolves into the SAME
physical segment as the call site makes TLINK rewrite the site and drop
the record — far-call form `9a ff ff 00 00` folds to `90 0e e8 <rel16>`
(recprobe A2/A3) and near-call operand form `e8 .. <slot>` rewrites to
`90 90 e9 <rel16>` (recprobe A7) — the L8 law. The session-36 boot
regressed 66 such sites (segs 9/13/19/49 + 62 clusters in seg 53) because
the census classified rows by target-TUPLE ord, while kit publics minted
or twinned into SEG53C carriers (EXT27AV/EXT27AM) physically resolve into
the consumer's own segment. This tool therefore re-derives, per row, the
provider public's physical segment from the defining cell's declared
SEGMENT name and REFUSES to convert (stays parked, printed) when it equals
the consumer cell's segment. Genuine data DD slots are exempt: self-seg
and cross-seg data pointers are both probe-proven byte-true (recprobe
ord2/ord5) and the session-36 boot confirmed every same-seg DD conversion
byte-true. Import-tuple rows (modref targets) are exempt (never
same-segment). A provider defined in several segments counts as
same-segment if ANY definition matches (the EXT27A/EXT27AV twin pairs).

Input contract: ST3_CLASSIFY (default /private/tmp/st3/classify.json)
with the census's convert/import row lists.
"""
import glob
import json
import os
import re
import sys

from st3_census import parse_cell, R_MARK  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.dirname(
    os.path.abspath(__file__))))
SKEL = os.path.join(REPO, "decomp/skel27")

# rows parked in-session by the self-seg law (print + counter for gates)
LAW_PARKED = []


def fmt_bytes(data, width):
    toks = [f"0{b:02x}h" for b in data]
    return [", ".join(toks[i:i + width]) for i in range(0, len(toks), width)]


def segname_ord(segname):
    """Physical NE segment ordinal for a declared SEGMENT name (link-A
    law, same mapping as the census's segname_to_ord plus _INIT_)."""
    if not segname:
        return None
    s = segname.upper()
    m = re.match(r"^SEG(\d+)", s)
    if m:
        return int(m.group(1))
    if s == "_TEXT":
        return 1
    if s in ("_DATA", "FAR_DATA") or s.startswith("DG") \
            or s.startswith("_INIT"):
        return 57
    return None


def cell_ord(path, c):
    """Consumer/provider cell's physical segment: declared SEGMENT name
    first (header prose like 'ord-1 is FULLY tiled' is not evidence),
    then the header's 'ord-N cell' token."""
    for sn in c["segnames"]:
        o = segname_ord(sn)
        if o is not None:
            return o
    m = re.search(r"ord-(\d+)\s+cell",
                  open(path, encoding="latin1").read(400))
    return int(m.group(1)) if m else None


_PROVIDER_SEGS = None


def provider_segs():
    """public name -> set of physical segment ords over every cell that
    defines it (scanned once). Conservative: a public defined in more than
    one segment counts for ALL of them (the EXT27A/EXT27AV twins)."""
    global _PROVIDER_SEGS
    if _PROVIDER_SEGS is None:
        m = {}
        for p in sorted(glob.glob(os.path.join(SKEL, "*.ASM"))):
            c = parse_cell(p)
            o = cell_ord(p, c)
            if o is None:
                continue
            for pub in c["publics"]:
                m.setdefault(pub, set()).add(o)
        _PROVIDER_SEGS = m
    return _PROVIDER_SEGS


def call_slot_kind(c, rel):
    """Classify the 4-byte slot at cell-relative `rel` from the
    PRE-conversion image. A `CALL FAR PTR` conversion's slot starts after
    a 0x9a opcode. A near-call operand slot starts after 0xe8 — including
    the e8/ea split form where the original displacement low byte (0xea)
    sits between opcode and slot. Anything else is a data pointer slot
    (self-seg probe-proven byte-true; recprobe ord2/ord5)."""
    if rel - 1 < 0:
        return "data"
    prev = c["img"][rel - 1]
    if prev == 0x9A:
        return "far9a"
    if prev == 0xE8 or (prev == 0xEA and rel >= 2
                        and c["img"][rel - 2] == 0xE8):
        return "nearcall"
    return "data"


def law_filter(key, path, c, cell_lo, conv_rows):
    """Drop (park) every call-operand-slot row whose provider public
    resolves into the consumer cell's own physical segment."""
    own_seg = cell_ord(path, c)
    if own_seg is None:
        print(f"ABORT {key}: consumer cell segment unresolved")
        return None
    psegs = provider_segs()
    kept = []
    for soff, form, tup, prov in conv_rows:
        if tup[0] == "imp":
            kept.append((soff, form, tup, prov))
            continue
        kind = "far9a" if form == "call" else call_slot_kind(c, soff - cell_lo)
        if kind == "data":
            kept.append((soff, form, tup, prov))
            continue
        tgts = psegs.get(prov)
        if tgts and own_seg in tgts:
            print(f"PARK self-seg {key} 0x{soff:04x} {kind} {prov} "
                  f"(provider segs {sorted(tgts)} include consumer seg "
                  f"{own_seg}; TLINK same-segment fold law L8)")
            LAW_PARKED.append((key, soff, kind, prov))
            continue
        if not tgts:
            print(f"ABORT {key}: call-slot provider {prov} @0x{soff:04x} "
                  f"not defined in any skel27 cell")
            return None
        kept.append((soff, form, tup, prov))
    return kept


def transform_cell(key, conv_rows, lines, c, write_it):
    path = os.path.join(SKEL, key + ".ASM")
    mspan = re.search(r"cell\s*\[0x([0-9a-f]+),0x([0-9a-f]+)\)",
                      open(path, encoding="latin1").read(400), re.I)
    if not mspan:
        print(f"ABORT {key}: no cell span in header")
        return None
    cell_lo = int(mspan.group(1), 16)
    # 007-foldpark: enforce the self-seg exclusion before anything splices
    conv_rows = law_filter(key, path, c, cell_lo, conv_rows)
    if conv_rows is None:
        return None
    # work cell-relative; print segment-absolute
    sites = {}
    for soff, form, tup, prov in conv_rows:
        sites[soff - cell_lo] = (form, tup, prov, soff)
    own_pubs = set(c["publics"])
    have = set(c["extrns"])
    incell = set()
    for soff, form, tup, prov in conv_rows:
        if prov in own_pubs:
            if form != "dd":
                print(f"ABORT {key}: same-cell provider {prov} on a call "
                      f"form @0x{soff:04x}")
                return None
            incell.add(prov)  # DD FAR PTR <in-cell label>: no EXTRN
    new_extrns = sorted({r[3] for r in conv_rows} - have - incell)

    # marker raw text by (row span, soff)
    marks_by_row = {}
    for m in c["markers"]:
        marks_by_row.setdefault((m[6], m[7]), []).append(m)

    # detect the cell's DB chunk width from existing DB lines
    widths = {}
    for ln, kind, payload, off in c["rows"]:
        if kind == "db":
            widths[len(payload[0])] = widths.get(len(payload[0]), 0) + 1
    width = max(widths, key=widths.get) if widths else 14
    # comment column from an existing commented row
    ccol = 0
    for ln, kind, payload, off in c["rows"]:
        if kind == "db":
            raw = lines[ln - 1]
            if ";" in raw:
                ccol = max(ccol, raw.index(";"))
    ccol = ccol if ccol >= 40 else 62

    out = []

    def emit_run(run):
        lo = run[0][3]
        # 004-st3-mint fix: run[-1][1] is the kind string "db" (len('d')==1),
        # which silently dropped every op living in a run's LAST row -- the
        # O36_0000 @0x7cc / O41_140F @0x15d3 tail-edge no-op class. The
        # payload data tuple lives at run[-1][2][0].
        hi = run[-1][3] + len(run[-1][2][0])
        stream = bytearray()
        for ln, kind, payload, off in run:
            assert off == len(stream) + lo, f"{key}: row gap at {off:#x}"
            stream += bytes(payload[0])
        ops_here = sorted(
            s for s in sites
            if lo <= (s - 1 if sites[s][0] == "call" else s) < hi)
        if not ops_here:
            for ln, kind, payload, off in run:
                out.append(lines[ln - 1].rstrip("\n"))
            return
        # splice op spans into the run stream (run-relative positions)
        pieces = []  # ("db", rstart, bytes) | ("op", rstart, (form,tup,prov))
        pos = 0
        for s in sorted(ops_here):
            s_rel = s - lo
            form, tup, prov, sabs = sites[s]
            op_start = s_rel - 1 if form == "call" else s_rel
            op_len = 5 if form == "call" else 4
            if op_start < pos:
                continue
            if op_start > pos:
                pieces.append(("db", pos, bytes(stream[pos:op_start])))
            pieces.append(("op", op_start, (form, tup, prov)))
            pos = op_start + op_len
        if pos < len(stream):
            pieces.append(("db", pos, bytes(stream[pos:])))
        # run-level markers by cell-relative soff (None -> row-anchored)
        run_marks = []
        for ln, kind, payload, off in run:
            for m in marks_by_row.get((off, off + len(payload[0])), []):
                msoff = m[4]
                if msoff is not None:
                    msoff = msoff - cell_lo
                run_marks.append(m[:4] + (msoff,) + m[5:])
        emitted_abs = {s + cell_lo for s in ops_here}
        for skind, rstart, payload2 in pieces:
            if skind == "op":
                form, tup, prov = payload2
                op = (f"CALL   FAR PTR {prov}" if form == "call"
                      else f"DD     FAR PTR {prov}")
                if tup[0] == "imp":
                    cmt = (f"; 0x{cell_lo + lo + rstart:04x} st3@ import "
                           f"mr{mridx(tup[1])} ord{tup[2]} EMITTED "
                           f"({tup[1]}!{tup[2]}={prov} via IMPORT.LIB)")
                else:
                    cmt = (f"; 0x{cell_lo + lo + rstart:04x} st3@ "
                           f"({tup[0]},0x{tup[1]:x}) EMITTED")
                out.append(f"        {op}".ljust(ccol - 1) + cmt)
                continue
            dbytes = payload2
            for i, chunk in enumerate(fmt_bytes(dbytes, width)):
                addr = lo + rstart + i * width  # cell-relative
                cm = []
                for m in run_marks:
                    msoff = m[4]
                    if msoff is None:
                        continue  # handled below
                    if addr <= msoff < addr + width and \
                            (msoff + cell_lo) not in emitted_abs:
                        cm.append(m[9])
                body = f"        DB {chunk}".rstrip()
                body = body.ljust(ccol - 1) + f"; 0x{cell_lo + addr:04x}"
                if cm:
                    body += " | " + "; ".join(cm)
                out.append(body)
        # soff-less markers (PROV_DEBT form): pin raw text to the chunk
        # containing their original row start — unless their tuple was just
        # converted (superseded by the op's EMITTED marker)
        converted_tuples = {(tup[0], tup[1]) for tup, *_ in
                            [(sites[s][1],) for s in sites]}
        for m in run_marks:
            if m[4] is not None:
                continue
            if (m[2], m[3]) in converted_tuples:
                continue
            anchor = cell_lo + m[6]  # absolute, like printed addresses
            for i, l in enumerate(list(out)):
                mm = re.search(r"; 0x([0-9a-f]{4})\s*$", l)
                if mm and int(mm.group(1), 16) <= anchor < \
                        int(mm.group(1), 16) + width:
                    out[i] = l + " | " + m[9]
                    break

    cur = []
    for row in c["rows"]:
        if row[1] == "db":
            cur.append(row)
        else:
            if cur:
                emit_run(cur)
                cur = []
            out.append(lines[row[0] - 1].rstrip("\n"))
    if cur:
        emit_run(cur)

    if new_extrns:
        last_extrn = None
        for i, l in enumerate(out):
            if re.match(r"\s*EXTRN\s", l):
                last_extrn = i
        ins = [f"        EXTRN   {n}:FAR" for n in new_extrns]
        if last_extrn is not None:
            out[last_extrn + 1:last_extrn + 1] = ins
        else:
            for i, l in enumerate(out):
                if l.strip().startswith(".286"):
                    out[i + 1:i + 1] = [""] + ins
                    break

    # verify image identity on the rendered text (op operands are wildcards)
    tmp_img = bytearray()
    tmp_mask = bytearray()
    tmp_marks = []
    for l in out:
        collect_markers_tmp(l, tmp_marks, len(tmp_img) + 1)
        line = l.split(";")[0].strip()
        if not line:
            continue
        m = re.match(r"^DB\s+(.+)$", line, re.I)
        if m:
            b = bytes(parse_bytes(m.group(1)))
            tmp_img += b
            tmp_mask += bytes(len(b))
            continue
        m = re.match(r"^(?:CALL|JMP)\s+FAR\s+PTR\s+(\S+)", line, re.I)
        if m:
            tmp_img += bytes([0x9A, 0, 0, 0, 0])
            tmp_mask += bytes([0, 1, 1, 1, 1])
            continue
        m = re.match(r"^DD\s+(?:FAR\s+PTR\s+)?(\S+)", line, re.I)
        if m:
            tmp_img += bytes([0, 0, 0, 0])
            tmp_mask += bytes([1, 1, 1, 1])
            continue
        m = re.match(r"^DW\s+(?:SEG|OFFSET)\s+(\S+)", line, re.I)
        if m:
            tmp_img += bytes([0, 0])
            tmp_mask += bytes([1, 1])
            continue
    if len(tmp_img) != len(c["img"]):
        print(f"ABORT {key}: length {len(tmp_img)} vs {len(c['img'])}")
        return None
    diffs = [i for i in range(len(tmp_img))
             if not tmp_mask[i] and tmp_img[i] != c["img"][i]]
    if diffs:
        print(f"ABORT {key}: {len(diffs)} unmasked render diffs, first at "
              f"{hex(diffs[0])}: obj {tmp_img[diffs[0]]:02x} vs tgt "
              f"{c['img'][diffs[0]]:02x}")
        return None
    emitted = [m for m in tmp_marks if m[1] == "st3" and "EMITTED" in m[2]]
    if not write_it:
        return out, new_extrns, emitted
    with open(path, "w", encoding="latin1", newline="\n") as f:
        f.write("\n".join(out) + "\n")
    return out, new_extrns, emitted


def parse_bytes(s):
    out = []
    for tok in s.split(","):
        tok = tok.strip()
        m = re.match(r"^(\d+)\s+dup\(([^)]*)\)$", tok, re.I)
        if m:
            out += parse_bytes(m.group(2)) * int(m.group(1))
            continue
        out.append(int(re.sub(r"h$", "", tok, flags=re.I), 16))
    return out


def collect_markers_tmp(raw, marks, site_hint):
    for mm in R_MARK.finditer(raw):
        st = (mm.group(7) or "").lower()
        if st == "emitted":
            soff = site_hint
        elif st.startswith("park"):
            soff = int(mm.group(8), 16)
        else:
            soff = site_hint if raw.lstrip().startswith(("CALL", "JMP",
                                                         "DD")) else None
        marks.append((mm.group(1).lower(), mm.group(1).lower(), mm.group(0),
                      soff))


def mridx(mod):
    return {"KERNEL": 1, "USER": 2, "WIN87EM": 3}.get(mod.upper(), 0)


def key_variants(k, want):
    return any(w == k or k.startswith(w) for w in want)


def main():
    cls = json.load(open(os.environ.get(
        "ST3_CLASSIFY", "/private/tmp/st3/classify.json")))
    import_names = json.load(open(os.environ.get(
        "ST3_IMPORTLIB", "/private/tmp/st3/importlib.json")))
    bycell = {}
    for row in cls["convert"]:
        key, soff, form, tup, name = row
        key = key[:-4] if key.endswith(".ASM") else key
        tup = tuple(int(x) for x in tup.strip("()").split(","))
        bycell.setdefault(key, []).append((int(soff), form, tup, name))
    for row in cls["import"]:
        key, soff, form, modord, name = row[:5]
        key = key[:-4] if key.endswith(".ASM") else key
        mod, ordn = modord.split("!")
        # marker tuple carries ("imp", module, ordinal) for comment form
        bycell.setdefault(key, []).append((int(soff), form,
                                           ("imp", mod, int(ordn)), name))
    write_it = "write" in sys.argv
    if "dry" in sys.argv or len(sys.argv) > 1:
        want = {a for a in sys.argv[1:] if a not in ("dry", "write")}
        touched = sorted(k for k in bycell
                         if not want or k in want or key_variants(k, want))
    else:
        touched = sorted(bycell)
    tot = 0
    for key in touched:
        conv = sorted(bycell[key])
        path = os.path.join(SKEL, key + ".ASM")
        lines = open(path, encoding="latin1").read().splitlines()
        c = parse_cell(path)
        if c["desync_at"]:
            print(f"SKIP {key}: non-DB cell (desync at {c['desync_at']})")
            continue
        res = transform_cell(key, conv, lines, c, write_it)
        if res is None:
            continue
        _, new_extrns, emitted = res
        tot += len(conv)
        print(f"{key}: {len(conv)} sites -> EMITTED {len(emitted)}, "
              f"+{len(new_extrns)} EXTRN")
    print(f"TOTAL sites converted: {tot} over {len(touched)} cells "
          f"({'WRITTEN' if write_it else 'DRY RUN'})")
    print(f"SELF-SEG LAW: {len(LAW_PARKED)} call-slot rows parked "
          f"({len({r[0] for r in LAW_PARKED})} cells)")


if __name__ == "__main__":
    main()
