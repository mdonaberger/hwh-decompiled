#!/usr/bin/env python3
"""x660_build.py — ticket 001-exe-w10a cell assembler (lane ExeW10a).
TAKE = the relay batch W-10a {33, 23, 16, 35} per the relay spec
(.omc/org/20261024-1400/readouts/003-relay-scope.md §4; re-verified
this round with FRESH /tmp/exe_twin.py + /tmp/relay_scope.py runs:
lens 3660/3637, 4315/4307, 7386/7301, 7290/7218; fixups 104/103,
150/150, 757/747, 250/247; fn counts 37/37, 45/45, 26/26, 53/53 —
equal counts, flags 0x1d50 both sides; none of the four is in the
32/43 wired set — the RSPs hold the S43PB3C/PB2F/PB2C/PB3D pads at
those DEF ordinals — NO SUBSTITUTION).
Port of x649_build.py (W-9) with THE RELAY DELTAS (spec §3):
  1. PER-SIDE SPANS: each side's chain cuts at THAT side's walked fn
     starts (p2m walk_hh classes 1E/2E/N, end_of_fn); the W-8 H==U
     span-table assert is DROPPED — correspondence is by chain INDEX,
     not offset. Tiling, split law, fixup windows all per side.
  2. THE RELAY MINT LAW: shared-offset fn starts serve both links
     with one name; per-side-only offsets mint per-side rows — i.e.
     EVERY walked fn start of a side gets that side's PUBLIC (mint
     census assert-locked vs the spec §1: 33 = 36 shared + 1/1,
     23 = 27 + 18/18, 16 = 11 + 15/15, 35 = 7 + 46/46). Inbound
     demand from the batch itself and every future wave resolves to
     the real providers — the standing 46 @Op scaffolds for these
     ords (16 x2, 23 x17, 33 x7, 35 x20, offsets tool-verified fn
     starts on BOTH sides) retire atomically (ext43_w10.py).
  3. LENGTH-EQUALITY GATE: sum of chain cell lens == the side's own
     iso segment len (gate660.py pins it per binary per ord).
  4. H/U line-count equality hygiene DROPPED (per-side chains).
Kit laws PRE-APPLIED unchanged: DB-verbatim + far-call mnemonics;
fold law (self 9a far-calls PARKED RAW — measured EXPECTED_SELF per
side: 33: 0/0, 23: 1/1, 16: 0/0, 35: 14/14, every site the iso
placeholder form 9a ff ff 00 00); EXTRN house position (after .286
BEFORE SEGMENT); no call-slot mints (cross-seg 9a EMITTED only;
st2/st5/non-9a st3 ride RAW/DEBT; IMP rows into the landed @OpIMP
umbrellas); BYTE SEGDEF at odd starts; DEAD-TILE SPLIT LAW (W-8)
per side wherever a span exceeds the 250-line kit hard-assert:
byte-bisect at fixup-window-safe offsets (no fixup unit
[soff-1,soff+3) straddles the cut), recursive, cells stay
DB-verbatim. Generators REFUSE overwrite (the kit law).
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
       "gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, "
       "org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side "
       "chains, per-binary length-equality gate (readout 003-relay-"
       "scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).")

ORDS = (33, 23, 16, 35)
BAND = {o: "relay" for o in ORDS}

# the fold law's measured precondition per ord PER SIDE (assert-locked;
# re-measured this round from both iso fixup tables: self-target 9a
# sites, every one the placeholder form 9a ff ff 00 00).
EXPECTED_SELF = {33: {"HH16": 0, "UNLOCK": 0},
                 23: {"HH16": 1, "UNLOCK": 1},
                 16: {"HH16": 0, "UNLOCK": 0},
                 35: {"HH16": 14, "UNLOCK": 14}}

# the relay mint census (spec §1, assert-locked):
# (shared starts, only-H, only-U) per ord.
MINT_CENSUS = {33: (36, 1, 1), 23: (27, 18, 18),
               16: (11, 15, 15), 35: (7, 46, 46)}

# the standing EXT43 scaffold sets that retire this round (asserted
# against the live file; every offset tool-verified a walked fn start
# on BOTH sides this round — retirement needs no DEBT_KEEP).
RETIRE_COUNTS = {33: 7, 23: 17, 16: 2, 35: 20}
DEBT_KEEP = {}

WIRE = {
    33: ("(this chain slots exactly where the S43PB3C pad was - "
         "between the SEG32C cells and the SEG34C cells; ticket "
         "001-exe-w10a, the S43PB3C retirement - SEG33C was its only "
         "coverage; DEF ordinal 33 by first appearance)"),
    23: ("(this chain slots exactly where the S43PB2F pad was - "
         "between the SEG22C cells and the SEG24C cells; ticket "
         "001-exe-w10a, the S43PB2F retirement - SEG23C was its only "
         "coverage since the W-9 tail shrink; DEF ordinal 23 by first "
         "appearance)"),
    16: ("(this chain slots exactly where the S43PB2C pad was - "
         "between the SEG13C cells and the SEG17C cells; ticket "
         "001-exe-w10a, the S43PB2C retirement - SEG16C was its only "
         "coverage; DEF ordinal 16 by first appearance)"),
    35: ("(this chain slots exactly where the S43PB3D pad was - "
         "between the SEG34C cells and the SEG36C cells; ticket "
         "001-exe-w10a, the S43PB3D retirement - SEG35C was its only "
         "coverage since the W-8 split; DEF ordinal 35 by first "
         "appearance)"),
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


def staircase(ordn):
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
    if ordn == 16:
        lines.append(
            "; ord-16 SPEC NOTE: the +85 is five HH16-only 17-B "
            "table-init entries (c7 87 disp16 imm16 + les idiom, one "
            "st2+st5 fixup pair each) in the run band "
            "H[0x1001,0x1056) - plain DB rows in the H cells (the "
            "relay spec section 1; kit-harmless, DB-verbatim).")
    lines.append(
        "; H bodies from HH16 bytes, U bodies from UNLOCK bytes "
        "(per-side cells, DB-verbatim from each binary's own iso "
        "window; EMITTED cross-segment rows carry that side's "
        "targets - the EXT43 union covers H u U).")
    return "\n".join(lines)


def debt_text(tag, ordn):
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
        f"; WIRING (applied same-round, ticket 001-exe-w10a): "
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
              open("/tmp/w10_mints.json", "w"), indent=1)
    print("\nwrote /tmp/w10_mints.json "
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
