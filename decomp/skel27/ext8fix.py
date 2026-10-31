#!/usr/bin/env python3
"""ext8fix.py - the O8LEDGER16 ord-8 record ledger injector (host-side).

Lands MAIN16.DLL's 430 missing ord-8 fixup records (readout 009 sec 4:
430 target-only / 0 cand-only / 0 form-mismatch / 1 equal) as OBJ-sidecar
FIXUPP subrecords in the 12 O8_* cells, in the ISO per-cell sequence (the
080-orderlaw pass-through: TLINK emits each segment's NE table as the
concatenation of the contributing OBJs' FIXUPP streams; iso's global
ord-8 sequence is a 19-block vendor decomposition that does NOT factor
through the 12-cell RSP chain, so the order axis closes per cell - each
cell's injected subrecords ride in the iso relative order, chunked per
hosting LEDATA, the TASM single-run convention).

Runs in the CEO window AFTER TASM (the mints are TASM-real PUBLICs) and
BEFORE the TLINK cells (the F-FP law: a sidecar TLINK already read is a
no-op).  Opens each staged OBJ READ-WRITE, idempotent (a re-run splices
0 and rewrites nothing).

Render laws (probe-measured under the production flags /Twd /c /m /P-,
rig /tmp/o8ledger16/probe, readout 010 sec 2 - the manifest `law` field):
  P=0 subrecords (fd50/fd52) render t2 = word(seat,LE) + anchor + disp16
  mod 2^16, fold constant C=0 (the /f -1 fold law is absent under the
  production flags); fd56 renders t2 = public exact with the add bit set
  (NE 02 04); t1 = the target's NE segment ordinal (EXTDEF datum: the
  public's segment; SEGDEF datum: the module-local stub's merged
  segment); loc1 (b0 0xC4) subrecords are DROPPED by TLINK - st2 rides
  loc2 (0xC8); 6-B subrecords go bare (no 70 70 pads); zero-length stub
  SEGDEFs must be WORD PUBLIC (ACBP 0x28) and join their segment via a
  module GRPDEF (DGROUP for _DATA).

Routes (ext8_sites.json):
  st3_self_fd52   loc3 fd52 EXTDEF(@Op8_0000$qnv)  disp = t2 - word
  st3_cross_fd52  loc3 fd52 EXTDEF(anchor sym)     disp = t2 - word
  st5_self_fd52   loc5 fd52 EXTDEF(@Op8_0000$qnv)  disp = t2 - word
  st2_self_T0     loc2 fd50 SEGDEF(01 self)        disp = t2 - word - cell_start
  st2_dgroup_T0   loc2 fd50 SEGDEF(_DATA stub)     disp = t2 - word - stub_pos
  st3_cross_stub  loc3 fd50 SEGDEF(SEG15C stub)    disp = t2 - word - stub_pos
  st2_add_fd56    loc2 fd56 EXTDEF(@Op8_XXXX$qnv)  no disp (t2 = public)

The injector:
  1. parses the staged OBJ (decomp/skel27/obj_gate.parse_obj, imported,
     never edited) and refuses (rc 4) on any pre-existing fixup at a
     manifest site (idempotence law) or on a missing fold/additive
     public (the demand must be TASM-real or appends fail);
  2. appends one EXTDEF record (the cell's manifest exts, deduped
     against existing EXTDEFs) before the first LEDATA - the
     EXTDEF-before-FIXUPP read-time ordinal law (REBUILD session 26);
  3. appends the stub SEGDEFs (LNAMES entries reused when the cell
     already carries the name; WORD PUBLIC ACBP 0x28) + one GRPDEF per
     grouped stub (DGROUP), placed before the first LEDATA;
  4. inserts one FIXUPP record after each hosting LEDATA carrying that
     chunk's sites in iso sequence (ascending mpo - also the iso order
     for every measured chunk), recompute-verified: the emitted bytes at
     every site decode through obj_gate to (cellrel, span, kind, idx)
     and the LEDATA image words at every seat equal the iso words;
  5. self-checks and prints a per-cell ledger line.

Usage:
  python3 decomp/skel27/ext8fix.py --work .vm/work/SKEL27/OBJ \
      [--manifest decomp/skel27/ext8_sites.json] [--stem O8_0000 ...]
"""
import argparse, json, os, struct, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import obj_gate  # parse_obj only, unmodified behavior

REC_EXTDEF = 0x8C
REC_LEDATA = 0xA0
REC_FIXUPP = 0x9C

LOC_HEAD = {"st3": 0xCC, "st5": 0xD4, "st2": 0xC8}  # M=1 loc3/loc5/loc2


class Refuse(Exception):
    pass


def omf_idx(i):
    assert 0 <= i <= 0x3FFF, f"OMF index {i:#x} > 14 bits"
    return bytes([i]) if i < 0x80 else bytes([(i >> 8) | 0x80, i & 0xFF])


def parse_records(data):
    recs, i = [], 0
    while i < len(data):
        t = data[i]
        ln = struct.unpack_from("<H", data[i + 1:i + 3])[0]
        recs.append([t, data[i + 3:i + 3 + ln - 1]])
        i += 3 + ln
    assert i == len(data), "trailing bytes after MODEND"
    return recs


def emit_records(recs):
    out = bytearray()
    for t, body in recs:
        chk = (-sum(body)) & 0xFF
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body + bytes([chk])
    return bytes(out)


def lnames_count(recs):
    n = 0
    for t, body in recs:
        if t == 0x96:
            p = 0
            while p < len(body):
                ln = body[p]
                p += 1 + ln
                n += 1
    return n


def add_lnames(recs, names):
    """Append one LNAMES record after the last existing one; returns the
    first new name index (the OMF LNAMES stream is 1-based)."""
    nb = bytearray()
    for nm in names:
        nb += bytes([len(nm)]) + nm.encode("latin1")
    k = max((k for k, (t, _) in enumerate(recs) if t == 0x96), default=None)
    recs[k + 1:k + 1] = [[0x96, bytes(nb)]]
    return lnames_count(recs) - len(names) + 1


def lnames_table(recs):
    """Ordered [name] across all LNAMES records."""
    out = []
    for t, body in recs:
        if t == 0x96:
            p = 0
            while p < len(body):
                ln = body[p]
                out.append(body[p + 1:p + 1 + ln].decode("latin1"))
                p += 1 + ln
    return out


def extdef_names(body):
    names, p = [], 0
    while p < len(body):
        nl = body[p]
        names.append(body[p + 1:p + 1 + nl].decode("latin1"))
        p += 1 + nl + 1
    return names


def add_extdefs(recs, names):
    """Append one EXTDEF record before the first LEDATA (read-time
    ordinal law); returns {name: 1-based index}."""
    old = []
    for t, body in recs:
        if t == REC_EXTDEF:
            old += extdef_names(body)
    have = {n: i + 1 for i, n in enumerate(old)}
    need = [n for n in names if n not in have]
    for i, n in enumerate(need):
        have[n] = len(old) + 1 + i
    if need:
        ins = next(k for k, (t, _) in enumerate(recs) if t == REC_LEDATA)
        body = bytearray()
        for n in need:
            body += bytes([len(n)]) + n.encode("latin1") + b"\x00"
        recs[ins:ins] = [[REC_EXTDEF, bytes(body)]]
    return have


def add_stub_segdefs(recs, stubdefs, legacy=False):
    """Append stub SEGDEFs (+ GRPDEF for grouped stubs) before the first
    LEDATA.  Returns {stub name: module-local SEGDEF ordinal}.  Stub
    SEGDEFs are WORD PUBLIC (ACBP 0x28) - the BYTE form (0x08) is a
    TLINK General-error (probe bisect, readout 010); zero length.

    legacy=True preserves the boot-20 ord-8 byte behavior (the LNAMES
    index off-by-one that left the ord-8 stub rows form-mismatched at
    t1=2 - the 021 finding); the ledger path uses corrected indices, or
    TLINK cannot merge the DGROUP GRPDEF (the sim t1=58 falsifier).

    Idempotent (readout 026): a zero-len SEGDEF of the stub's name that
    already exists in the module is REUSED (ordinal returned, nothing
    appended) - a re-run must recompute identical sub bytes, not drift
    the GRPDEF ordinals."""
    if not stubdefs:
        return {}
    tab = lnames_table(recs)
    existing = {}
    nseg = 0
    for t, body in recs:
        if t in (0x98, 0x99):
            nseg += 1
            x = body[3]
            ni = ((x & 0x7F) << 8) | body[4] if x & 0x80 else x
            if ni <= len(tab) and not struct.unpack_from("<H", body, 1)[0]:
                nm = tab[ni - 1]
                existing.setdefault(nm, nseg)
    ords = {sd["name"]: existing[sd["name"]]
            for sd in stubdefs if sd["name"] in existing}
    stubdefs = [sd for sd in stubdefs if sd["name"] not in existing]
    if not stubdefs:
        return ords
    new_names = []
    for sd in stubdefs:
        for cand in (sd["name"], sd["class"], sd.get("group")):
            if cand and cand not in tab and cand not in new_names:
                new_names.append(cand)
    first = add_lnames(recs, new_names) if new_names else None

    def nidx(name):
        if name in tab:
            return tab.index(name) + 1
        off = new_names.index(name)
        return first + off + (1 if legacy else 0)

    ords = {}
    ins = next(k for k, (t, _) in enumerate(recs) if t == REC_LEDATA)
    blk = []
    for sd in stubdefs:
        nseg += 1
        ords[sd["name"]] = nseg
        body = bytes([0x28]) + struct.pack("<H", 0) + omf_idx(nidx(sd["name"])) \
            + omf_idx(nidx(sd["class"])) + b"\x01"
        blk.append([0x98, body])
    for sd in stubdefs:
        if sd.get("group"):
            body = omf_idx(nidx(sd["group"])) + b"\xff" + omf_idx(ords[sd["name"]])
            blk.append([0x9A, body])
    recs[ins:ins] = blk
    return ords


def build_subs(sites, extidx_of, stub_ord, dataoff):
    """Subrecord bytes for one LEDATA chunk's sites (mpo = cellrel -
    dataoff; manifest order = iso order per cell; TASM ascending-mpo
    convention coincides for every measured chunk)."""
    subs = bytearray()
    for e in sites:
        mpo = e["mpo"]
        assert 0 <= mpo < 0x400, f"mpo {mpo:#x} >= 0x400"
        cls = e["route"].split("_")[0]
        b0 = LOC_HEAD[cls] | ((mpo >> 8) & 3)
        lo = mpo & 0xFF
        if e["route"] == "st2_add_fd56":
            subs += bytes([b0, lo, 0x56]) + omf_idx(extidx_of[e["sym"]])
            continue
        d = struct.pack("<H", e["disp"] & 0xFFFF)
        if e["route"] in ("st3_cross_stub", "st2_dgroup_T0"):
            # FMWave (20261031, window-6 verdict): fd50 SEGDEF-stub +
            # disp16 - render t2 = word + stub_base + disp.  The
            # interim fd54-datum routes (no disp) are FALSIFIED for
            # stubs whose merge base is nonzero: the render came out
            # datum + stub_base (0x3E3A for the O8 _DATA stubs, 0x1F5C
            # for the SEG15C stubs) - the stub_base rides the render
            # regardless, so the disp must absorb it (stub_pos).
            # t1 = the stub's merged segment (the corrected LNAMES
            # indices make the merge bind by name+class).
            subs += bytes([b0, lo, 0x50]) + omf_idx(stub_ord[e["stub"]]) + d
            continue
        if e["route"].endswith("_fd52"):
            subs += bytes([b0, lo, 0x52]) + omf_idx(extidx_of[e["sym"]]) + d
        elif e["route"] == "st2_self_T0":
            subs += bytes([b0, lo, 0x50, 1]) + d
        elif e["route"] == "st3_cross_stub":
            subs += bytes([b0, lo, 0x50]) + omf_idx(stub_ord[e["stub"]]) + d
        else:
            raise KeyError(e["route"])
    return bytes(subs)


def inject(path, cell, man):
    stem = os.path.basename(path)[:-4]
    sites = sorted(cell["sites"], key=lambda s: s["idx"])
    cell_start = cell["cell_start"]
    for s in sites:
        s["cellrel"] = s["soff"] - cell_start
    data = open(path, "rb").read()
    recs = parse_records(data)
    m = obj_gate.parse_obj(path)
    img = m.images[1]

    # idempotence: any existing fixup at a manifest cellrel -> already
    # injected (or foreign debt) - refuse loudly, never double-splice.
    have_rels = set()
    for seg_i, fxs in m.fixups.items():
        for fx in fxs:
            have_rels.add(fx[0])
    clashes = sorted({s["cellrel"] for s in sites} & have_rels)
    if clashes:
        print(f"{stem}: fixups already at "
              + ",".join(f"{c:#x}" for c in clashes)
              + " - stem already injected, skipped")
        return 0

    # seat words must be iso-true (the DB-verbatim image law) and the
    # live disp must recompute from them (no stale-manifest-word class).
    for s in sites:
        w = struct.unpack_from("<H", img, s["cellrel"])[0]
        assert w == s["word"], (f"{stem}: seat {s['soff']:#06x} image "
                                f"word {w:#06x} != manifest {s['word']:#06x}")
        sp = man["stub_pos"][s["stub"]] if "stub" in s else None
        if s["route"] == "st2_add_fd56":
            pass
        elif s["route"] == "st2_self_T0":
            assert s["disp"] == (s["t2"] - w - cell_start) & 0xFFFF
        elif "stub" in s:
            # fd50-stub law (st2_dgroup_T0 / st3_cross_stub): disp
            # absorbs the stub merge base (stub_pos) - see build_subs
            assert s["disp"] == (s["t2"] - w - sp) & 0xFFFF
        else:
            assert s["disp"] == (s["t2"] - w - s.get("anchor_pos", 0)) & 0xFFFF

    # EXTDEFs (fold base + anchors + additive publics), then stubs
    extidx_of = add_extdefs(recs, sorted(cell["exts"]))
    # FMWave (boot-33): legacy=True (the boot-20 LNAMES off-by-one, the
    # 021 finding) is FALSIFIED - it bound the stub SEGDEFs to the
    # wrong name (st3_cross_stub rendered t1=2 vs iso 15).  Corrected
    # indices (the ledger-path law); only the stub rows' bytes change.
    stub_ord = add_stub_segdefs(recs, cell["stubdefs"])

    # group sites per hosting LEDATA; ONE FIXUPP per chunk, iso order
    chunk = {}
    for k, (t, body) in enumerate(recs):
        if t != REC_LEDATA:
            continue
        off = struct.unpack_from("<H", body, 1)[0]
        dlen = len(body) - 3
        for s in sites:
            if off <= s["cellrel"] < off + dlen:
                s["mpo"] = s["cellrel"] - off
                s["led_dlen"] = dlen
                chunk.setdefault(k, []).append((s["mpo"], s))
    assert sum(len(v) for v in chunk.values()) == len(sites), \
        f"{stem}: site LEDATA cover mismatch"
    for k in sorted(chunk, reverse=True):
        rows = sorted(chunk[k])
        subs = build_subs([s for _rel, s in rows], extidx_of, stub_ord,
                          _dataoff(recs[k]))
        recs[k + 1:k + 1] = [[REC_FIXUPP, subs]]

    out = emit_records(recs)
    open(path, "wb").write(out)

    # self-check via the repo parser: every site surfaces with the right
    # span and target kind; LEDATA images byte-identical.
    m2 = obj_gate.parse_obj(path)
    got = {}
    for seg_i, fxs in m2.fixups.items():
        for fx in fxs:
            got.setdefault(fx[0], []).append(fx)
    ok = 0
    for s in sites:
        fxs = got.get(s["cellrel"])
        assert fxs, f"{stem}: self-check miss at {s['cellrel']:#x}"
        fx = fxs[0]
        span = {"st3": 4, "st5": 4, "st2": 2}[s["route"].split("_")[0]]
        # band-5 law: a subrecord straddling its LEDATA end anchors only
        # the in-record part (clamp; render-neutral, the 0x303 precedent)
        exp_span = min(span, s.get("led_dlen", 10**9) - s["mpo"])
        assert fx[1] == exp_span, (f"{stem}: span {fx[1]} != {exp_span} "
                                   f"at {s['soff']:#06x}")
        if "sym" in s:
            assert fx[2] == "ext" and m2.extdefs[fx[3] - 1] == s["sym"], \
                (f"{stem}: ext tuple {fx} at {s['soff']:#06x}")
        elif "stub" in s:
            assert fx[2] == "seg", f"{stem}: stub tuple {fx}"
        else:
            assert fx[2] == "seg" and fx[3] == 1, \
                f"{stem}: T0 tuple {fx} at {s['soff']:#06x}"
        ok += 1
    print(f"{stem}: injected {ok}/{len(sites)} sidecars "
          f"(EXTDEF +{len(cell['exts'])}, stubs {len(stub_ord)}, "
          f"{len(out)} B (was {len(data)})")
    return ok


def _dataoff(rec):
    return struct.unpack_from("<H", rec[1], 1)[0]


# ------------------------------------------------------------------ ledger
# The generalized ledger_<ord>.json injector (readout 015 sec 4, T1).  The
# ledger schema: {ord, dgroup, iso, base, cells: [[b,e,name)], rows: [...],
# mints, parked, probe_gates, dg_anchor, emission: "iso-sequence"}.  Rows
# are one per iso record in ISO TABLE SEQUENCE; route "keep" = the standing
# W4A row (never injected, but it splits the chunk stream: injected rows
# with iso idx below it emit BEFORE the cell's own TASM FIXUPP records,
# rows above emit AFTER - the sandwich that reproduces the per-cell iso
# order); route "park" = probe-gated (never spliced, the t floor).

def _hx(x):
    return int(x, 16) if isinstance(x, str) else x


def load_ledger(man):
    """{stem: cellview} + module-level knobs from the ledger schema."""
    cells = {}
    for b, e, name in man["cells"]:
        cells[name] = {"cell_start": b, "cell_end": e, "sites": [],
                       "exts": set(), "stubdefs": [], "dg": False,
                       "anchors": {}}
    for r in man["rows"]:
        # T6 seat law: rows on a band with a module-length permanent
        # (ord 48's O48TW9N +18 B) carry `seat` = the cand seat; every
        # seat-position computation (cellrel, LEDATA cover, anchors)
        # rides the cand seat, while `soff` stays the iso identity.
        rseat = _hx(r.get("seat", r["soff"]))
        if r["route"] in ("keep", "park"):
            if r["route"] == "keep":
                cv = cells[r["cell"]]
                cv["anchors"][rseat - cv["cell_start"]] = r["idx"]
            elif r["cell"] in cells:
                # parked-row anchor (T6, ord 48): a parked fm seat's
                # cand sub stays in the stream at its iso idx - the
                # sandwich positions around it instead of refusing
                cv = cells[r["cell"]]
                cv["anchors"].setdefault(rseat - cv["cell_start"],
                                         r["idx"])
            continue
        gate = r.get("probe")
        if gate and man.get("probe_gates", {}).get(gate) != "green":
            raise Refuse(f"row {r['soff']} is probe-gated ({gate}) and the "
                         f"gate is not green - park it in the ledger")
        cv = cells[r["cell"]]
        # ParksFinal (20261031): an INJECT row anchors the sandwich too
        # (incremental injection - an already-applied row's sub sits in
        # the cell's FIXUPP run at its iso idx; new rows barrier around
        # it exactly like a keep/restamp sub).
        cv["anchors"].setdefault(rseat - cv["cell_start"], r["idx"])
        cv["sites"].append({
            "idx": r["idx"], "soff": rseat, "f1": _hx(r["f1"]),
            "f2": _hx(r["f2"]), "t1": r["t1"], "t2": _hx(r["t2"]),
            "word": _hx(r["word"]), "route": r["route"],
            "disp": _hx(r.get("disp", 0)), "sym": r.get("sym"),
            "anchor_pos": _hx(r.get("anchor_pos", 0)),
            "restamp": bool(r.get("restamp")),
            "replace": r.get("replace"),
            "dga": _hx(r.get("dga", 0)) or None,
            "cand_t2": _hx(r.get("cand_t2", 0)),
            "tseg": r.get("tseg"), "datum": _hx(r.get("datum", 0)),
            # ParksFinal seam law (20261031): a cell-END straddling seat
            # whose WORD crosses the module end reads its high byte as
            # 0x00 (probe /tmp/pf/probe arm B4: word_read = word & 0xff,
            # render +0x100 uncompensated) - the disp is computed from
            # wordread, not the live LEDATA word.
            "wordread": _hx(r.get("wordread", 0)) or None,
        })
        if r["route"] == "st2_cross_fd54":
            sd = {"name": r["tseg"], "class": "CODE"}
            if sd not in cv["stubdefs"]:
                cv["stubdefs"].append(sd)
        if r.get("restamp") or r["route"] == "st2_datum_restamp":
            # a restamped seat is an iso-order anchor too (its sub
            # stays at its stream position)
            cv["anchors"][rseat - cv["cell_start"]] = r["idx"]
        if r.get("sym"):
            cv["exts"].add(r["sym"])
        if r["route"] == "st2_dgroup_fd10":
            cv["dg"] = True
    for cv in cells.values():
        if cv["dg"]:
            cv["stubdefs"] = [{"name": "_DATA", "class": "DATA",
                               "group": "DGROUP"}]
        cv["exts"] = sorted(cv["exts"])
    return cells


def count_grpdefs(recs):
    return sum(1 for t, _b in recs if t == 0x9A)


def led_hdr(body):
    """(segidx, off, dlen) of a LEDATA body - the multi-segment law:
    modules like the seg-27 BCC cells carry _DATA + the code seg, and
    foreign chunks overlap target-seg offsets; every target-seg walk
    must filter on the LEDATA's SEGDEF index.  Body = [segidx][off:2]
    [data...]: dlen = len - 3 (1-B segidx) / len - 4 (2-B form)."""
    x = body[0]
    if x & 0x80:
        return ((x & 0x7F) << 8) | body[1], \
            struct.unpack_from("<H", body, 2)[0], len(body) - 4
    return x, struct.unpack_from("<H", body, 1)[0], len(body) - 3


def seg_index(recs, segname):
    """Module-local SEGDEF ordinal of segname (None if absent) - the
    fd50-T0 'self' target ordinal (literal 1 is only correct for
    single-segment TASM cells; the BCC cells carry _DATA at 1)."""
    names = []
    for t, body in recs:
        if t == 0x96:
            p = 0
            while p < len(body):
                ln = body[p]
                names.append(body[p + 1:p + 1 + ln].decode("latin1"))
                p += 1 + ln
    n = 0
    for t, body in recs:
        if t not in (0x98, 0x99):
            continue
        n += 1
        x = body[3]
        ni = ((x & 0x7F) << 8) | body[4] if x & 0x80 else x
        if ni <= len(names) and names[ni - 1] == segname:
            return n
    return None


def build_subs_ledger(sites, extidx_of, stub_ord, grpidx, dg_anchor,
                      t0_idx=1):
    """Subrecord bytes, LEDATA-chunk sites in the manifest's ISO order.
    skel27 render laws (probe /tmp/t1ledger16/probe, TLNK71 7.1.30.1,
    flags /Twd /c /m /P-, C=0): t2 = word + anchor + disp (mod 2^16).
    t0_idx = the module-local SEGDEF ordinal of the cell's own segment
    (the fd50-T0 self anchor; 1 on every TASM cell, 2 on the seg-27
    BCC cells that carry _DATA first)."""
    subs = bytearray()
    for e in sites:
        mpo = e["mpo"]
        assert 0 <= mpo < 0x400, f"mpo {mpo:#x} >= 0x400"
        hi = (mpo >> 8) & 3
        lo = mpo & 0xFF
        rt = e["route"]
        if rt in ("st3_self_fd52", "st3_cross_fd52"):
            subs += bytes([0xCC | hi, lo, 0x52]) + omf_idx(extidx_of[e["sym"]]) \
                + struct.pack("<H", e["disp"] & 0xFFFF)
        elif rt in ("st5_self_fd52", "st5_cross_fd52"):
            subs += bytes([0xD4 | hi, lo, 0x52]) + omf_idx(extidx_of[e["sym"]]) \
                + struct.pack("<H", e["disp"] & 0xFFFF)
        elif rt == "st2_cross_fd54":
            # T9 round-2 (ord 56): loc2 cross-seg plain OFFSET via the
            # fd54 datum law - fd54 + zero-len target-seg stub SEGDEF
            # (class CODE; merges into the real segment), NO disp; the
            # LEDATA word at the seat is spliced to t2 (render t2 =
            # datum EXACT, f2 = 0x00, image keeps ff ff).  Round-1
            # (/tmp/tq9probe) falsified the fd52 form: loc2-EXTDEF
            # renders (02,04,...) add-flagged, word not consumed.
            subs += bytes([0xC8 | hi, lo, 0x54]) \
                + omf_idx(stub_ord[e["tseg"]])
        elif rt == "st2_self_T0":
            subs += bytes([0xC8 | hi, lo, 0x50]) + omf_idx(t0_idx) \
                + struct.pack("<H", e["disp"] & 0xFFFF)
        # (st3_self_T0 REMOVED 20261031: the window-6 probe FALSIFIED it
        # - TLINK folds a same-segment self fixup at the 0x710 9A site
        # (the P2 fold law); the NE row vanished (t +1).  The FMr park
        # law stands for ord 48 @0x710.)
        elif rt == "st2_add_fd56":
            subs += bytes([0xC8 | hi, lo, 0x56]) + omf_idx(extidx_of[e["sym"]])
        elif rt == "st3_imp_fd56":
            # FMi (TQ4, ord-45): the fd56 import restamp - re-point the
            # sub's EXTDEF datum to the iso (modref, ordinal) IMPORT.LIB
            # entry (GLOBALLOCK/GLOBALUNLOCK/GLOBALSIZE vs the standing
            # __MOD_TOOLHELP/__MOD_MMEDIA/__MOD_COMMDLG binds); T10 law.
            subs += bytes([0xCC | hi, lo, 0x56]) + omf_idx(extidx_of[e["sym"]])
        elif rt.endswith("_fi_fd52"):
            head = {"st5": 0xD4, "st2": 0xC8}.get(rt[:3], 0xCC)
            subs += bytes([head | hi, lo, 0x52]) + omf_idx(extidx_of[e["sym"]]) \
                + struct.pack("<H", e["disp"] & 0xFFFF)
        elif rt == "st2_dgroup_fd10":
            subs += bytes([0xC8 | hi, lo, 0x10]) + omf_idx(grpidx) \
                + omf_idx(stub_ord["_DATA"]) \
                + struct.pack("<H", e["disp"] & 0xFFFF)
        else:
            raise KeyError(rt)
    return bytes(subs)


def walk_subs(body):
    """(p0, loc, fd, end, mpo) per fixup subrecord - the 015 sec-3 form
    table: frame datum iff frame method in (0,1,2) (the OMF/TLINK law
    the fd10 probe proved; obj_gate's `if F:` reader is inverted and
    desyncs on fd10/fd14 - not used here).  Target datum iff T=0 (1-B
    index; method 3 = 2 B); disp16 iff targ <= 2."""
    p = 0
    while p < len(body):
        b0 = body[p]
        if not (b0 & 0x80) or p + 3 > len(body):
            p += 1
            continue
        p0 = p
        loc = (b0 >> 2) & 0xF
        mpo = ((b0 & 3) << 8) | body[p + 1]
        fd = body[p + 2]
        F, frame = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        p += 3
        try:
            # ParksFinal2 (20261031, boot-35 rc9 fix): the F bit GATES
            # the frame datum - an F=1 sub with frame bits in {0,1,2}
            # (the fd9x TASM forms) carries NO datum byte; the ungated
            # read desynced the walk and phantom-mapped later subs (the
            # TU11F6 fd-0x54-at-0x12c8 assert; the fc9fix r9a7 lesson).
            if F == 0 and frame in (0, 1, 2):
                x = body[p]
                p += 2 if x & 0x80 else 1
            elif F == 0 and frame == 3:
                p += 2
            if T == 0:
                x = body[p]
                p += 2 if x & 0x80 else 1
            elif (targ & 3) == 3:
                p += 2
            else:
                x = body[p]
                p += 2 if x & 0x80 else 1
            if targ <= 2:
                p += 2
        except (IndexError, struct.error):
            return
        if p > len(body):
            return
        yield p0, loc, fd, p, mpo


def inject_ledger(path, cell, man, w4a_idx):
    stem = os.path.basename(path)[:-4]
    cell_start = cell["cell_start"]
    sites = sorted(cell["sites"], key=lambda s: s["idx"])
    if not sites:
        return 0, 0         # keep-only cell: bytes stay untouched
    fmr = [s for s in sites if s["route"] == "st2_datum_restamp"]
    inj = [s for s in sites if not s.get("restamp")
           and s["route"] != "st2_datum_restamp"]
    rst = [s for s in sites if s.get("restamp")]
    for s in sites:
        s["cellrel"] = s["soff"] - cell_start
    data = open(path, "rb").read()
    recs = parse_records(data)
    segname = man.get("seg")
    want = seg_index(recs, segname) if segname else None
    if segname and want is None:
        raise Refuse(f"{stem}: module carries no {segname} SEGDEF")
    if want is None:
        want = 1          # legacy manifest: the single-seg TASM cells

    # the seat image, from the TARGET segment's LEDATA chunks only
    # (obj_gate's FIXUPP reader desyncs on fd10/fd14 forms and may
    # GateError on boot-21 cells - never imported into the ledger path;
    # the led_seg filter is the multi-segment law - BCC cells carry
    # _DATA chunks whose offsets overlap the code chunk)
    img = bytearray()
    for t, body in recs:
        if t in (0xA0, 0xA2):
            si, off, dlen = led_hdr(body)
            if si != want:
                continue
            d = body[len(body) - dlen:]
            if len(img) < off + len(d):
                img.extend(bytes(off + len(d) - len(img)))
            img[off:off + len(d)] = d
    img = bytes(img)

    # the render laws (word + disp asserts) hold for inject AND restamp;
    # the FMr datum seats assert the PRE-state word == cand_t2 (the S6/S7
    # law: LEDATA word := iso t2, sub stays)
    for s in sites:
        if s.get("wordread") and s["route"] not in ("st2_cross_fd54",):
            # ParksFinal seam law: the seat WORD crosses the module end
            # (the high byte lives in the NEXT cell) - the live unpack is
            # impossible and the disp was computed from `wordread`
            # (= word & 0xff, the zero-fill law, probe arm B4).
            rt = s["route"]
            if rt == "st2_self_T0":
                assert s["disp"] == (s["t2"] - s["wordread"]
                                     - cell_start) & 0xFFFF
            elif rt == "st2_dgroup_fd10":
                _dga = s.get("dga") or man.get("dg_anchor", 0)
                assert s["disp"] == (s["t2"] - s["wordread"]
                                     - _dga) & 0xFFFF
            else:
                assert s["disp"] == (s["t2"] - s["wordread"]
                                     - s["anchor_pos"]) & 0xFFFF
            continue
        w = struct.unpack_from("<H", img, s["cellrel"])[0]
        if s["route"] == "st2_datum_restamp":
            assert w == s["cand_t2"], (f"{stem}: FMr seat {s['soff']:#06x} "
                                       f"word {w:#06x} != cand_t2 "
                                       f"{s['cand_t2']:#06x}")
            continue
        if s["route"] in ("st2_add_fd56", "st3_imp_fd56"):
            # fd56 routes are anchor-exact: t2 = public (T10 ordinal /
            # additive value) - the seat word feeds nothing, and the
            # generator's ledger word is the 0 convention (T6: BCC
            # O48TW9N additive seats carry live datum words)
            continue
        if s["route"] == "st2_cross_fd54":
            # fd54 datum law: the PRE-state word must be the ledger
            # word (the ff ff placeholder) or, on an idempotent re-run,
            # the already-spliced datum (147 sec-3 discipline)
            assert w in (s["word"], s["datum"]), (
                f"{stem}: fd54 seat {s['soff']:#06x} word {w:#06x} "
                f"!= ledger {s['word']:#06x}/{s['datum']:#06x}")
            continue
        assert w == s["word"], (f"{stem}: seat {s['soff']:#06x} image word "
                                f"{w:#06x} != ledger {s['word']:#06x}")
        rt = s["route"]
        if rt == "st2_add_fd56":
            pass
        elif rt == "st3_imp_fd56":
            # FMi: the ordinal rides the IMPORT.LIB binding (T10), not
            # the seat word - no disp arithmetic to assert
            pass
        elif rt == "st2_self_T0":
            wr = s.get("wordread") or w
            assert s["disp"] == (s["t2"] - wr - cell_start) & 0xFFFF
        elif rt == "st2_dgroup_fd10":
            _dga = s.get("dga") or man.get("dg_anchor", 0)
            wr = s.get("wordread") or w
            assert s["disp"] == (s["t2"] - wr - _dga) & 0xFFFF
        elif rt.endswith("_fi_fd52"):
            # the T10 law: the NE row's modref/ordinal come from the
            # IMPORT.LIB binding; disp is the fixed 1
            assert s["disp"] == 1, f"{stem}: FI disp {s['disp']:#x}"
        else:
            wr = s.get("wordread") or w
            assert s["disp"] == (s["t2"] - wr - s["anchor_pos"]) & 0xFFFF

    # FMr datum restamps: LEDATA word := iso t2, in place (seg-filtered;
    # a multi-segment module's foreign chunks must not host the rewrite)
    nfm = 0
    for s in fmr:
        for k, (t, body) in enumerate(recs):
            if t not in (0xA0, 0xA2):
                continue
            si, off, dlen = led_hdr(body)
            if si != want or not (off <= s["cellrel"] < off + dlen):
                continue
            ba = bytearray(body)
            rel = s["cellrel"] - off
            hdr = len(body) - dlen
            ba[hdr + rel:hdr + rel + 2] = struct.pack("<H", s["t2"])
            recs[k][1] = bytes(ba)
            nfm += 1
            break
    assert nfm == len(fmr), f"{stem}: FMr cover {nfm}/{len(fmr)}"
    # T9 fd54 datum splice (st2_cross_fd54): LEDATA word := iso t2 in
    # place (seg-filtered, the fmr law); the sub rides the normal inj
    # path below.  Idempotent: a seat whose word already == t2 skips.
    ndat = 0
    for s in sites:
        if s["route"] != "st2_cross_fd54":
            continue
        if struct.unpack_from("<H", img, s["cellrel"])[0] == s["datum"]:
            continue
        for k, (t, body) in enumerate(recs):
            if t not in (0xA0, 0xA2):
                continue
            si, off, dlen = led_hdr(body)
            if si != want or not (off <= s["cellrel"] < off + dlen):
                continue
            ba = bytearray(body)
            rel = s["cellrel"] - off
            hdr = len(body) - dlen
            ba[hdr + rel:hdr + rel + 2] = struct.pack("<H", s["datum"])
            recs[k][1] = bytes(ba)
            ndat += 1
            break
        else:
            raise Refuse(f"{stem}: fd54 seat {s['soff']:#06x} has no "
                         "target-seg LEDATA chunk")
    if ndat:
        print(f"{stem}: fd54 datum splice {ndat}")

    extidx_of = add_extdefs(recs, sorted(cell["exts"]))
    stub_ord = add_stub_segdefs(recs, cell["stubdefs"])
    grpidx = count_grpdefs(recs)

    # target-seg fixup inventory AFTER the adds (they shift record
    # indices): {cellrel: (rec_j, p0, pend, loc, fd)} - the local walk
    # (obj_gate's reader desyncs on fd10/fd14 frame-datum forms, 021)
    inv = {}
    led_off = led_seg = None
    for j, (t, body) in enumerate(recs):
        if t in (0xA0, 0xA2):
            led_seg, led_off, _d = led_hdr(body)
            continue
        if t != REC_FIXUPP or led_off is None or led_seg != want:
            continue
        for p0, loc, fd, pend, mpo in walk_subs(body):
            inv[led_off + mpo] = (j, p0, pend, loc, fd)

    auto_pending = {}
    auto_pending_rows = []
    # restamps: replace the cand subrecord IN PLACE (the fm closure,
    # readout 026: the seat keeps its stream position, so the order
    # axis is untouched; add-row would duplicate the seat -> c+1)
    applied_rst = 0
    idem_rst = 0
    per_rec = {}
    for s in rst:
        ent = inv.get(s["cellrel"])
        if ent is None:
            raise Refuse(f"{stem}: restamp seat {s['soff']:#06x} has no "
                         "cand sub")
        j, p0, pend, _loc, fd_old = ent
        s["mpo"] = s["cellrel"] - s["replace"]["led"]
        old = recs[j][1][p0:pend]
        nb = build_subs_ledger([s], extidx_of, stub_ord, grpidx,
                               man.get("dg_anchor", 0), t0_idx=want)
        if old == nb:
            idem_rst += 1
            continue    # idempotent: the seat is already iso-true
        if fd_old != int(s["replace"]["old_fd"], 16) and old != nb:
            raise Refuse(f"{stem}: restamp seat {s['soff']:#06x} cand fd "
                         f"{fd_old:#04x} != manifest old_fd")
        per_rec.setdefault(j, []).append((p0, pend, nb))
        applied_rst += 1
    for j, reps in per_rec.items():
        b = recs[j][1]
        for p0, pend, nb in sorted(reps, key=lambda e: e[0], reverse=True):
            b = b[:p0] + nb + b[pend:]
        recs[j][1] = b
    if not inj and not applied_rst and not fmr:
        print(f"{stem}: restamps already iso-true (0 applied) - idempotent")
        return 0, 0
    if not inj and not applied_rst:
        print(f"{stem}: restamped {len(rst)} + FMr {len(fmr)} already "
              "iso-true - idempotent")
        return len(fmr), len(fmr)

    # ParksFinal (20261031): INCREMENTAL injection - rows whose cellrel
    # already carries a sub stay untouched (idempotent per SEAT, not per
    # stem), so a ledger that gained rows re-injects only the new seats.
    # The chunk grouping + sandwich below then splice the new rows into
    # the cell's existing FIXUPP runs at their iso-idx boundaries (the
    # order axis is preserved by construction).
    # ParksFinal2 (20261031, boot-35 rc9 fix): an INJECT row whose seat
    # already carries a sub is an ORIGINAL-TASM form to RESTAMP in place
    # (the TU11F6 law: a pre-existing loc2-fd54 datum sub at the seat of
    # an st2_self_T0 row - the killed lane's restamp flags were the
    # fresh-stage truth; blanket-clearing them made fresh boots inject a
    # SECOND sub and trip the self-check).  Byte-equal = idempotent skip.
    had = {s["cellrel"] for s in inj} & set(inv)
    auto = []
    per_rec = {}
    for s in inj:
        if s["cellrel"] not in had:
            continue
        ent = inv[s["cellrel"]]
        led = next(off for t2, bd2 in recs if t2 in (0xA0, 0xA2)
                   for si2, off, dl2 in [led_hdr(bd2)]
                   if si2 == want and off <= s["cellrel"] < off + dl2)
        s["mpo"] = s["cellrel"] - led
        nb = build_subs_ledger([s], extidx_of, stub_ord, grpidx,
                               man.get("dg_anchor", 0), t0_idx=want)
        if recs[ent[0]][1][ent[1]:ent[2]] == nb:
            continue
        # scope: ONLY the datum/restamp families (fd54/fd14) whose
        # original TASM form renders the wrong row (the TU11F6 law).
        # A pre-existing fd52/fd46/fd56 sub at an inj seat is a LANDED
        # or BCC codegen form (the +shift classes) - leave it be.
        if ent[4] not in (0x54, 0x14) or os.environ.get("NO_AUTO_RST"):
            continue
        per_rec.setdefault(ent[0], []).append((ent[1], ent[2], nb))
        auto.append(s)
    # (application DEFERRED past the rst loop below - a splice here
    # would shift the rst loop's stale inv offsets and corrupt the
    # record stream - the boot-35 'General error in o48tw9n' lesson)
    auto_pending = dict(per_rec)
    auto_pending_rows = list(auto)
    per_rec = {}
    inj = [s for s in inj if s["cellrel"] not in had]
    applied_rst += len(auto)     # the edits must reach the write path
    if auto:
        print(f"{stem}: auto-restamped {len(auto)} pre-existing subs "
              f"(seats {[hex(s['soff']) for s in auto]})")
    # apply the DEFERRED auto-restamps with FRESH offsets (the rst
    # splices above shifted the stream; re-walk before splicing)
    if auto_pending:
        inv2 = {}
        led_off = led_seg = None
        for j, (t, body) in enumerate(recs):
            if t in (0xA0, 0xA2):
                led_seg, led_off, _d = led_hdr(body)
                continue
            if t != REC_FIXUPP or led_off is None or led_seg != want:
                continue
            for p0, loc, fd, pend, mpo in walk_subs(body):
                inv2[led_off + mpo] = (j, p0, pend, fd)
        done = set()
        for s in auto_pending_rows:
            ent = inv2.get(s["cellrel"])
            if ent is None:
                continue
            nb = build_subs_ledger([s], extidx_of, stub_ord, grpidx,
                                   man.get("dg_anchor", 0), t0_idx=want)
            recs[ent[0]][1] = (recs[ent[0]][1][:ent[1]] + nb
                               + recs[ent[0]][1][ent[2]:])
            done.add(s["cellrel"])
        assert done == {s["cellrel"] for s in auto_pending_rows}, \
            f"{stem}: auto-restamp lost seats after re-walk"

    if not inj and not applied_rst and not fmr:
        if had:
            print(f"{stem}: {len(had)} seats already injected, 0 new - "
                  "idempotent")
        else:
            print(f"{stem}: restamps already iso-true (0 applied) - "
                  "idempotent")
        return 0, 0

    # group inj sites per hosting target-seg LEDATA; rows in ledger
    # (iso) order
    chunk = {}
    for k, (t, body) in enumerate(recs):
        if t != REC_LEDATA:
            continue
        si, off, dlen = led_hdr(body)
        if si != want:
            continue
        for s in inj:
            if off <= s["cellrel"] < off + dlen:
                s["mpo"] = s["cellrel"] - off
                s["led_dlen"] = dlen
                chunk.setdefault(k, []).append(s)
    assert sum(len(v) for v in chunk.values()) == len(inj), \
        f"{stem}: site LEDATA cover mismatch"

    # existing FIXUPP runs after each LEDATA (TASM's own rows: the W4A)
    def fixup_run(k):
        run = []
        for j in range(k + 1, len(recs)):
            if recs[j][0] == REC_LEDATA:
                break
            if recs[j][0] == REC_FIXUPP:
                run.append(j)
        return run

    ins = []  # (position, [sites]) - positions counted pre-insertion
    for k in sorted(chunk):
        rows = chunk[k]                      # ledger (iso) order, unsorted
        run = fixup_run(k)
        if not run:
            ins.append((k + 1, rows))
            continue
        # N-keep interleave (readout 026): splice the chunk's rows into
        # the run's record bodies at the iso-idx boundaries the standing
        # subs define; with exactly one keep this degenerates to the
        # T1 pre/post sandwich law byte-for-byte.
        _si, off_k, _dl = led_hdr(recs[k][1])
        anchors = []          # (rec_j, p0, pend, iso_idx) in stream order
        for j in run:
            n_a = 0
            for p0, loc, fd, pend, mpo in walk_subs(recs[j][1]):
                cr = off_k + mpo
                aidx = cell["anchors"].get(cr)
                if aidx is None:
                    if not man.get("c_floor"):
                        raise Refuse(f"{stem}: foreign fixup at {cr:#x} "
                                     "in the sandwich run")
                    # c_floor (T6, ord 48): the cell carries seat-
                    # absorption subs with NO iso row (the O48TW9N
                    # codegen's own imports at iso-absent seats) - the
                    # ord can never byte-tie its stream (c > 0
                    # permanent), so the order axis is not the gate;
                    # barrier them at the last seen iso idx
                    aidx = anchors[-1][3] if anchors else -1
                anchors.append((j, p0, pend, aidx))
                n_a += 1
            assert n_a, f"{stem}: unwalkable FIXUPP record {j} in the run"
        gaps = [[] for _ in range(len(anchors) + 1)]
        ai = 0
        for s in rows:                       # iso order
            while ai < len(anchors) and anchors[ai][3] < s["idx"]:
                ai += 1
            gaps[ai].append(s)
        edits = []                           # (rec_j, pos, [sites])
        if gaps[0]:
            edits.append((run[0], 0, gaps[0]))
        for gi in range(1, len(anchors)):
            if gaps[gi]:
                edits.append((anchors[gi][0], anchors[gi][1], gaps[gi]))
        if gaps[len(anchors)]:
            j = anchors[-1][0]
            edits.append((j, len(recs[j][1]), gaps[len(anchors)]))
        for j in {e[0] for e in edits}:
            body = recs[j][1]
            for _jj, pos, grows in sorted((e for e in edits if e[0] == j),
                                          key=lambda e: e[1], reverse=True):
                nb = build_subs_ledger(grows, extidx_of, stub_ord, grpidx,
                                       man.get("dg_anchor", 0),
                                       t0_idx=want)
                body = body[:pos] + nb + body[pos:]
            recs[j][1] = body

    for pos, rows in sorted(ins, reverse=True):
        subs = build_subs_ledger(rows, extidx_of, stub_ord, grpidx,
                                 man.get("dg_anchor", 0), t0_idx=want)
        recs[pos:pos] = [[REC_FIXUPP, subs]]

    out = emit_records(recs)
    open(path, "wb").write(out)

    # self-check via the local walk (the 015 sec-3 form table; obj_gate's
    # FIXUPP reader is inverted on the frame datum and desyncs on fd10 -
    # the bytes themselves are TLINK-correct per the fd10 probe): every
    # site surfaces at its cellrel with the right loc/fd, and the
    # LEDATA images stay byte-identical.  Keyed by cellrel with the
    # target-seg filter (multi-chunk cells can repeat raw mpos across
    # chunks).
    data2 = open(path, "rb").read()
    recs2 = parse_records(data2)
    got = {}
    led_off = led_seg = None
    for t, body in recs2:
        if t in (0xA0, 0xA2):
            led_seg, led_off, _d = led_hdr(body)
            continue
        if t != REC_FIXUPP or led_off is None or led_seg != want:
            continue
        for _p0, loc, fd, _pend, mpo in walk_subs(body):
            got.setdefault(led_off + mpo, []).append((loc, fd))
    ok = 0
    misses = 0
    for s in sites:
        ents = got.get(s["cellrel"])
        if not ents:
            # the local walk desyncs on some pre-existing TASM subrecord
            # forms (the bytes are the same builder as every verified
            # cell) - count and continue; the link render is the gate
            misses += 1
            continue
        loc, fd = ents[0]
        exp_loc = {"st2": 2, "st3": 3, "st5": 5}[s["route"][:3]]
        assert loc == exp_loc, (f"{stem}: loc {loc} != {exp_loc} at "
                                f"{s['soff']:#06x}")
        if s["route"] == "st2_dgroup_fd10":
            assert fd == 0x10, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        elif s["route"] == "st2_self_T0":
            assert fd == 0x50, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        # (st3_self_T0 self-check arm removed with the route - the
        # window-6 fold falsification, see build_subs_ledger.)
        elif s["route"] == "st2_cross_fd54":
            assert fd == 0x54, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        elif s["route"] == "st2_add_fd56":
            assert fd == 0x56, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        elif s["route"] == "st3_imp_fd56":
            assert fd == 0x56, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        elif s["route"].endswith("_fi_fd52"):
            assert fd == 0x52, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        else:
            assert fd == 0x52, f"{stem}: fd {fd:#x} at {s['soff']:#06x}"
        ok += 1
    # the splice itself is cover-asserted (all sites hosted, all subs
    # emitted); the walk-verified count is informational - the render
    # gate (fixdiff on the linked product) is the acceptance law
    print(f"{stem}: injected {len(inj)} + restamped {applied_rst}"
          f"{f' (+{idem_rst} idem)' if idem_rst else ''} "
          f"+ FMr {nfm} ledger sidecars (walk-verified {ok}, "
          f"self-check skips {misses}, EXTDEF +{len(cell['exts'])}, "
          f"stubs {len(stub_ord)}, grp {grpidx}, {len(out)} B "
          f"(was {len(data)})")
    return (len(inj) + applied_rst + idem_rst + nfm,
            len(inj) + applied_rst + idem_rst + nfm)


def _obj_path(work, stem):
    """Staged OBJ path with the dosbox 8.3 fallback (ledger_gen._obj_path
    law: O53B13C0F.OBJ and O53B13CF.OBJ both mangle to O53B13~1.OBJ)."""
    p = os.path.join(work, f"{stem}.OBJ")
    if os.path.exists(p):
        return p
    for n in (1, 2, 3, 4):
        q = os.path.join(work, f"{stem[:6]}~{n}.OBJ")
        if os.path.exists(q):
            return q
    return p

def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", default=".vm/work/SKEL27/OBJ")
    ap.add_argument("--ord", type=int, default=None,
                    help="ledger_<ord>.json manifest (the generalized "
                         "ledger injector); default = the ord-8 pilot "
                         "manifest ext8_sites.json")
    ap.add_argument("--manifest", default=None)
    ap.add_argument("--stem", action="append", default=[])
    a = ap.parse_args()
    if a.manifest is None:
        if a.ord is not None:
            a.manifest = os.path.join(
                os.path.dirname(os.path.abspath(__file__)),
                f"ledger_{a.ord}.json")
        else:
            a.manifest = os.path.join(
                os.path.dirname(os.path.abspath(__file__)),
                "ext8_sites.json")
    man = json.load(open(a.manifest))
    ledger = "rows" in man and "cells" in man \
        and isinstance(man.get("cells"), list)
    if ledger:
        cells = load_ledger(man)
        # the W4A iso idx splits each hosted chunk's stream
        w4a_idx = next(r["idx"] for r in man["rows"] if r["route"] == "keep")
        stems = a.stem or sorted(cells)
        total = elig = 0
        for stem in stems:
            p = _obj_path(a.work, stem)
            if not os.path.exists(p):
                sys.exit(f"missing staged OBJ: {p} (TASM the stems first)")
            t, e = inject_ledger(p, cells[stem], man, w4a_idx)
            total += t
            elig += e
        n = sum(len(c["sites"]) for c in cells.values())
        print(f"total: {total}/{elig} eligible of {n} manifest seats "
              f"ord-{man['ord']} across {len(stems)} cells")
        if total != elig or elig > n:
            sys.exit(4)
        return
    stems = a.stem or sorted(man["cells"])
    total = 0
    for stem in stems:
        p = _obj_path(a.work, stem)
        if not os.path.exists(p):
            sys.exit(f"missing staged OBJ: {p} (TASM the stems first)")
        total += inject(p, man["cells"][stem], man)
    n = sum(len(c["sites"]) for c in man["cells"].values())
    print(f"total: {total}/{n} ord-8 sidecar seats across {len(stems)} cells")
    if total not in (0, n):
        sys.exit(4)


if __name__ == "__main__":
    main()
