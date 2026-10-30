#!/usr/bin/env python3
"""order57_stamp.py - seg-57 (DGROUP) FIXUPP-ORDER restamper + host-side
TLINK-emission sim (readout-009 sec.6 lane SEG57ORDER; ticket m16-seg57order).

PORT LAW: walk/parse/emit/chunk logic is a port of the skel43
order_stamp.py:66-135 measured laws (023-R2 conservative walk, obj_gate
_rd_idx index law, desc-run chunk bounds, b0/mpo rewrite, TLINK
FIXUPP pass-through) - ported, NOT an edit of skel43.

MEASURED SCOPE (host-side, this session; readout 011):
  - The named pair DG3674T/DG38CBT carries ZERO FIXUPP subrecords; the
    135 seg-57 rows originate in exactly 12 staged OBJs (DG2C90T 13,
    DG3D28T 6, DG3E2AT 2, XPERR27 48, DG4888T 10, XEXIT27 3, DG4EB8AT 5,
    XSAV027 2, DG4C9AT 40, DG4E84T 2, DG4EB8BT 3, DG4F06XT 1) - the
    partition by S27CUT-A.RSP link order x per-module subrecord order
    consumes the cand table EXACTLY (TLINK pass-through law, 080 sec.2).
  - iso seg-57 = the vendor's own serial emission of the VENDOR's module
    partition.  79/135 rows (DG2C90T, DG3D28T, DG3E2AT, XPERR27,
    DG4888T) are restampable: their iso slice is contiguous AND sits at
    the module's serial interval (target = per-module reverse).
  - 56 rows (XEXIT27, DG4EB8AT, XSAV027, DG4C9AT, DG4E84T, DG4EB8BT,
    DG4F06XT) are SERIAL-BLOCKED: iso interleaves those modules' rows
    (e.g. iso[84..86] = XEXIT27 rows sit BETWEEN DG4EB8AT/DG4EB8BT rows,
    and DG4EB8BT row 1 sits at iso[134], after DG4E84T).  TLINK emits
    per-module serially in RSP order, so no per-module FIXUPP ordering
    can produce that sequence - closure of the 56-row zone requires
    module-partition surgery (vendor-partition-matched carriers), a
    CEO-serial dispatch, NOT a restamp.  The manifest marks those stems
    status="frozen-serial" and the tool refuses to stamp them.

Modes:
  --gen-manifest  derive src2/skel27/order57_sites.json from
                  iso + cand + staged OBJs (RSP-order partition law);
                  deterministic, no boot, no .vm/ writes.
  (default)       host-side sim: stamp restamp stems in memory, render
                  both tables, md5 vs cand (model validation) and iso
                  (acceptance probe); self-verifies per skel43 laws
                  (image bytes identical, subrecord set identical,
                  order == manifest).  Idempotent: a stem already in
                  manifest sequence is skipped (fixed point).
  --outdir DIR    write stamped OBJs (scratch handoff for the CEO
                  staging window; the tool NEVER writes .vm/ itself).

Usage:
  python3 src2/skel27/order57_stamp.py --gen-manifest
  python3 src2/skel27/order57_stamp.py
  python3 src2/skel27/order57_stamp.py --outdir /tmp/seg57order/stamped
"""
import argparse, hashlib, json, os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "tools"))
sys.path.insert(0, HERE)
from fixdiff import load_ne          # import, never edited
import obj_gate                      # _rd_idx + parse_obj (module validity)

REC_FIXUPP = 0x9C
REC_LEDATA = 0xA0
REC_MODEND = 0x8A
MAX_FIX = 1016           # FIXUPP subrecord payload budget (skel43 law)
ORD57 = 57

DEFAULT_ISO = os.path.join(HERE, "..", "..", "iso_extract", "MAIN16.DLL")
DEFAULT_CAND = os.path.join(HERE, "..", "..", ".vm", "work", "SKEL27",
                            "MAIN16.DLL")
DEFAULT_OBJDIR = os.path.join(HERE, "..", "..", ".vm", "work", "SKEL27",
                              "OBJ")
DEFAULT_RSP = os.path.join(HERE, "S27CUT-A.RSP")
DEFAULT_MANIFEST = os.path.join(HERE, "order57_sites.json")


# ------------------------------------------------------- OMF primitives
# PORT of skel43/order_stamp.py (verbatim walk/parse/emit laws).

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


def walk_subrecords(body):
    """FIXUPP payload -> [(pos, end, mpo, fd, raw)].  PORT of the skel43
    023-R2 CONSERVATIVE walk law (byte-identical to obj_gate._rd_idx
    use): THREAD: bit7 clear = 1 B if bit6 else 2 B.  FIXUP: 3 + (frame
    byte iff frame-method in (0,1,2)) + 1 + (datum: 0 B if P (fd&4) else
    2 B)."""
    out = []
    q = 0
    n = len(body)
    while q < n:
        b0 = body[q]
        if not (b0 & 0x80):
            q += 1 if b0 & 0x40 else 2
            continue
        if q + 3 > n:
            return out
        fd = body[q + 2]
        fr = (fd >> 4) & 0xF
        T, targ = (fd >> 3) & 1, fd & 7
        p = q + 3
        if fr in (0, 1, 2):
            _d, p = obj_gate._rd_idx(body, p)
        if T == 0:
            _d, p = obj_gate._rd_idx(body, p)
        elif (targ & 3) != 3:
            p += 1
        p += 0 if fd & 4 else 2
        out.append((q, p, ((b0 & 3) << 8) | body[q + 1], fd, body[q:p]))
        q = p
    return out


def module_group_members(data):
    """DGROUP member segdef indices declared by this module's GRPDEF.
    Measured Borland entry law: 2-byte pairs [0xFF, segdef_idx]."""
    members = set()
    for t, b in parse_records(data):
        if t != 0x9A:
            continue
        rest = b[1:]                      # after grpname idx
        assert len(rest) % 2 == 0, "odd GRPDEF entries"
        for i in range(0, len(rest), 2):
            assert rest[i] == 0xFF, \
                f"GRPDEF entry byte 0x{rest[i]:02x} != 0xFF"
            members.add(rest[i + 1])
    return members


def module_subs(data, path="mod.OBJ", members=None):
    """[(segdef, member_k, mpo, fd, raw)] per module: member_k indexes
    the LEDATA records of that segdef (multi-member modules like
    XSAV027 contribute several DGROUP members).  members = optional
    GRPDEF DGROUP membership set; when given, only subs whose owning
    segdef is a member are returned (other ordinals' fixups live on
    non-member segdefs, e.g. C0D's segdef-1 code fixups)."""
    recs = parse_records(data)
    subs = []
    cur_seg = None
    seen = {}
    for t, b in recs:
        if t == REC_LEDATA:
            cur_seg = b[0]
            seen.setdefault(cur_seg, []).append(
                struct.unpack_from("<H", b, 1)[0])
        elif t == REC_FIXUPP:
            for _q0, _q1, mpo, fd, raw in walk_subrecords(b):
                if members is not None and cur_seg not in members:
                    continue
                subs.append((cur_seg, len(seen[cur_seg]) - 1, mpo, fd,
                             bytes(raw)))
    return subs


def module_image(data, lo, path="mod.OBJ"):
    """Concatenated LEDATA payload of a single-member cell + seg_idx."""
    recs = parse_records(data)
    first_data = next(i for i, (t, b) in enumerate(recs) if t == REC_LEDATA)
    rest = recs[first_data:]
    seg_idx = rest[0][1][0]
    img = bytearray()
    for t, b in rest:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", b, 1)[0]
            if off != len(img) and off - lo != len(img):
                raise SystemExit(
                    f"{path}: LEDATA gap: enum 0x{off:x} at 0x{len(img):x}")
            img += b[3:]
    return seg_idx, bytes(img)


def stamp(data, sites, lo, path="stamped.OBJ"):
    """PORT of skel43 order_stamp.stamp: sites [(soff, span)] SEGMENT
    offsets in ISO order.  Returns (newdata, norder).  Idempotence guard:
    the module's current subrecord sequence already == sites -> return
    (data, 0) unchanged (fixed point)."""
    sites = [(s - lo, sp) for s, sp in sites]
    # idempotence: current subrecord sequence == target sequence?
    # (walked mpos are cell-relative: fresh TASM enums and stamped
    # chunk-start enums are both 0 for these single-chunk cells)
    cur_seq = [m for (_seg, _k, m, _fd, _raw) in module_subs(data, path)]
    if cur_seq == [s for s, _sp in sites]:
        return data, 0
    recs = parse_records(data)
    first_data = next(i for i, (t, b) in enumerate(recs) if t == REC_LEDATA)
    pre, rest = recs[:first_data], recs[first_data:]
    seg_idx = rest[0][1][0]
    img = bytearray()
    for t, b in rest:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", b, 1)[0]
            if off != len(img) and off - lo != len(img):
                raise SystemExit(
                    f"{path}: LEDATA gap: enum 0x{off:x} at 0x{len(img):x}")
            img += b[3:]
    subs = []          # (abs site, raw); FIXUPP applies to most recent LEDATA
    cur_off = None
    for t, b in rest:
        if t == REC_LEDATA:
            off = struct.unpack_from("<H", b, 1)[0]
            cur_off = off - lo if off >= lo else off
            continue
        if t != REC_FIXUPP:
            continue
        if cur_off is None:
            raise SystemExit("FIXUPP before any LEDATA")
        for _q0, _q1, mpo, _fd, raw in walk_subrecords(b):
            subs.append((cur_off + mpo, raw))
    got = sorted(a for a, _r in subs)
    want = sorted(s for s, _sp in sites)
    if got != want:
        miss = [hex(x) for x in set(want) - set(got)][:4]
        extra = [hex(x) for x in set(got) - set(want)][:4]
        raise SystemExit(f"{os.path.basename(path)}: site set mismatch: "
                         f"missing {miss} extra {extra}")
    # chunking law (skel43): cuts only at desc-run block boundaries
    iso = sites
    blocks = []
    cur = [iso[0]]
    for a, b in zip(iso, iso[1:]):
        if b[0] < a[0]:
            cur.append(b)
        else:
            blocks.append(cur)
            cur = [b]
    blocks.append(cur)
    bounds = [0] + [min(s for s, _sp in blk) for blk in blocks[1:]] + \
        [len(img)]
    for a, b in zip(bounds, bounds[1:]):
        if b <= a:
            raise SystemExit("degenerate chunk bounds")
    fixed = [(bounds[k], bounds[k + 1], []) for k in range(len(blocks))]
    for soff, span in iso:
        for k in range(len(fixed)):
            if fixed[k][0] <= soff < fixed[k][1]:
                fixed[k][2].append((soff, span))
                break
        else:
            raise SystemExit(f"record 0x{soff:x} outside chunk plan")
    raw_by_abs = dict(subs)
    out = bytearray()
    out += emit_records(pre)
    for start, end, recs_b in fixed:
        body = bytes(img[start:end])
        # enum = START (cell-relative): TLINK places each LEDATA at the
        # running segment base (contribution-relative law).
        out += emit_records([[REC_LEDATA, bytes([seg_idx]) +
                              struct.pack("<H", start) + body]])
        cur = bytearray()
        for soff, span in recs_b:
            raw = raw_by_abs[soff]
            b0 = raw[0]
            mpo = soff - start
            nb = bytes([(b0 & 0xFC) | ((mpo >> 8) & 3), mpo & 0xFF]) + raw[2:]
            if len(cur) + len(nb) > MAX_FIX:
                out += emit_records([[REC_FIXUPP, bytes(cur)]])
                cur = bytearray()
            cur += nb
        if cur:
            out += emit_records([[REC_FIXUPP, bytes(cur)]])
    tail = [r for r in rest if r[0] not in (REC_LEDATA, REC_FIXUPP)]
    out += emit_records(tail)
    return bytes(out), len(sites)


# ------------------------------------------------------- manifest / sim

def rsp_order(rsp_path):
    """Module order from the TLINK response file (link order)."""
    order = []
    for line in open(rsp_path):
        line = line.strip()
        if not line or line.startswith("/"):
            continue
        for tok in line.replace("+", " ").replace(",", " ").split():
            if tok.upper().endswith(".OBJ"):
                order.append(tok.replace("\\", "/").split("/")[-1][:-4])
    return order


def table_bytes(recs):
    """[WORD count][count x 8B records] - the NE fixup-table byte stream."""
    return struct.pack("<H", len(recs)) + b"".join(
        bytes.fromhex(r["raw"].replace(" ", "")) for r in recs)


def masked_member_payloads(data, members):
    """[(segdef, payload, mask)] for DGROUP-member LEDATA of a module
    (contiguous chunks per member; fixup operand bytes masked)."""
    recs = parse_records(data)
    chunks = {}                      # segdef -> [(enum, bytes)]
    for t, b in recs:
        if t == REC_LEDATA:
            chunks.setdefault(b[0], []).append(
                (struct.unpack_from("<H", b, 1)[0], b[3:]))
    out = []
    for seg in sorted(chunks):
        if seg not in members:
            continue
        buf = bytearray()
        for off, d in chunks[seg]:
            if off != len(buf):
                raise SystemExit("LEDATA hole")
            buf += d
        out.append((seg, bytes(buf)))
    return out


def masked_match_at(img, payload, mask_spans, lo):
    """True iff payload matches img at base lo with mask_spans
    (start, len) bytes free (TLINK patch sites)."""
    if lo < 0 or lo + len(payload) > len(img):
        return False
    for j, pb in enumerate(payload):
        if any(s <= j < s + n for s, n in mask_spans):
            continue
        if img[lo + j] != pb:
            return False
    return True


def gen_manifest(a):
    """RSP-order partition law + iso targeting + status classification."""
    iso = load_ne(a.iso, ORD57)
    cand = load_ne(a.cand, ORD57)
    irecs, crecs = iso["recs"], cand["recs"]
    assert len(irecs) == 135 and len(crecs) >= 135, \
        f"ord-57 counts {len(irecs)}/{len(crecs)} (iso 135, cand >= 135)"
    # multiset law (fixdiff --ord 57 +0/135): per-site record equality
    iso_by_site = {r["soff"]: r for r in irecs}
    assert len(iso_by_site) == 135, "iso sites not unique"
    # 138-row state (boot-19+, O8 LEDGER16 T0): the 3 new O8 cells' stub
    # POINTER rows ride shared seats (0x4a8e/92/96) with iso-form rows =
    # FOREIGN rows (readout 019); consumed positionally by the O8 stems.
    iso_raw_at = {}
    for r in irecs:
        iso_raw_at.setdefault(r["soff"], set()).add(r["raw"])
    foreign = sum(1 for r in crecs if r["soff"] not in iso_by_site)
    assert len(crecs) == 135, f"cand table {len(crecs)} != 135"

    order = rsp_order(a.rsp)
    stems = {}
    excluded = []
    pos = 0
    serial = 0
    iso_sites = {r["soff"] for r in irecs}
    seg_img = iso["seg"]
    for stem in order:
        p = os.path.join(a.objdir, stem + ".OBJ")
        if not os.path.exists(p):
            continue
        data = open(p, "rb").read()
        members = module_group_members(data)
        subs = module_subs(data, p, members) if members else []
        if not subs:
            continue
        rows = crecs[pos:pos + len(subs)]
        assert len(rows) == len(subs), f"{stem}: row budget {len(rows)}"
        # CONTRIBUTOR LAW (per-member lo constancy): a seg-57
        # contributor's rows sit at lo + mpo with ONE lo per member.
        # GRPDEF members TLINK did not give table rows fail here and
        # are excluded, never mis-consumed.  FILES is the measured
        # case: its '_DATA' merges into DGROUP at 0x4016 (payload
        # present, fixup-masked match at 0x4016, readout 011 sec.w)
        # but its 5 M17 SEGDEF-self links produce NO NE rows (no iso
        # rows at 0x4028..0x4078); its descending mpos against the
        # ascending row run break constancy at row 2.
        los = {}
        ok = True
        for (seg, k, mpo, fd, raw), r in zip(subs, rows):
            if r["soff"] not in iso_sites:
                continue  # stub POINTER row of THIS stem (019): rides
                #          along, contributes no iso targeting
            lo = r["soff"] - mpo
            key = (seg, k)
            if key in los and los[key] != lo:
                ok = False
                break
            los[key] = lo
        if not ok:
            excluded.append(stem)
            continue
        pos += len(subs)
        for r in rows:
            assert r["f1"] == 3 and r["f2"] == 0, \
                f"{stem}: site 0x{r['soff']:04x}: unexpected record form " \
                f"f1={r['f1']} f2={r['f2']} (lane law: st3 alg0 only)"
        # ANCHOR (image law): each member's LEDATA payload must match
        # the seg-57 image at its consumption lo, fixup operands
        # masked (those bytes are TLINK's, not the module's).
        pays = dict((s, b) for s, b in
                    masked_member_payloads(data, members))
        mpos_by_member = {}
        for (seg, k, mpo, fd, raw) in subs:
            mpos_by_member.setdefault(seg, []).append(mpo)
        for seg, mps in mpos_by_member.items():
            if (seg, 0) not in los:
                continue  # stub-only member: no iso rows, anchor n/a
            lo = los[(seg, 0)]
            assert masked_match_at(seg_img, pays[seg],
                                   [(m, 4) for m in mps], lo), \
                f"{stem}: member {seg} payload mismatch at lo 0x{lo:04x}"
        members_list = sorted(los)
        lo_main = min(los.values()) if los else 0
        cand_sites = [r["soff"] for r in rows]
        # iso positions of this module's rows (by site ownership)
        mod_sites = {r["soff"] for r in rows}
        iso_positions = sorted(
            i for i, r in enumerate(irecs) if r["soff"] in mod_sites)
        serial_positions = list(range(serial, serial + len(subs)))
        serial += len(subs)
        if not iso_positions:
            contiguous, aligned = True, False
        else:
            contiguous = len(iso_positions) == \
                iso_positions[-1] - iso_positions[0] + 1
            aligned = iso_positions == serial_positions
        if not iso_positions:
            status = "stub-foreign"
        elif contiguous and aligned:
            status = "restamp"
        else:
            status = "frozen-serial"
        # target order: iso slice order (site sequence as iso emits them)
        target_sites = [irecs[i]["soff"] for i in iso_positions]
        stems[stem] = {
            "lo": lo_main,
            "members": [{"segdef": seg, "k": k, "lo": los[(seg, k)]}
                        for seg, k in members_list],
            "n": len(subs),
            "status": status,
            "sites": [{"soff": s, "span": 4} for s in target_sites],
            "cand_order": cand_sites,
            "iso_positions": iso_positions,
            "serial_positions": serial_positions,
            "contiguous": contiguous,
        }
    assert pos == 135, f"partition consumed {pos} != 135 rows"

    # the named pair (readout-009 lane spec) - measured: zero FIXUPPs
    for stem in ("DG3674T", "DG38CBT"):
        p = os.path.join(a.objdir, stem + ".OBJ")
        subs = module_subs(open(p, "rb").read(), p) if os.path.exists(p) \
            else []
        seg_idx, img = module_image(open(p, "rb").read(),
                                    0x3674 if stem == "DG3674T"
                                    else 0x38CB, p)
        stems[stem] = {
            "lo": 0x3674 if stem == "DG3674T" else 0x38CB,
            "members": [{"segdef": seg_idx, "k": 0,
                         "lo": 0x3674 if stem == "DG3674T" else 0x38CB}],
            "n": len(subs),
            "status": "noop",
            "sites": [],
            "cand_order": [],
            "iso_positions": [],
            "serial_positions": [],
            "contiguous": True,
        }

    man = {
        "ordinal": ORD57,
        "law": "readout-009 sec.6 lane SEG57ORDER; RSP-order x per-module "
               "FIXUPP partition (TLINK pass-through, 080 sec.2); "
               "contributor test = per-member lo constancy (site - mpo) "
               "against the cand rows + fixup-masked member-payload "
               "anchor at lo in the seg-57 image; status restamp = iso "
               "slice contiguous AND at the module's serial interval; "
               "frozen-serial = vendor-partition interleave, unreachable "
               "by per-module restamp (readout 011 sec.w)",
        "counts": {"iso": len(irecs), "cand": len(crecs)},
        "excluded_grpdef_members": excluded,
        "stems": stems,
    }
    with open(a.manifest, "w") as f:
        json.dump(man, f, indent=1)
        f.write("\n")
    print(f"manifest {a.manifest}: {len(stems)} stems, "
          f"{sum(1 for s in stems.values() if s['status'] == 'restamp')} "
          f"restamp / "
          f"{sum(1 for s in stems.values() if s['status'] == 'frozen-serial')}"
          f" frozen-serial / "
          f"{sum(1 for s in stems.values() if s['status'] == 'noop')} noop"
          f"; excluded GRPDEF-member non-contributors: "
          f"{excluded or 'none'}")
    return man


def simulate(a):
    """Host-side TLINK-emission sim: stamp restamp stems in memory,
    render both tables, md5 vs cand (validation) + iso (probe)."""
    iso = load_ne(a.iso, ORD57)
    cand = load_ne(a.cand, ORD57)
    man = json.load(open(a.manifest))
    stems = man["stems"]

    # per-site row bytes (multiset law: iso row == cand row per site)
    cand_by_site = {r["soff"]: bytes.fromhex(r["raw"].replace(" ", ""))
                    for r in cand["recs"]}
    iso_by_site = {r["soff"]: bytes.fromhex(r["raw"].replace(" ", ""))
                   for r in iso["recs"]}
    shared = set(iso_by_site) & set(cand_by_site)   # 019: 3 stub seats
    assert len(shared) == 132, f"shared sites {len(shared)} != 132"
    assert all(cand_by_site[s] == iso_by_site[s] for s in shared), \
        "per-site row equality broken"

    # model validation: render the UNSTAMPED staged OBJs -> serial table
    serial_sites = []
    for stem, info in stems.items():
        if info["status"] == "noop":
            continue
        serial_sites += info["cand_order"]
    assert len(serial_sites) == len(cand["recs"]), \
        f"serial render {len(serial_sites)} != {len(cand['recs'])}"
    pre = table_bytes_raw([cand_by_site[s] for s in serial_sites])
    md5_cand = hashlib.md5(
        table_bytes(cand["recs"])).hexdigest()
    ok_pre = pre == open(a.cand, "rb").read()[cand["table_off"]:
                                             cand["table_off"] +
                                             2 + 8 * len(cand["recs"])]
    print(f"sim: serial render (staged OBJs, RSP x subrecord order) == "
          f"cand seg-57 table: {ok_pre} (md5 {hashlib.md5(pre).hexdigest()}"
          f" vs cand {md5_cand})")

    # stamp restamp stems (insertion order = RSP link order: the
    # post-stamp table is the TLINK serial emission, so the per-stem
    # slices MUST concatenate in link order, not name order)
    post_sites = []
    for stem, info in stems.items():
        if info["status"] == "restamp":
            p = os.path.join(a.objdir, stem + ".OBJ")
            data = open(p, "rb").read()
            sites = [(s["soff"], s.get("span", 4)) for s in info["sites"]]
            lo = info["lo"]
            new, n = stamp(data, sites, lo, p)
            if n == 0:
                print(f"  {stem}: already in iso sequence (idempotent skip)")
            else:
                # self-verify (skel43 laws): reparse, image identical,
                # subrecord set identical, order == manifest
                pr = p + ".s57probe"
                open(pr, "wb").write(new)
                try:
                    obj_gate.parse_obj(pr)
                except Exception as e:
                    os.unlink(pr)
                    raise SystemExit(f"{stem}: post-parse FAILED: {e}")
                os.unlink(pr)
                _seg, img0 = module_image(data, lo, p)
                _seg2, img1 = module_image(new, lo, p)
                assert img0 == img1, f"{stem}: image bytes changed"
                subs0 = module_subs(data, p)
                subs1 = module_subs(new, p)
                assert sorted(r for *_x, r in subs0) == \
                    sorted(r for *_x, r in subs1), \
                    f"{stem}: subrecord set changed"
                seq = [lo + m for (_s, _k, m, _f, _r) in subs1]
                assert seq == [s["soff"] for s in info["sites"]], \
                    f"{stem}: stamped order != manifest"
                print(f"  {stem}: restamped {n} records in iso sequence")
            if a.outdir:
                os.makedirs(a.outdir, exist_ok=True)
                open(os.path.join(a.outdir, stem + ".OBJ"), "wb").write(new)
            post_sites += [s["soff"] for s in info["sites"]]
        else:
            post_sites += info["cand_order"]
            if info["status"] == "frozen-serial":
                print(f"  {stem}: FROZEN-SERIAL - iso positions "
                      f"{info['iso_positions']} vs serial "
                      f"{info['serial_positions'][:4]}"
                      f"{'...' if len(info['serial_positions']) > 4 else ''}"
                      f" (vendor-partition interleave; not stamped)")
    post = table_bytes_raw([cand_by_site[s] for s in post_sites])
    md5_iso = hashlib.md5(table_bytes(iso["recs"])).hexdigest()
    md5_post = hashlib.md5(post).hexdigest()
    iso_tab = table_bytes(iso["recs"])
    rows_post = [post[2 + 8 * i:10 + 8 * i] for i in range(135)]
    rows_iso = [iso_tab[2 + 8 * i:10 + 8 * i] for i in range(135)]
    row_ties = sum(1 for x, y in zip(rows_post, rows_iso) if x == y)
    # slice proof: the 5 restamp stems' serial intervals are iso-exact
    pref = 79
    md5_pref_post = hashlib.md5(post[:2 + 8 * pref]).hexdigest()
    md5_pref_iso = hashlib.md5(iso_tab[:2 + 8 * pref]).hexdigest()
    print(f"sim: post-stamp seg-57 table md5 {md5_post} vs iso {md5_iso} "
          f"(cand {md5_cand})")
    print(f"sim: ROW ties vs iso: {row_ties}/135 "
          f"(serial prefix [0..{pref}) md5 {md5_pref_post} "
          f"{'== iso prefix' if md5_pref_post == md5_pref_iso else '!= iso ' + md5_pref_iso})")
    if md5_post == md5_iso:
        print("ACCEPTANCE: post-stamp table == iso seg-57 table (md5 tie)")
        return 0
    print("ACCEPTANCE: NOT MET - 56-row vendor-partition wall "
          "(readout 011 sec.w); closure requires module-partition "
          "surgery (CEO-serial dispatch), not a FIXUPP restamp")
    return 2


def table_bytes_raw(rows):
    return struct.pack("<H", len(rows)) + b"".join(rows)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--gen-manifest", action="store_true")
    ap.add_argument("--iso", default=DEFAULT_ISO)
    ap.add_argument("--cand", default=DEFAULT_CAND)
    ap.add_argument("--objdir", default=DEFAULT_OBJDIR)
    ap.add_argument("--rsp", default=DEFAULT_RSP)
    ap.add_argument("--manifest", default=DEFAULT_MANIFEST)
    ap.add_argument("--outdir", default=None,
                    help="write stamped OBJs here (NEVER .vm/)")
    ap.add_argument("--stem", action="append", default=[])
    a = ap.parse_args()
    if a.gen_manifest:
        man = gen_manifest(a)
        if a.stem:
            keep = {s[:-4] if s.endswith(".OBJ") else s for s in a.stem}
            man["stems"] = {k: v for k, v in man["stems"].items()
                            if k in keep}
        return 0
    return simulate(a)


if __name__ == "__main__":
    sys.exit(main())
