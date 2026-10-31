#!/usr/bin/env python3
"""ext43_w10.py — ticket 001-exe-w10a: EXT43 union reconciliation.
RETIRE the 46 standing scaffold triples whose offsets this round's
relay cells now own as real publics (the duplicate-public law; atomic
with the wiring round; THE PER-SIDE RETIREMENT LAW — for every side
that DEMANDS a scaffold name, the offset is that side's walked fn
start, tool-verified by x660_build.py; the relay mint law mints EVERY
walked fn start per side, so all 46 retire with DEBT_KEEP empty):
  @Op33_* x7, @Op23_* x17, @Op16_* x2, @Op35_* x20.
MINT the tool-derived residuals (x660_build.py union check ->
/tmp/w10_mints.json): the new cells' demand into unlanded ords
(5/31/2/39/43) and landed providers at unminted offsets (the honest
debt class; the W-5..W-9 precedent). The relay demand surface is
per-side (offsets differ across the staircase); the union covers
H u U, each link uses only its side's names. Prints before/after
census; asserts the file stays consistent (idempotent)."""
import json
import re
import sys

P = "decomp/skel43/EXT43.ASM"
RETIRE = {
    33: [0x003d, 0x05fc, 0x0649, 0x0813, 0x0a30, 0x0d1c, 0x0da1],
    23: [0x0000, 0x0110, 0x07b5, 0x0bbd, 0x0bc6, 0x0c0c, 0x0c15,
         0x0c32, 0x0c3b, 0x0d11, 0x0d1a, 0x0d34, 0x0d3d, 0x0d82,
         0x0d8b, 0x1036, 0x103e],
    16: [0x0000, 0x0079],
    35: [0x07a5, 0x07ed, 0x092c, 0x0974, 0x1501, 0x1549, 0x1565,
         0x1592, 0x15ad, 0x15da, 0x173c, 0x1783, 0x1784, 0x17b8,
         0x17cb, 0x1800, 0x189d, 0x18e5, 0x18f0, 0x1938],
}
DEBT_KEEP = {}

mj = json.load(open("/tmp/w10_mints.json"))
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

LAW = """\
; @Op33_*/@Op23_*/@Op16_*/@Op35_* x46 RETIRED (dedup 2026-10-24,
; ticket 001-exe-w10a): the REAL provider cells (this round's
; SEG33C/SEG23C/SEG16C/SEG35C relay chains; publics at exactly these
; offsets on every demanding side - THE PER-SIDE RETIREMENT LAW: the
; walk cut tables differ per binary, the relay law; the relay mint
; law mints every walked fn start per side) own these publics now
; (PINNING-law bound) - the scaffold PUBDEFs would collide per link
; (TLINK "duplicated public", the @Op7_*/@Op8_* dedup precedent).
; Retirement is ATOMIC with the wiring round
; (retire-atomically-with-link law): the landed demand keeps
; resolving the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -46 B to the ord-1 _TEXT
; physical."""
POINTER = ("; (@Op{seg}_* scaffolds retired here too - ticket "
           "001-exe-w10a dedup, law text at the first retirement "
           "site above.)")

txt = open(P).read()
lines = txt.split("\n")
n_retf0 = sum(1 for l in lines if "retf - inert" in l)
n_pub0 = sum(1 for l in lines if re.match(r"^\s+PUBLIC\s+@", l))

retired_names = [f"@Op{ordn}_{o:04x}$qnv"
                 for ordn, offs in RETIRE.items() for o in offs]
n_retire = sum(len(v) for v in RETIRE.values())
expect = n_retf0 - n_retire + len(MINTS)

if not any(re.search(rf"^\s+PUBLIC\s+{re.escape(n)}$", txt, re.M)
           for n in retired_names) \
        and "W-10a union (ticket 001-exe-w10a" in txt:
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
    print("EXT43 W-10a reconciliation: OK (idempotent re-check)")
    sys.exit(0)

# locate the 46 triples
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
; W-10a union (ticket 001-exe-w10a, run 20261024-1600, tool-derived
; residual via x660_build.py): inert publics for the relay
; SEG33C/SEG23C/SEG16C/SEG35C demand surface - the per-side offsets
; of the relay staircase (the EXT43 union covers both sides of the
; link; each link uses only its side's names). Names into the
; still-unlanded ords (5/31/2/39/43) and landed providers at
; unminted offsets are the honest debt class - they retire when
; those providers' mint sets extend (the W-5/W-6/W-7/W-8/W-9
; precedent)."""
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
print("EXT43 W-10a reconciliation: OK")
