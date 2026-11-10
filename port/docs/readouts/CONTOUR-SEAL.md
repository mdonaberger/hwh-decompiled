# CONTOUR-SEAL — round 115: the staged seal gate decoded green (the last by-design red in the ignored suite)

The `[VERIFY-seal-anchor-b]` lane closed by pure decode: the vendored
captures (`stageD_exit_seal.txt` h1/h2 + `engine_arena_seal_u1.txt`) plus
SVctl32 disassembly (Xcode llvm-objdump at the port's own cited
addresses) pinned four transcription bugs and one fitted law. The gate is
now byte-exact on cc/d0/d4/d8 and UN-STAGED.

## The four laws that landed

1. **Stage B path-B's drop** (`contour.rs` stage_b): the constant chain
   at 0x1c00f740-0x1c00f74d is `3·step → <<3 → −step → leal ×5 +0x32` =
   **(115·step + 50)/100** — the old decode stopped at 23·step+50 (it
   missed the final `leal ×5`). With the seal's step 11 the legs drop
   13, not 3.
2. **Stage B's tail leg stores TWICE** (0x1c00f7d0-0x1c00f7ef): the last
   stressed slot gets `(acc − drop) >> 2`, and `subl %edx,%ebx` THEN
   feeds `cc[f2] = (acc − drop − per) >> 2`. The old port stored the
   post-drop value at both.
3. **The cascade's MIXED diff + register walkers** (fill_and_cascade):
   the engine's ecx/esi/edi are NOT the walking cells — they reload only
   at each stressed anchor's exit (0x1c0101c2), so through a run they
   point at the LEFT anchor p. The gap is `d0[p] − c8[anchor]` (the
   register d0 minus the re-blended cell c8), negative-halved into
   d0[p]/c8[anchor]. The old port diffed d0[k]−c8[k] at the right anchor
   and every downstream constant was FITTED to that wrong diff.
4. **The literal shape arms** (0x1c01011d inner-1, 0x1c010141 inner-2):
   without the e0 0x10 latch, inner 1 → `c8 = d0[p]; cc = d0[p] −
   diff/2; d0 = c8 − diff`; inner 2 → the 30/60/20/40-percent chain
   (cc[p+1] = d0[p] − (30d+50)/100, d0[p+1] = c8[p+1] − (60d+50)/100,
   cc[p+2] = d0[p+1] − (20d+50)/100, d0[p+2] = c8[p+2] − (40d+50)/100).
   The linear walk (0x10 latch set) chains from the REGISTER d0 at p.
   The capture-fitted run-fill law is RETIRED; inner ≥ 3 (the unrolled
   family 0x1c00ffe9-0x1c01011c, D = d0−0x34 driven) stays
   [VERIFY-run-fill-inner3+] — no probe exercises it.

Plus one stage-D-tail fix: the pair-8 transfer AND the 0x80 block are
both behind the `e0 & 0x20` stressed gate (`testb $0x20; je` at
0x1c00fca2 skips both) — the old port ran the 0x80 block unguarded.

## The verification arithmetic (all hand-checked against the captures)

Pass 1 (f0=2, stressed 6, cc[2]=0x48): with drop 13/per 10 the walk
lands 0x44/0x42/0x3f/0x3c + f2 0x3a; the second half's nib adjustments
give 0x46/0x43/0x43/0x3c/0x3a/0x3a; the D walk's state machine
(unstressed-run-keyed — already landed) moves them to the h1 capture's
cc = 48/41/45/3c/3a/3b EXACTLY, and d4/d8 through C+D land 11/05/05/02/
01/02 and 02/01/01/00/01/00. The three cascade runs (inner 2/1/1 with
diffs 10/10/3) + the pursuit's 50% d0 lift reproduce cc[3..4] = 43 3e,
cc[7] = 3f, cc[9] = 3b and the d0 row 42/3d/…/3d/…/3a — every divergent
byte of the staged gate.

## THE ROW-MAP LAW (corrects the capture's reading)

The u1 header's cursors decode: c8/cc/d0/dc ride Σwalked = 16 (rows
alias into the next area) while **d4/d8/e0/e4 are UNADVANCED (rows
direct)** — so the d8 row IS d8[0..19] and its `d8[15] = 0xf4` is a real
arena byte (the pass-2 stage-D tail's `cc − (120·maxcc+50)/100`
wrapping, visible as f4 at stage-E entry in h2). The staged literal's
17th "leak" byte story (and round 113's truncation of it) was wrong; the
port now reproduces the f4 and the gate pins it.

## Gates

hwh-tts 175/0 (lib, all pinned arena gates green — the rewrite regressed
nothing); silence_capture_gate 11/0 +1 ignored; workspace numbers in the
PROGRESS row; `hwh-play-audio bioclass.hhi` re-run on a CLEARED tts
cache (the arena feeds the pitch column → every render changed).
