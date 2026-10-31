#!/usr/bin/env python3
"""x660d_build.py — ticket 003-exe-f1-39 cell assembler (lane
ExeF1a): F1-39 = THE ORD-39 TAKE (the atlas-gap twin batch).
TAKE = ord 39 (SEG39C) per the bespoke-scope batch order + the
resume kit (fresh ground truth re-measured this round by
.omc/instruments/gt_f1_39.py, ALL GREEN): len HH16 2,879 /
UNLOCK 2,879 (delta +0 — THE ATLAS-GAP TWIN: content differs in
masked clusters, lens equal, ONE local -54/+54 staircase pair,
sum +0); fixups 52/52, all st3, all 52 sites
cross-seg; fixup tables BYTE-IDENTICAL (record-run md5
edb3051742 both sides); fn starts 21/21 EQUAL (all class 1E,
full list 0x0000 0x0041 0x0079 0x00aa 0x020e 0x0449 0x0577
0x061d 0x06c2 0x0779 0x0814 0x0832 0x0987 0x099f 0x09b6 0x09cd
0x0a12 0x0a4a 0x0a62 0x0a9c 0x0ad6); mint census 21 shared +
0/0 per-side; self-9a 0/0; IMP umbrellas @OpIMP_0002/@OpIMP_0003
already landed; the ord is NOT in the 38/43 wired set — the RSPs
hold the S43PB4 pad (SEG39C-only coverage, the twin row) at DEF
ordinal 39 — NO SUBSTITUTION.
Port of x660c_build.py (W-10c) with THE F1-39 DELTAS: ORDS=(39,);
MINT_CENSUS 39 = (21, 0, 0) (starts EQUAL — the lightest mint
load of the relay band); RETIRE_COUNTS 39 = 2 (the standing
@Op39_0079/@Op39_0832 scaffolds, demanded by wired cells
H0A76F9B/U0A76F9B and H0C19FDA/U0BD1F92; offsets starts[2] and
starts[11], tool-verified fn starts); EXPECTED_STEPS 0 (assert
len(steps)==0); the S43PB4 RETIREMENT (SEG39C only coverage;
the chain slots between the SEG38C chain's last cell H23C1674
and the SEG40C chain's first cell H000006A — S43H16.RSP line
154, UNL twin); own-orb demand 11 distinct names (7 covered:
@Op1_{14f8,156c,41cb}, @Op22_04ae, @Op29_0e17, @OpIMP_0002,
@OpIMP_0003; 4 to mint: @Op17_0487, @Op17_04e9, @Op17_0545,
@Op37_0ddd).
All W-10a/b/c laws UNCHANGED: per-side spans/cuts, relay mint
law, length-equality gate, fold law (zero parks), DEAD-TILE
SPLIT LAW per side, refuse-overwrite, DB-verbatim.
Per-binary bodies via /tmp/p2m.py gen (NOT mutated).
"""
import hashlib
import os
import re
import subprocess
import sys

sys.path.insert(0, "/tmp")
import p2m

SK43 = "decomp/skel43"
LAW = ("; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; "
       "gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-f1-39, "
       "org run 20261027-1100, lane ExeF1a. THE RELAY LAW: per-side "
       "chains, per-binary length-equality gate (readout 003-relay-"
       "scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).")

ORDS = (39,)
BAND = {o: "relay" for o in ORDS}

# the fold law's measured precondition per ord PER SIDE (assert-
# locked; measured by .omc/instruments/gt_f1_39.py this round:
# ord 39 self-9a parks 0/0 — zero 9a-ff-ff-00-00 sites).
EXPECTED_SELF = {39: {"HH16": 0, "UNLOCK": 0}}

# the atlas-gap law: the twin segments' shift staircase is ONE
# local canceling pair (measured by the relay_scope.py law this
# round: -54@0x04aa +54@0x0559, sum +0 — lens equal, all other
# regions byte-aligned in place; assert-locked EXACT list).
EXPECTED_STEPS = {39: [(-54, 0x04AA), (54, 0x0559)]}

# the relay mint census (assert-locked; gt_f1_39.py):
# (shared starts, only-H, only-U) per ord — starts EQUAL both sides.
MINT_CENSUS = {39: (21, 0, 0)}

# the standing EXT43 scaffold set that retires this round (asserted
# against the live file; both offsets tool-verified walked fn starts
# on every demanding side — starts[2]/starts[11], EQUAL both sides;
# retirement needs no DEBT_KEEP).
RETIRE_COUNTS = {39: 2}
DEBT_KEEP = {}

WIRE = {
    39: ("(this chain slots exactly where the S43PB4 pad was - "
         "between the SEG38C chain's last cell (H23C1674) and the "
         "SEG40C chain's first cell (H000006A); ticket 003-exe-f1-39, "
         "the S43PB4 retirement - SEG39C was its only coverage (the "
         "twin row); DEF ordinal 39 by first appearance)"),
}

GEN_CACHE = {}
SPANS = {}      # (tag, ordn) -> (starts, spans)
FORCED_CUTS = {}  # (tag, ordn) -> set of split points
MINTS = {}      # (tag, ordn) -> sorted list of fn starts (the side's publics)


def walk(tag, ordn):
    """Per-side span walk (the relay law: each side cuts at its OWN
    walked fn starts; correspondence is by chain index)."""
    key = (tag, ordn)
    if key in SPANS:
        return SPANS[key]
    seg = p2m.getseg(tag, ordn)
    raw, _ = p2m.walk_hh(seg["data"])
    spans = []
    prev = 0
    for s, cls in raw:
        if s < prev:
            continue
        e, kind = p2m.end_of_fn(seg["data"], s, cls == "N")
        spans.append((s, e))
        prev = e
    starts = sorted({s for s, _ in raw})
    SPANS[key] = (starts, spans)
    return SPANS[key]


def clusters_masked(tag_a, tag_b, ordn):
    """Masked twin-delta clusters, PER-SIDE masks (the fixdelta law):
    each side's fixup windows masked at that side's offsets."""
    ha = p2m.getseg(tag_a, ordn)
    ub = p2m.getseg(tag_b, ordn)
    mask = set()
    for seg in (ha, ub):
        for soff, flg, tgt in seg["fixups"]:
            for o in range(max(0, soff - 1), min(len(seg["data"]),
                                                 soff + 3)):
                if o < len(ha["data"]):
                    mask.add(o)
    diffs = [i for i in range(min(len(ha["data"]), len(ub["data"])))
             if ha["data"][i] != ub["data"][i] and i not in mask]
    out = []
    prev = -10
    for i in diffs:
        if i - prev > 8:
            out.append([i, i + 1])
        else:
            out[-1][1] = i + 1
        prev = i
    return len(diffs), out



HDR_CACHE = {}  # ord-level header texts (relay_text/census_line/
# debt_text/staircase are lo/hi-INDEPENDENT: the tiler probes
# lines_of() ~10x per boundary - re-diffing the two 27-KB segments
# per probe (difflib quadratic) is the cost blowup; memoized per
# key; the texts stay EXACT (same functions, same inputs).


def _cached(key, fn):
    if key not in HDR_CACHE:
        HDR_CACHE[key] = fn()
    return HDR_CACHE[key]

def staircase(ordn):
    return _cached(("stair", ordn), lambda: _staircase(ordn))


def _staircase(ordn):
    """The shift staircase (the relay_scope.py law VERBATIM: difflib
    exact alignment, non-matching regions merged at <8 B; steps =
    merged regions with len delta != 0, cumulative)."""
    ha = p2m.getseg("HH16", ordn)["data"]
    ub = p2m.getseg("UNLOCK", ordn)["data"]
    import difflib
    sm = difflib.SequenceMatcher(None, ha, ub, autojunk=False)
    blocks = [m for m in sm.get_matching_blocks() if m.size > 0]
    gaps = []
    pa = pb = 0
    for m in blocks:
        if m.a > pa or m.b > pb:
            gaps.append([pa, m.a, pb, m.b])
        pa, pb = m.a + m.size, m.b + m.size
    if pa < len(ha) or pb < len(ub):
        gaps.append([pa, len(ha), pb, len(ub)])
    merged = []
    for g in gaps:
        if merged and (g[0] - merged[-1][1]) < 8:
            merged[-1][1], merged[-1][3] = g[1], g[3]
        else:
            merged.append(g)
    total = 0
    steps = []
    for a1, a2, b1, b2 in merged:
        d = (a2 - a1) - (b2 - b1)
        total += d
        if d:
            steps.append((d, a2))
    assert total == len(ha) - len(ub), (ordn, total)
    return steps, merged


def wrap(prefix, words, width=74):
    lines, cur = [], prefix
    for w in words:
        if len(cur) + 1 + len(w) > width:
            lines.append(cur)
            cur = "; " + " " * 8 + w
        else:
            cur += (" " if not cur.endswith("; ") else "") + w
    lines.append(cur)
    return lines


def _wrap_str(text, width=74):
    """Wrap one long '; '-prefixed sentence into comment lines (the
    wrap() continuation form)."""
    words = text.split()
    lines, cur = [], "; " + words[0] + " " + words[1]
    for w in words[2:]:
        if len(cur) + 1 + len(w) > width:
            lines.append(cur)
            cur = "; " + " " * 8 + w
        else:
            cur += " " + w
    lines.append(cur)
    return lines


def relay_text(ordn):
    return _cached(("relay", ordn), lambda: _relay_text(ordn))


def _relay_text(ordn):
    h = p2m.getseg("HH16", ordn)
    u = p2m.getseg("UNLOCK", ordn)
    hs, hsp = walk("HH16", ordn)
    us, usp = walk("UNLOCK", ordn)
    steps, _ = staircase(ordn)
    nb, ncl = clusters_masked("HH16", "UNLOCK", ordn)
    st = ("; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py "
          "law + the relay_scope.py exact alignment): len HH16 "
          f"{h['len']:,} / UNLOCK {u['len']:,} (delta "
          f"{h['len'] - u['len']:+d}); fn counts {len(hsp)}/{len(usp)} "
          "EQUAL, span tables PER BINARY (correspondence by chain "
          "index); fixup tables "
          f"{len(h['fixups'])}/{len(u['fixups'])} records; the size "
          "difference is a per-ord shift staircase of "
          f"{len(steps)} localized step events "
          + " ".join(f"{d:+d}@0x{a:04x}" for d, a in steps)
          + f"; masked non-fixup twin delta {nb} B in {ncl} clusters.")
    lines = _wrap_str(st)
    if ordn == 39:
        lines.append(
            "; ord-39 SPEC NOTE (ticket 003-exe-f1-39, the "
            "atlas-gap twin): len delta +0 - the shift staircase is "
            "ONE local canceling pair (-54@0x04aa +54@0x0559, sum "
            "+0; assert-locked) - a LOCAL reorder inside one fn; "
            "everywhere else the twins are byte-aligned in place "
            "and differ in content only (masked non-fixup clusters "
            "above); fn starts 21/21 EQUAL (all class 1E) - the "
            "lightest mint load of the relay band (21 shared + "
            "0/0 per-side); all 52 st3 sites cross-seg; IMP rows "
            "ride the landed @OpIMP umbrellas "
            "(@OpIMP_0002/@OpIMP_0003).")
    lines.append(
        "; H bodies from HH16 bytes, U bodies from UNLOCK bytes "
        "(per-side cells, DB-verbatim from each binary's own iso "
        "window; EMITTED cross-segment rows carry that side's "
        "targets - the EXT43 union covers H u U).")
    return "\n".join(lines)


def debt_text(tag, ordn):
    return _cached(("debt", tag, ordn), lambda: _debt_text(tag, ordn))


def _debt_text(tag, ordn):
    seg = p2m.getseg(tag, ordn)
    data = seg["data"]
    by = {}
    st5 = 0
    self9 = []
    impmods = {}
    for soff, flg, tg in seg["fixups"]:
        if (flg & 7) == 3 and soff >= 1 and data[soff - 1] == 0x9A:
            if tg[0] == ordn:
                self9.append(soff - 1)
            elif tg[0] == 1:
                by["(1,*) CRT"] = by.get("(1,*) CRT", 0) + 1
            else:
                by[f"({tg[0]},*)"] = by.get(f"({tg[0]},*)", 0) + 1
        elif (flg & 7) == 5:
            st5 += 1
        if tg[0] == "IMP":
            impmods[tg[1]] = impmods.get(tg[1], 0) + 1
    imp = sum(impmods.values())
    side = "HH16" if tag == "HH16" else "UNLOCK"
    assert len(self9) == EXPECTED_SELF[ordn][side], \
        f"ord {ordn} {side}: self 9a count {len(self9)} != measured " \
        f"{EXPECTED_SELF[ordn][side]} (the fold law parks them RAW - " \
        f"fold_park)"
    nb = ", ".join(f"{k} x{v}" for k, v in sorted(by.items()))
    crt = ("landed CRT band via EXT43 @Op1_* scaffolds; "
           if "(1,*) CRT" in by else "")
    imps = ("; IMP:x" + str(imp) + " -> @OpIMP umbrellas (IMPORT#" +
            "/#".join(str(m) for m in sorted(impmods)) + " band, " +
            str(len(impmods)) + " modref, landed, no IMPORT.LIB rows)"
            if imp else "; IMP: none")
    own = ("; this round's real publics retire the @Op" + str(ordn) +
           "_* set (x" + str(RETIRE_COUNTS[ordn]) + ")")
    folds = (f"; {len(self9)} self 9a far-calls PARKED RAW (the fold "
             "law: TLINK same-seg far-call fold defeats EMITTED, the "
             "W-3 ord-10 precedent)" if self9 else
             "; ZERO self 9a far-calls (no fold sites)")
    return ("; DEBT CLASSES (" + ("HH16" if tag == "HH16" else "UNL") +
            " side): st3 -> " + nb + " (" + crt +
            "neighbor providers = EXT43 scaffolds" +
            own + ")" + imps + "; " + folds +
            f"; st5 x{st5} imm-lits (target-true, EXE DGROUP cutover "
            "rebind).")


def cellname(prefix, lo, hi):
    s = f"{lo:04x}{hi:x}"
    while len(s) > 7:
        s = s[1:]
    return f"{prefix}{s.upper()}"


def census_line(ordn):
    return _cached(("census", ordn), lambda: _census_line(ordn))


def _census_line(ordn):
    h = p2m.getseg("HH16", ordn)
    u = p2m.getseg("UNLOCK", ordn)
    hs, hsp = walk("HH16", ordn)
    us, usp = walk("UNLOCK", ordn)
    assert len(hsp) == len(usp), \
        f"ord {ordn}: fn-count gate FAIL {len(hsp)} vs {len(usp)} " \
        "(walk artifact or genuine divergence - stop and bisect " \
        "before authoring, relay spec gate 2)"
    fnb_h = sum(e - s for s, e in hsp)
    fnb_u = sum(e - s for s, e in usp)

    def runs_of(spans, n):
        out = []
        pos = 0
        for s, e in spans:
            if s > pos:
                out.append((pos, s))
            pos = e
        if pos < n:
            out.append((pos, n))
        return out

    rh, ru = runs_of(hsp, h["len"]), runs_of(usp, u["len"])
    rnb_h = sum(e - s for s, e in rh)
    rnb_u = sum(e - s for s, e in ru)

    def stype_counts(seg):
        bys = {}
        for s, f, g in seg["fixups"]:
            k = p2m.stype(f)
            bys[k] = bys.get(k, 0) + 1
        return " / ".join(f"{k} {v}" for k, v in sorted(bys.items()))

    return ("; Segment census: fns "
            f"{len(hsp)}/{len(usp)} EQUAL count, span tables per "
            f"binary (H fn {fnb_h:,} B + runs {rnb_h:,}; U fn "
            f"{fnb_u:,} B + runs {rnb_u:,}; checksum-true both); "
            f"fixups {len(h['fixups'])} H / {len(u['fixups'])} U; "
            f"by-stype H {stype_counts(h)}; U {stype_counts(u)}. "
            "THE RELAY LAW (readout 003-relay-scope): same function "
            "set re-laid-out per binary; per-side cells + the "
            "per-binary length-equality gate.")


def gen_body(tag, ordn, lo, hi):
    key = (tag, ordn, lo, hi)
    if key in GEN_CACHE:
        return GEN_CACHE[key]
    r = subprocess.run(
        [sys.executable, "/tmp/p2m.py", "gen", tag, str(ordn),
         hex(lo), hex(hi), "X"],
        capture_output=True, text=True, check=True)
    lines = r.stdout.splitlines()
    assert lines[0].startswith("; BODY"), lines[0]
    GEN_CACHE[key] = lines[1:]
    return GEN_CACHE[key]


def parse_gen(lines):
    extrns, debts, body = [], [], []
    for ln in lines:
        if ln.startswith("; EXTRN demanded:"):
            names = ln.split(":", 1)[1].strip()
            extrns = [n for n in names.split(", ") if n and n != "none"]
        elif ln.startswith(";   0x"):
            debts.append(ln)
        elif ln.startswith("; DEBT rows:"):
            pass
        else:
            body.append(ln)
    return extrns, debts, body


def fold_park(tag, ordn, lo, body, extrns):
    """The fold law: self-target 9a calls park RAW. Rewrites
    'CALL FAR PTR @Op<ord>_xxxx$qnv' lines whose target seg == ord into
    DB rows of the iso bytes, and drops now-unused EXTRNs."""
    seg = p2m.getseg(tag, ordn)
    data = seg["data"]
    selfpat = re.compile(
        r"^        CALL    FAR PTR @Op%d_([0-9a-f]{4})\$qnv"
        r"(\s+; 0x([0-9a-f]{4}) .*)$" % ordn)
    out = []
    dropped = set()
    n_parked = 0
    for ln in body:
        m = selfpat.match(ln)
        if m:
            site = int(m.group(3), 16)
            tgt = int(m.group(1), 16)
            assert data[site] == 0x9A, f"fold site 0x{site:04x} not 9a"
            raw = data[site:site + 5]
            assert raw == bytes.fromhex("9affff0000"), \
                f"fold site 0x{site:04x} unexpected bytes {raw.hex()}"
            b = ", ".join(f"0{x:02x}h" for x in raw)
            out.append(
                f"        DB {b:<38} ; 0x{site:04x} {raw.hex(' ')} - "
                f"st3 -> ({ordn},0x{tgt:04x}) PARKED RAW (TLINK "
                "same-seg far-call fold defeats EMITTED)")
            dropped.add(f"@Op{ordn}_{m.group(1)}$qnv")
            n_parked += 1
        else:
            out.append(ln)
    kept = []
    for e in extrns:
        if e in dropped and not any(
                f"CALL    FAR PTR {e}" in ln for ln in out):
            continue
        kept.append(e)
    return out, kept, n_parked


def cell_text(tag, ordn, lo, hi):
    """The EXACT final cell text (the tiler's line model is this
    function — no approximation)."""
    binname = "HH16.EXE" if tag == "HH16" else "UNLOCK.EXE"
    prefix = "H" if tag == "HH16" else "U"
    segname = f"SEG{ordn:02d}C"
    seg = p2m.getseg(tag, ordn)
    extrns, debts, body = parse_gen(gen_body(tag, ordn, lo, hi))
    body, extrns, _ = fold_park(tag, ordn, lo, body, extrns)
    mints = [o for o in MINTS[(tag, ordn)] if lo <= o < hi]
    mint_names = {f"@Op{ordn}_{o:04x}$qnv" for o in mints}
    clash = mint_names & set(extrns)
    if clash:
        raise AssertionError(f"{tag} ord {ordn} [0x{lo:04x},0x{hi:04x}): "
                             f"same-cell EXTRN∩PUBLIC {sorted(clash)}")
    patched = []
    for ln in body:
        patched.append(ln)
        m = re.match(r"^FN([0-9a-f]{4}):$", ln)
        if m and int(m.group(1), 16) in mints:
            off = int(m.group(1), 16)
            patched.append(
                f"@Op{ordn}_{off:04x}$qnv:                          "
                f"; = FN{m.group(1).upper()} (the {segname} wiring "
                "public, relay mint law)")
    if len(patched) != len(body) + len(mints):
        raise AssertionError(
            f"{tag} ord {ordn} [0x{lo:04x},0x{hi:04x}): mint offsets "
            "not all at FN labels")
    publics = [f"@Op{ordn}_{o:04x}$qnv" for o in sorted(mints)]
    zone = seg["data"][lo:hi]
    nfix = sum(1 for s, f, g in seg["fixups"] if lo <= s < hi)
    parity = "BYTE" if lo & 1 else "WORD"
    hdr = [
        f"; {cellname(prefix, lo, hi)}.ASM - {binname} ord-{ordn} "
        f"cell [0x{lo:04x},0x{hi:04x}) ({hi - lo} B of {seg['len']}; "
        f"seg {ordn} gid 0x{0x1000 + 8 * (ordn - 1):04x}, "
        f"{BAND[ordn]} band; the {prefix}-side chain, correspondence "
        "by chain index).",
        relay_text(ordn),
        census_line(ordn),
        f"; zone md5 {hashlib.md5(zone).hexdigest()} fixups {nfix} "
        f"span {hi - lo} B",
        debt_text(tag, ordn),
        f"; WIRING (applied same-round, ticket 003-exe-f1-39): "
        f"TASM /ml /t; {segname} group in the "
        f"{'S43H16' if tag == 'HH16' else 'S43UNL'}.RSP target-offset "
        f"order {WIRE[ordn]}; {parity} SEGDEF at the 0x{lo:04x} "
        f"start; mints {len(publics)} (the relay mint law: every "
        "walked fn start of this side; the EXT43 @Op" + str(ordn) +
        "_* scaffolds RETIRE - real providers land).",
        LAW,
    ]
    segline = f"{segname}  SEGMENT {parity} PUBLIC 'CODE'"
    fc = FORCED_CUTS.get((tag, ordn), set())
    split_note = []
    if lo in fc:
        split_note.append(
            f"; DEAD-TILE SPLIT: this cell STARTS at a split-law point "
            f"(the oversized fn continues from 0x{lo:04x}; "
            "DB-verbatim; per-side split table - the relay law).")
    if hi in fc:
        split_note.append(
            f"; DEAD-TILE SPLIT: this cell ENDS at a split-law point "
            f"(the oversized fn continues in the next cell at "
            f"0x{hi:04x}; the split law: ticket 001-exe-w8, per-side "
            "fixup-window-safe bisection; cells stay DB-verbatim).")
    text = ("\n".join(hdr + split_note) + "\n\n"
            "        .286\n\n"
            + ("".join(f"        EXTRN   {n}:FAR\n" for n in extrns)
               + ("\n" if extrns else ""))
            + ("".join(f"        PUBLIC  {p}\n" for p in publics)
               + ("\n" if publics else ""))
            + segline + "\n"
            f"        ASSUME  cs:{segname}\n\n"
            + "\n".join(patched) + "\n\n"
            + ("""; DEBT rows:
""" + "\n".join(debts) + "\n\n" if debts else "")
            + f"{segname}  ENDS\n"
            + "        END\n")
    return text


def lines_of(tag, ordn, lo, hi):
    return len(cell_text(tag, ordn, lo, hi).split("\n"))


# --- THE DEAD-TILE SPLIT LAW (W-8 ticket 001-exe-w8; PER SIDE this
# --- round: each side's spans, each side's fixup windows) -----------
def _fixup_windows(tag, ordn):
    seg = p2m.getseg(tag, ordn)
    return [(soff - 1, soff + 3) for soff, f, tg in seg["fixups"]]


def _safe_cut(tag, ordn, m, lo, hi):
    if not (lo < m < hi):
        return False
    for a, b in _fixup_windows(tag, ordn):
        if a < m < b:  # strictly inside a fixup unit -> would split it
            return False
    return True


def split_fn(tag, ordn, s, e, limit, acc):
    # -2: a cell may carry up to two SPLIT note lines (start + end),
    # and the tiler judges tiles by the EXACT post-note model.
    if lines_of(tag, ordn, s, e) <= limit - 2:
        return
    m = (s + e) // 2
    while not _safe_cut(tag, ordn, m, s, e):
        m -= 1
        if m <= s:
            raise SystemExit(
                f"ord {ordn} {tag}: no safe split point in "
                f"[0x{s:04x},0x{e:04x}) (fixup-saturated fn)")
    acc.add(m)
    print(f"   SPLIT law ({tag}): span [0x{s:04x},0x{e:04x}) bisected "
          f"at 0x{m:04x} (fixup-window safe)")
    split_fn(tag, ordn, s, m, limit, acc)
    split_fn(tag, ordn, m, e, limit, acc)


def compute_forced(tag, ordn, limit=246):
    seg = p2m.getseg(tag, ordn)
    starts, _spans = walk(tag, ordn)
    fs = sorted(starts)
    assert fs and fs[0] == 0, \
        f"ord {ordn} {tag}: walk does not start at 0 (leading run " \
        "band - the tiler model needs a boundary at 0)"
    acc = set()
    for i, s in enumerate(fs):
        e = fs[i + 1] if i + 1 < len(fs) else seg["len"]
        split_fn(tag, ordn, s, e, limit, acc)
    FORCED_CUTS[(tag, ordn)] = acc


def tile(tag, ordn, limit=246):
    """Exact-model greedy tiling PER SIDE via monotone binary search:
    lines(lo, hi) is weakly increasing in hi, so the largest boundary
    with the side's projected lines <= limit is found in ~log2(117)
    probes per tile; dead-end tails backtrack one boundary. Boundaries
    are THAT side's fn starts PLUS its dead-tile SPLIT points."""
    compute_forced(tag, ordn, limit)
    seg = p2m.getseg(tag, ordn)
    n = seg["len"]
    starts, _spans = walk(tag, ordn)
    fs = sorted(starts)
    bounds = set(fs) | FORCED_CUTS[(tag, ordn)]
    cuts = [0]
    while cuts[-1] < n:
        lo = cuts[-1]
        # direct closure: the whole tail fits -> done
        if lines_of(tag, ordn, lo, n) <= limit:
            cuts.append(n)
            break
        cand = sorted(b for b in bounds if lo < b < n)
        if not cand:
            raise SystemExit(
                f"ord {ordn} {tag}: no boundary after 0x{lo:04x}")

        def fits(i):
            hi = cand[i]
            return lines_of(tag, ordn, lo, hi) <= limit

        if not fits(0):
            raise SystemExit(
                f"ord {ordn} {tag}: single fn overshoots the limit at "
                f"0x{lo:04x} (dead tile, needs a split law)")
        lo_i, hi_i = 0, len(cand) - 1
        while lo_i < hi_i:
            mid = (lo_i + hi_i + 1) // 2
            if fits(mid):
                lo_i = mid
            else:
                hi_i = mid - 1
        i = lo_i
        # tail guard: the cut must allow completion; step down on a
        # dead end (a tail with no feasible first cut)
        while i >= 0:
            hi = cand[i]
            nxt = sorted(b for b in bounds if hi < b < n)
            tail_direct = lines_of(tag, ordn, hi, n) <= limit
            tail_steppable = any(
                lines_of(tag, ordn, hi, b) <= limit for b in nxt[:1])
            if tail_direct or tail_steppable:
                cuts.append(hi)
                break
            i -= 1
        if i < 0:
            raise SystemExit(
                f"ord {ordn} {tag}: tiling dead end at 0x{lo:04x}")
    if cuts[-1] != n:
        cuts.append(n)
    return cuts


def build(tag, ordn, tiles):
    binname = "HH16.EXE" if tag == "HH16" else "UNLOCK.EXE"
    prefix = "H" if tag == "HH16" else "U"
    seg = p2m.getseg(tag, ordn)
    made = []
    parked = 0
    for i in range(len(tiles) - 1):
        lo, hi = tiles[i], tiles[i + 1]
        name = cellname(prefix, lo, hi)
        text = cell_text(tag, ordn, lo, hi)
        # kit hard-assert: <=250 lines by the union-law metric
        nl = len(text.split("\n"))
        assert nl <= 250, f"{name}: {nl} lines > 250"
        path = f"{SK43}/{name}.ASM"
        # generators refuse overwrite (the kit law)
        assert not os.path.exists(path), \
            f"{path} already exists - generator refuses overwrite"
        with open(path, "w", encoding="latin1") as f:
            f.write(text)
        extrns = re.findall(r"^\s+EXTRN\s+([@\w$]+):FAR$", text, re.M)
        npub = len(re.findall(rf"^\s+PUBLIC  @Op{ordn}_", text, re.M))
        # count only the fold_park DB rows (debt_text's header comment
        # also contains the PARKED RAW substring - the W-7 ord-11 fix)
        n_parked = len(re.findall(r"PARKED RAW \(TLINK", text))
        parked += n_parked
        nfix = sum(1 for s, f, g in seg["fixups"] if lo <= s < hi)
        made.append((path, lo, hi, hi - lo, nfix, npub, extrns))
    side = "HH16" if tag == "HH16" else "UNLOCK"
    assert parked == EXPECTED_SELF[ordn][side], \
        f"ord {ordn} {side}: parked {parked} != measured " \
        f"{EXPECTED_SELF[ordn][side]}"
    return made


def scaffold_offsets(ordn):
    ext = open(f"{SK43}/EXT43.ASM", encoding="latin1").read()
    return sorted(int(m.group(1), 16) for m in re.finditer(
        rf"^\s+PUBLIC\s+@Op{ordn}_([0-9a-f]{{4}})\$qnv\s*$", ext, re.M))


def wired_demand():
    """Per-side EXTRN demand of the currently WIRED cells (RSP stems;
    the retirement precondition's ground truth)."""
    out = {"H": set(), "U": set()}
    for side, rsp in (("H", "S43H16.RSP"), ("U", "S43UNL.RSP")):
        for stem in re.findall(r"\\SKEL43\\OBJ\\(\w+)\.OBJ",
                               open(f"{SK43}/{rsp}").read()):
            try:
                t = open(f"{SK43}/{stem}.ASM", encoding="latin1").read()
            except FileNotFoundError:
                continue
            out[side] |= set(re.findall(
                r"^\s+EXTRN\s+(@Op\S+?):FAR", t, re.M))
    return out


def main():
    TILES = {}
    WDEMAND = wired_demand()
    for ordn in ORDS:
        h = p2m.getseg("HH16", ordn)
        u = p2m.getseg("UNLOCK", ordn)
        hs, hsp = walk("HH16", ordn)
        us, usp = walk("UNLOCK", ordn)
        # THE FN-COUNT GATE (relay spec gate 2)
        assert len(hsp) == len(usp), \
            f"ord {ordn}: fn-count gate {len(hsp)} vs {len(usp)}"
        # THE MINT CENSUS (relay mint law, spec section 1)
        shared, onlyh, onlyu = (len(set(hs) & set(us)),
                                len(set(hs) - set(us)),
                                len(set(us) - set(hs)))
        assert (shared, onlyh, onlyu) == MINT_CENSUS[ordn], \
            f"ord {ordn}: mint census {(shared, onlyh, onlyu)} != " \
            f"spec {MINT_CENSUS[ordn]}"
        MINTS[("HH16", ordn)] = hs
        MINTS[("UNLOCK", ordn)] = us
        # retirement precondition (THE PER-SIDE RETIREMENT LAW): for
        # every side that DEMANDS a standing scaffold name, this
        # round's mint set must own that offset (the relay mint law
        # mints every walked fn start per side). A side that never
        # demanded the name needs nothing; the walk cut tables differ
        # per side (the relay law), so "both sides" would be the
        # wrong measure.
        scaf = scaffold_offsets(ordn)
        assert len(scaf) == RETIRE_COUNTS[ordn], \
            f"ord {ordn}: scaffold count {len(scaf)} != " \
            f"{RETIRE_COUNTS[ordn]}"
        for o in scaf:
            n = f"@Op{ordn}_{o:04x}$qnv"
            for side, tag in (("H", "HH16"), ("U", "UNLOCK")):
                if n in WDEMAND[side]:
                    assert o in set(MINTS[(tag, ordn)]), \
                        f"ord {ordn}: scaffold {n} demanded by " \
                        f"{side} but 0x{o:04x} not a {side}-side " \
                        "fn start - DEBT_KEEP class, stop"
        for tag in ("HH16", "UNLOCK"):
            seg = p2m.getseg(tag, ordn)
            tiles = tile(tag, ordn)
            TILES[(tag, ordn)] = tiles
            assert tiles[0] == 0 and tiles[-1] == seg["len"], \
                (ordn, tag)
            starts, _spans = walk(tag, ordn)
            fs = set(starts)
            for b in tiles[1:-1]:
                assert b in fs or b in FORCED_CUTS[(tag, ordn)], \
                    f"ord {ordn} {tag}: boundary 0x{b:04x} not an fn " \
                    "start or SPLIT point"
            for o in MINTS[(tag, ordn)]:
                assert o in fs, \
                    f"ord {ordn} {tag}: mint 0x{o:04x} not an fn start"
            # THE PER-SIDE LENGTH EQUALITY (the generator-side half of
            # the relay length gate; gate660.py re-proves it from the
            # written files)
            assert sum(tiles[i + 1] - tiles[i]
                       for i in range(len(tiles) - 1)) == seg["len"], \
                f"ord {ordn} {tag}: chain length != iso len"
            marks = "".join(
                " SPLIT" if tiles[i] in FORCED_CUTS[(tag, ordn)] else ""
                for i in range(1, len(tiles) - 1))
            print(f"ord {ordn} {tag} tiles: "
                  f"{[f'0x{t:04x}' for t in tiles]} {marks}")
        steps, _ = staircase(ordn)
        assert steps == EXPECTED_STEPS[ordn], \
            f"ord {ordn}: staircase {steps} != measured " \
            f"{EXPECTED_STEPS[ordn]} (the atlas-gap twin law)"
        print(f"ord {ordn}: staircase {len(steps)} steps "
              + " ".join(f"{d:+d}@0x{a:04x}" for d, a in steps)
              + f"; fns {len(hsp)}/{len(usp)}; scaffolds retire "
              f"{RETIRE_COUNTS[ordn]}")
    all_made = []
    demand = {"H": set(), "U": set()}
    for ordn in ORDS:
        for tag in ("HH16", "UNLOCK"):
            side = "H" if tag == "HH16" else "U"
            made = build(tag, ordn, TILES[(tag, ordn)])
            total = sum(m[3] for m in made)
            print(f"== {tag} ord {ordn}: {len(made)} cells, {total} B")
            for path, lo, hi, nb, nf, npub, ex in made:
                print(f"   {path} [{lo:04x},{hi:04x}) {nb} B fx {nf} "
                      f"pubs {npub} extrns {len(ex)}")
                demand[side] |= set(ex)
            all_made += made
    tot_h = sum(m[3] for m in all_made if "/H" in m[0])
    tot_u = sum(m[3] for m in all_made if "/U" in m[0])
    print(f"TOTAL: {len(all_made)} cells, HH16 {tot_h} B + UNLOCK "
          f"{tot_u} B per pass")
    # demand coverage of the batch's cross-demand into the four ords
    for side, tag in (("H", "HH16"), ("U", "UNLOCK")):
        for ordn in ORDS:
            want = {int(m.group(1), 16) for n in demand[side]
                    for m in [re.match(rf"@Op{ordn}_([0-9a-f]{{4}})"
                                       r"\$qnv$", n)] if m}
            have = set(MINTS[(tag, ordn)])
            missing = sorted(want - have)
            assert not missing, \
                f"ord {ordn} {side}: batch demand beyond the side's " \
                f"mints: {['0x%04x' % x for x in missing]}"
    # new EXT43 mints = demand minus (wired surface + this round's
    # cell publics) per side; the union covers both sides
    wired = set()
    for rsp in ("S43H16.RSP", "S43UNL.RSP"):
        wired |= set(re.findall(r"\\SKEL43\\OBJ\\(\w+)\.OBJ",
                                open(f"{SK43}/{rsp}").read()))
    surf = {"H": set(), "U": set()}
    ext = open(f"{SK43}/EXT43.ASM", encoding="latin1").read()
    for side in "HU":
        surf[side] |= set(re.findall(r"^\s+PUBLIC\s+([@\w$]+)", ext,
                                     re.M))
    for stem in sorted(wired):
        try:
            t = open(f"{SK43}/{stem}.ASM", encoding="latin1").read()
        except FileNotFoundError:
            continue  # C0W/DGMAIN/DGD*/DGREC
        if stem.startswith("S43P") or stem == "EXT43":
            continue
        if stem[0] in "HU":
            surf[stem[0]] |= set(re.findall(r"^\s+PUBLIC\s+([@\w$]+)",
                                            t, re.M))
    for ordn in ORDS:
        for tag, side in (("HH16", "H"), ("UNLOCK", "U")):
            for o in MINTS[(tag, ordn)]:
                surf[side].add(f"@Op{ordn}_{o:04x}$qnv")
    new = {}
    for side in "HU":
        new[side] = sorted(n for n in demand[side] if n not in surf[side])
        print(f"\nEXTRN demand of new cells ({side}): "
              f"{len(demand[side])} names; NEW EXT43 mints: "
              f"{len(new[side])}")
        for n in new[side]:
            print(f"   {n}")
    import json
    json.dump({"union": sorted(set(new["H"]) | set(new["U"])),
               "onlyH": sorted(set(new["H"]) - set(new["U"])),
               "onlyU": sorted(set(new["U"]) - set(new["H"]))},
              open("/tmp/w10d_mints.json", "w"), indent=1)
    print("\nwrote /tmp/w10d_mints.json "
          f"(union {len(set(new['H']) | set(new['U']))}, "
          f"onlyH {len(set(new['H']) - set(new['U']))}, "
          f"onlyU {len(set(new['U']) - set(new['H']))})")
    # all four the relay class -> demand asymmetric H!=U by design
    for ordn in ORDS:
        dh = {n for n in demand["H"]
              if n.startswith(f"@Op{ordn}_")}
        du = {n for n in demand["U"]
              if n.startswith(f"@Op{ordn}_")}
        print(f"ord {ordn}: own-name demand H {len(dh)} / U {len(du)}"
              " (relay: per-side offsets, the EXT43 union covers "
              "both sides)")


if __name__ == "__main__":
    main()
