#!/usr/bin/env python3
"""ext43_w10d.py — ticket 003-exe-f1-39 (F1-39): EXT43 union
reconciliation for the ord-39 take. Retires the 2 standing
@Op39_* scaffolds (@Op39_0079/@Op39_0832, demanded by wired
cells H0A76F9B/U0A76F9B and H0C19FDA/U0BD1F92; offsets
starts[2]/starts[11] on BOTH sides — the walk tables are EQUAL,
the atlas-gap twin); appends the new mint rows from
/tmp/w10d_mints.json (tool-derived residual from x660d_build.py,
union 3: @Op17_0487, @Op17_04e9, @Op17_0545 - NOT 4: the ticket's
fourth name @Op37_0ddd is already PROVIDED by the wired SEG37C
cells HBE8103C/UBE8103C (their own publics; minting it would
duplicate-public at link), the generator's demand/residual proof
is the law).
Same record laws as ext43_w10b/c.py: 3-line triples,
definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), zero
dup publics, pub==label sets, ASCII-clean, idempotent.
NOTE (CEO lane contract): the F1-42 mints (__ExceptInit/_exit/
__exit/__exitbuf/__exitfopen/__exitopen/__setupio) land AFTER
this round on top of this census — this script mints ONLY its
own 4."""
import json
import re
import sys

P = "decomp/skel43/EXT43.ASM"
RETIRE = {
    # the 2 standing @Op39_* scaffolds (the bespoke-scope census;
    # derived from the live EXT43, asserted by x660d_build's
    # retirement precondition — 0x0079 = starts[2], 0x0832 =
    # starts[11], EQUAL both sides).
    39: [0x0079, 0x0832],
}
DEBT_KEEP = {}

n_retire = sum(len(v) for v in RETIRE.values())

mj = json.load(open("/tmp/w10d_mints.json"))
only_h, only_u = set(mj["onlyH"]), set(mj["onlyU"])
MINTS = []  # (name, db-comment) - family order
for n in sorted(mj["union"], key=lambda s: (
        int(re.match(r"@Op(\d+)_", s).group(1)), s)):
    m = re.match(r"@Op(\d+)_([0-9a-f]{4})\$qnv$", n)
    k, off = int(m.group(1)), int(m.group(2), 16)
    cmt = f"scaffold ({k},0x{off:04x})"
    if n in only_h:
        cmt += " HH16-side relay demand"
    elif n in only_u:
        cmt += " UNLOCK-side relay demand"
    MINTS.append((n, cmt))

LAW = f"""\
; @Op39_* x{n_retire} RETIRED (dedup 2026-10-27, ticket 003-exe-f1-39):
; the REAL provider cells (this round's SEG39C relay chain; publics
; at exactly these offsets on every demanding side - THE PER-SIDE
; RETIREMENT LAW: the walk cut tables differ per binary, the relay
; law - EQUAL here, the atlas-gap twin; the relay mint law mints
; every walked fn start per side) own
; these publics now (PINNING-law bound) - the scaffold PUBDEFs
; would collide per link (TLINK "duplicated public", the
; @Op7_*/@Op8_* dedup precedent). Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers.
; Law (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -{n_retire} B to the ord-1 _TEXT
; physical."""
POINTER = ("; (@Op{seg}_* scaffolds retired here too - ticket "
           "003-exe-f1-39 dedup, law text at the first retirement "
           "site above.)")

txt = open(P).read()
lines = txt.split("\n")
n_retf0 = sum(1 for l in lines if "retf - inert" in l)
n_pub0 = sum(1 for l in lines if re.match(r"^\s+PUBLIC\s+@", l))

retired_names = [f"@Op{ordn}_{o:04x}$qnv"
                 for ordn, offs in RETIRE.items() for o in offs]
expect = n_retf0 - n_retire + len(MINTS)

if not any(re.search(rf"^\s+PUBLIC\s+{re.escape(n)}$", txt, re.M)
           for n in retired_names) \
        and "W-10d union (ticket 003-exe-f1-39" in txt:
    print(f"already applied (retf/PUBLIC rows {n_retf0}); "
          "re-verifying structure only")
    pubs = re.findall(r"^\s+PUBLIC\s+(@\S+)$", txt, re.M)
    assert len(pubs) == len(set(pubs)), "duplicate publics"
    labels = re.findall(r"^(@\S+:)$", txt, re.M)
    assert sorted(pubs) == sorted(x[:-1] for x in labels), \
        "pub/label set mismatch"
    for ordn, offs in DEBT_KEEP.items():
        for o in offs:
            assert re.search(rf"^\s+PUBLIC\s+@Op{ordn}_{o:04x}\$qnv$",
                             txt, re.M), f"@Op{ordn}_{o:04x} keep lost"
    print("EXT43 W-10d reconciliation: OK (idempotent re-check)")
    sys.exit(0)

# locate the 2 triples
hits = []  # (line_idx, name)
for ordn, offs in RETIRE.items():
    for o in offs:
        n = f"@Op{ordn}_{o:04x}$qnv"
        for i, l in enumerate(lines):
            if re.match(rf"^\s+PUBLIC\s+{re.escape(n)}$", l):
                lab = lines[i + 1]
                db = lines[i + 2]
                assert lab == f"{n}:", f"{n}: unexpected label row {lab!r}"
                assert re.match(r"^\s+DB 0CBh\s+; retf - inert", db), \
                    f"{n}: unexpected DB row {db!r}"
                hits.append((i, n))
                break
        else:
            sys.exit(f"{n}: scaffold triple not found")
assert len(hits) == n_retire, len(hits)
# the debt-keep triples must exist and stay untouched
for ordn, offs in DEBT_KEEP.items():
    for o in offs:
        n = f"@Op{ordn}_{o:04x}$qnv"
        assert any(l.strip() == f"PUBLIC  {n}" for l in lines), \
            f"{n}: debt-keep scaffold missing"

# group consecutive line indices into runs; replace topmost run with the
# law text, later runs with pointer lines
runs = []
for i, n in sorted(hits):
    if runs and i == runs[-1]["end"]:
        runs[-1]["end"] = i + 3
        runs[-1]["names"].append(n)
    else:
        runs.append({"start": i, "end": i + 3, "names": [n]})
repl = []
for r in runs:
    segs = sorted({int(re.match(r"@Op(\d+)_", n).group(1))
                   for n in r["names"]})
    repl.append((r["start"], r["end"],
                 LAW if r is runs[0] else
                 POINTER.format(seg="/".join(str(s) for s in segs))))
for start, end, text in sorted(repl, reverse=True):
    lines[start:end] = text.split("\n")

# append the new mints before _TEXT ENDS
end_i = lines.index("_TEXT   ENDS")
mint_block = """\
; W-10d union (ticket 003-exe-f1-39, run 20261027-1100, tool-derived
; residual via x660d_build.py): inert publics for the ord-39 relay
; SEG39C demand surface - the 52 st3 cross-seg sites' 11 distinct
; targets (the EXT43 union covers both sides of the link; each
; link uses only its side's names). Names into the still-unlanded
; ords (2/43) and landed providers at unminted offsets are the
; honest debt class - they retire when those providers' mint sets
; extend (the W-5..W-10c precedent)."""
mint_rows = []
for n, cmt in MINTS:
    mint_rows += [f"        PUBLIC  {n}", f"{n}:", f"        DB 0CBh"
                  f"{' ' * 25}; retf - inert ({cmt})"]
lines[end_i:end_i] = mint_block.split("\n") + [""] + mint_rows + [""]

out = "\n".join(lines)
open(P, "w", encoding="ascii").write(out)
n_retf1 = sum(1 for l in out.split("\n") if "retf - inert" in l)
n_pub1 = sum(1 for l in out.split("\n") if re.match(r"^\s+PUBLIC\s+@", l))
print(f"retf rows: {n_retf0} -> {n_retf1} "
      f"(expect {n_retf0} -{n_retire} +{len(MINTS)} = {expect})")
print(f"PUBLIC rows: {n_pub0} -> {n_pub1} (expect {expect})")
assert n_retf1 == expect and n_pub1 == expect
# structure: every scaffold is an exact 3-line triple; zero dup publics
pubs = re.findall(r"^\s+PUBLIC\s+(@\S+)$", out, re.M)
assert len(pubs) == len(set(pubs)), "duplicate publics"
labels = re.findall(r"^(@\S+:)$", out, re.M)
assert sorted(pubs) == sorted(x[:-1] for x in labels), \
    "pub/label set mismatch"
for n in retired_names:
    assert not re.search(rf"^\s+PUBLIC\s+{re.escape(n)}$", out, re.M), \
        f"{n} scaffold survived"
for ordn, offs in DEBT_KEEP.items():
    for o in offs:
        assert re.search(rf"^\s+PUBLIC\s+@Op{ordn}_{o:04x}\$qnv$", out,
                         re.M), f"@Op{ordn}_{o:04x} debt-keep lost"
print("EXT43 W-10d reconciliation: OK")
