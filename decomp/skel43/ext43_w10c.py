#!/usr/bin/env python3
"""ext43_w10c.py — ticket 001-exe-w10bc (W-10c): EXT43 union
reconciliation for the ord-31 take. Retires the 112 @Op31_*
scaffolds (78 standing + 34 W-10b mints) (the offsets from the resume kit readout
001-exe-w10bc §2, census post-W-10a; the retirement-precondition
walk there proved DEBT_KEEP NONE — every scaffold offset is a
walked fn start on every demanding side); appends the new mint
rows from /tmp/w10c_mints.json (tool-derived residual from
x660c_build.py). Same record laws as ext43_w10b.py: 3-line
triples, definition-only membership (PUBDEF 0x90, zero EXTDEF
0x8c), zero dup publics, pub==label sets, ASCII-clean,
idempotent."""
import json
import re
import sys

P = "decomp/skel43/EXT43.ASM"
RETIRE = {
    # 78 standing (the resume-kit census, post-W-10a) + the 34
    # @Op31_* names W-10b minted (the ord-5 chain's SEG31C relay
    # demand) = 112; derived from the live EXT43, asserted by
    # x660c_build's retirement precondition (every offset a walked
    # fn start on every demanding side).
    31: [0x0000, 0x008b, 0x04a9, 0x04ed, 0x0c0e, 0x0c52, 0x0c74, 0x0cb8,
         0x144d, 0x1486, 0x1491, 0x14ca, 0x160d, 0x1644, 0x1651, 0x1688,
         0x223e, 0x2282, 0x2475, 0x24b9, 0x2673, 0x26b7, 0x2994, 0x29b7,
         0x29da, 0x2a0f, 0x2a32, 0x2a55, 0x2b35, 0x2b66, 0x2b91, 0x2bb0,
         0x2be1, 0x2c0c, 0x2cda, 0x2d55, 0x315a, 0x31ed, 0x3253, 0x32e6,
         0x3371, 0x33b9, 0x3404, 0x344c, 0x3677, 0x36b4, 0x370a, 0x3748,
         0x376f, 0x3837, 0x3c0e, 0x3cfe, 0x3d62, 0x3e08, 0x3e52, 0x3ef8,
         0x438d, 0x4467, 0x447d, 0x44f4, 0x4557, 0x45e4, 0x45ff, 0x469d,
         0x46ef, 0x46f9, 0x478d, 0x47e9, 0x4888, 0x4978, 0x4a68, 0x4b2d,
         0x4b58, 0x4bef, 0x4c1d, 0x4c7f, 0x4cdf, 0x4d21, 0x4d6f, 0x4dfd,
         0x4e11, 0x4e86, 0x4ed5, 0x4eed, 0x4f2b, 0x4f76, 0x4fc5, 0x501b,
         0x5c3d, 0x5d2d, 0x5dbf, 0x5e40, 0x5e7a, 0x5eaf, 0x5f30, 0x5f66,
         0x5f6a, 0x6021, 0x6056, 0x60cd, 0x6111, 0x615f, 0x61bd, 0x6216,
         0x624f, 0x6306, 0x67d7, 0x67f6, 0x68c7, 0x68e6, 0x6a5e, 0x6b4e],
}
DEBT_KEEP = {}

n_retire = sum(len(v) for v in RETIRE.values())

mj = json.load(open("/tmp/w10c_mints.json"))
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
; @Op31_* x{n_retire} RETIRED (dedup 2026-10-27, ticket 001-exe-w10bc):
; the REAL provider cells (this round's SEG31C relay chain; publics
; at exactly these offsets on every demanding side - THE PER-SIDE
; RETIREMENT LAW: the walk cut tables differ per binary, the relay
; law; the relay mint law mints every walked fn start per side) own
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
           "001-exe-w10bc dedup, law text at the first retirement "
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
        and "W-10c union (ticket 001-exe-w10bc" in txt:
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
    print("EXT43 W-10c reconciliation: OK (idempotent re-check)")
    sys.exit(0)

# locate the 112 triples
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
; W-10c union (ticket 001-exe-w10bc, run 20261027-1100, tool-derived
; residual via x660c_build.py): inert publics for the ord-31 relay
; SEG31C demand surface - the per-side offsets of the 17-step
; staircase (the EXT43 union covers both sides of the link; each
; link uses only its side's names). Names into the still-unlanded
; ords (2/39/43) and landed providers at unminted offsets are the
; honest debt class - they retire when those providers' mint sets
; extend (the W-5..W-10b precedent)."""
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
print("EXT43 W-10c reconciliation: OK")
