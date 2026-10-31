#!/bin/sh
# STAGE43.SH - host-side staging for the skel43 GATE LINK (hh16-ord43-spec
# Â§7.1; ticket 004 org 20261022-1903). The boot-proven decomp/twin link set
# (DGDGATE.BAT + DGH16/DGUNL, boot 4 gate-green) widened into the
# skel27-discipline kit: staging dir work/SKEL43, kit batch D:\SKEL43.BAT,
# TLINK /Tw via the S43H16.RSP + S43UNL.RSP pair.
# Touches ONLY work/SKEL43/** and work/SKEL43.BAT. NO BOOT here - the CEO
# owns every boot; the runbook is decomp/skel43/RUNBOOK43.md, the runner is
# RUN43.SH.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
SRC2="$(dirname "$SDIR")"
TWIN="$SRC2/twin"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
mkdir -p "$W/SKEL43/OBJ" "$W/SKEL43/SRC" "$W/SKEL43/DEF" "$W/SKEL43/INC"
# --- DEF-copy drift guard: the kit's DEF copies must equal decomp/ originals
cmp -s "$SDIR/HH16.DEF"   "$SRC2/HH16.DEF"   || { echo "DEF DRIFT: HH16.DEF";   exit 9; }
cmp -s "$SDIR/UNLOCK.DEF" "$SRC2/UNLOCK.DEF" || { echo "DEF DRIFT: UNLOCK.DEF"; exit 9; }
# --- the gate-link TUs: the twin kit verbatim (C0W + WinMain + the DGD*
# --- band + DGREC) - plus this window's widening cells (ticket 003):
# --- SEG40C/SEG41C variants, EXT43 scaffold, ordinal-cushion pads.
for f in DGDDE.CPP DGDDS.CPP DGDDT.CPP DGREC.CPP C0WG.ASM; do
  cp "$TWIN/$f" "$W/SKEL43/SRC/"
done
cp "$TWIN/DGMAIN.C" "$W/SKEL43/SRC/"
# --- the WIDENING cells (ticket 003-task-skel43-widen, org 20261022-2100;
# --- UN-41 set ticket 002-task-unlock41, org 20261022-2300): SEG40C =
# --- the ord-40 triple set (HH16 H-cells in S43H16.RSP, UNLOCK U-cells
# --- in S43UNL.RSP; twin immediates bound per binary), SEG41C = the
# --- ord-41 HH16 + UNLOCK sets (S41CU.ASM RETIRED from the kit wiring -
# --- the UN-41 cells own the SEG41C physical; the file stays in
# --- decomp/skel43/ as the record); EXT43 = the ord-1 scaffold;
# --- S43PADH/S43PADU = the first-appearance ordinal cushions. All gated
# --- host-side (see decomp/target/skel43-widen-2026-10-22.md +
# --- decomp/target/unlock41-2026-10-22.md + ticket 005-task-p2-wire43 +
# --- ticket 005-r2 / readout 007 (doc p2-mass2-2026-10-23): the SEG15C
# --- + SEG42D bands, then the batch-2 SEG07C/SEG27C/SEG38C sets (42
# --- cells); the pads are now FIVE runs per binary (S43P{A2,A3,B2,B3,B4}{H,U})
# --- so ordinals 7/15/27/38 go to the real cells by first appearance;
# --- S43PADH/U + the batch-1 splits are retired records). ord-9 (ticket
# --- 003-task-wire9-exe, doc p2-mass3-2026-10-23): the pads are now SIX
# --- runs per binary (S43P{A2,A3,A4,B2,B3,B4}{H,U}) - PA3 shrunk to
# --- SEG08C, new PA4 = SEG10C..SEG14C behind the SEG09C cell group.
# --- W-E1 (ticket 001-exe-compose, doc exe19-26-wiring-2026-10-24):
# --- the pads are now SEVEN runs per binary (S43P{A2,A3,A4,B2A,B2B,B3,
# --- B4}{H,U}) - PB2 splits into PB2A = SEG16C..SEG18C + PB2B =
# --- SEG20C..SEG25C so the real SEG19C/SEG26C cells take DEF ordinals
# --- 19/26 by first appearance; S43PB2H/U retire (files stay in
# --- decomp/skel43/ as records, the S43PADH precedent).
# --- W-E2 (ticket 003-exe-w2, run 20261024-0252): the pads are now
# --- EIGHT runs per binary (S43P{A2,A3,A4A,B2A,B2B,B3,B4}{H,U}) -
# --- PA4 splits into PA4A = SEG11C..SEG13C (slotted BETWEEN the
# --- SEG10C/SEG14C bands) so the real ord-10/ord-14 cells take DEF
# --- ordinals 10/14 by first appearance; S43PA4H/U retire (files stay
# --- in decomp/skel43/ as records, the S43PADH precedent).
# --- W-3 (ticket 002-exe-w3, run 20261024-0401): the pads are now
# --- SIX runs per binary (S43P{A2,A4A,B2A,B2B,B3,B4}{H,U}) - PA3
# --- retires (the real SEG08C chain takes DEF ordinal 8 by first
# --- appearance) and PB3 shrinks to SEG29C..SEG37C (the real SEG28C
# --- chain slots before it); S43PA3H/U retire (files stay in
# --- decomp/skel43/ as records, the S43PADH precedent).
# --- W-4 (ticket 002-exe-w4, run 20261024-0705): PB3 shrinks again to
# --- SEG29C..SEG35C - the real SEG36C/SEG37C chains (4+7 cells per
# --- binary) slot AFTER the pad by first appearance; the EXT43
# --- @Op36_*/@Op37_* scaffolds (14+18) retire atomically and 16 new
# --- mints land (113 -> 97 inert retfs).
# --- W-5 (ticket 002-exe-w5, run 20261024-0800): the pads are now
# --- EIGHT files per binary (S43P{A2A,A2B,A4A,B2C,B2D,B2B,B3,B4}{H,U})
# --- - PA2 splits into PA2A = SEG02C + PA2B = SEG04C..SEG06C and PB2A
# --- splits into PB2C = SEG16C + PB2D = SEG18C so the real SEG03C
# --- (11,255 B, rank 7) and SEG17C (7,474 B, rank 8) chains take DEF
# --- ordinals 3/17 by first appearance; S43PA2H/U + S43PB2AH/U retire
# --- (files stay in decomp/skel43/ as records, the S43PB2H precedent).
# --- The EXT43 @Op17_* scaffolds (2) retire atomically and 26 new
# --- mints land (97 -> 121 inert retfs); ord 17 parks 3 self-9a far
# --- calls RAW (the fold law's measured trigger, the W-3 ord-10
# --- precedent); ord 3 measures zero fold sites.
# --- W-6 (ticket 003-exe-w6, run 20261024-0900): NO new pad files -
# --- two SHRINKS: S43PA2B drops to SEG04C..SEG05C (the real SEG06C
# --- cell, 248 B, slots after it - DEF ordinal 6) and S43PB2B drops
# --- to SEG21C..SEG25C (the real SEG20C chain, 16,267 B, rank 9,
# --- slots before it - DEF ordinal 20). THE FIXDELTA FORM lands
# --- (first use): ord 6's fixup tables differ per binary (11/11
# --- records, identical soffset sets; the three (23,*) far-call
# --- targets shift in UNLOCK: H {0c15,0c3b,0d1a} vs U
# --- {0c0c,0c32,0d11}) - per-binary EMITTED rows, per-side EXTRN
# --- demands, the EXT43 union covers both sides (6 distinct @Op23_*
# --- names). The EXT43 @Op20_* scaffolds (16) retire atomically and
# --- 19 new mints land (121 -> 124 inert retfs); both ords measure
# --- ZERO self-9a far-calls (the fold law stands, tool-checked).
# --- W-7 (ticket 001-exe-w7, run 20261024-1000): the BATCHED rank
# --- take - SIX ords per binary (SEG29C 11,756 rank 10 plain twin
# --- 838/239 + SEG13C 27,621 rank 12 / SEG11C 7,680 rank 13 /
# --- SEG32C 6,315 rank 14 / SEG30C 2,451 rank 15 / SEG22C 4,842
# --- rank 16, the one-pass-fixdelta class; 82 cells, 121,330 B per
# --- pass). Geometry: PA4A shrinks to SEG12C only (SEG11C slots
# --- before it, SEG13C after); PB2B splits into PB2E = SEG21C +
# --- PB2F = SEG23C..SEG25C (SEG22C between); PB3 splits into
# --- PB3A = SEG31C + PB3B = SEG33C..SEG35C (SEG29C + SEG30C before,
# --- SEG32C between) - DEF ordinals 11/13/22/29/30/32 by first
# --- appearance; S43PB2BH/U + S43PB3H/U retire (files stay in
# --- decomp/skel43/ as records). The pads are now TEN files per binary
# --- (S43P{A2A,A2B,A4A,B2C,B2D,B2E,B2F,B3A,B3B,B4}{H,U}). The fold
# --- law triggers on ord 11 (11 self-9a parks RAW) and ord 22 (4);
# --- 29/13/32/30 measure zero. The EXT43 @Op29_*/@Op11_*/@Op32_*/
# --- @Op22_* scaffolds (22) retire atomically and 181 new mints land
# --- (124 -> 283 inert retfs); ord 13's four mid-fn scaffolds stay
# --- (the landed-provider debt class).
# --- W-8 (ticket 001-exe-w8, run 20261024-1200): the BATCHED rank
# --- take - FOUR ords per binary (SEG34C 11,849 rank 17 / SEG18C
# --- 6,628 rank 18 / SEG12C 6,693 rank 19 / SEG25C 7,999 rank 20,
# --- ALL the one-pass-fixdelta class; 48 cells, 66,338 B per pass;
# --- fresh exe_twin.py re-measure this round, no substitution).
# --- Geometry: S43PA4A + S43PB2D RETIRE (SEG12C and SEG18C were their
# --- only coverage - the real chains slot exactly where the pads
# --- were); PB2F tail shrink to SEG23C..SEG24C (SEG25C cells after
# --- it); PB3B splits into PB3C = SEG33C + PB3D = SEG35C (SEG34C
# --- between) - DEF ordinals 12/18/25/34 by first appearance;
# --- S43PA4AH/U + S43PB2DH/U + S43PB3BH/U retire (files stay in
# --- decomp/skel43/ as records). The pads are now NINE files per binary
# --- (S43P{A2A,A2B,B2C,B2E,B2F,B3A,B3C,B3D,B4}{H,U}). THE DEAD-TILE
# --- SPLIT LAW (first use): ord 34's fns [0x020c,0x0a24) and
# --- [0x0bbd,0x1f39) and ord 12's fn [0x0f43,0x1781) exceed the
# --- 250-line kit hard-assert with no interior fn start - they are
# --- byte-bisected at fixup-window-safe offsets (0x0618/0x109c/0x157b/
# --- 0x1a5a in ord 34; 0x1362 in ord 12), cells stay DB-verbatim,
# --- every boundary tool-asserted (fn start or split point). The fold
# --- law triggers on ord 18 (8 self-9a parks RAW), ord 12 (17) and
# --- ord 25 (8) - 33 parks; ord 34 measures zero. The EXT43 @Op12_*/
# --- @Op18_*/@Op25_* scaffolds (26) retire atomically and 158 new
# --- mints land (283 -> 415 inert retfs); ord 34 carried zero.
# --- W-9 (ticket 001-exe-w9, run 20261024-1400): the fixdelta trio -
# --- THREE ords per binary (SEG4C 7,998 rank 21 / SEG21C 7,537 rank
# --- 22 / SEG24C 8,103 rank 23, ALL the one-pass-fixdelta class; 40
# --- cells, 47,276 B per pass; fresh exe_twin.py re-measure this
# --- round, no substitution). Geometry: S43PB2E RETIRES (SEG21C was
# --- its only coverage - the real chain slots exactly where the pad
# --- was); S43PA2B head shrink to SEG05C only (the SEG4C chain
# --- slots before it); S43PB2F tail shrink to SEG23C only (the
# --- SEG24C chain slots after it) - DEF ordinals 4/21/24 by first
# --- appearance; S43PB2EH/U retire (files stay in decomp/skel43/ as
# --- records). The pads are now EIGHT files per binary
# --- (S43P{A2A,A2B,B2C,B2F,B3A,B3C,B3D,B4}{H,U}). The DEAD-TILE
# --- SPLIT LAW (W-8) reapplies: ord 4's fn [0x0717,0x0bdb) exceeds
# --- the 250-line kit hard-assert with no interior fn start -
# --- byte-bisected at fixup-window-safe 0x0979, cells stay
# --- DB-verbatim, every boundary tool-asserted. The fold law
# --- triggers on ord 4 (8 self-9a parks RAW) and ord 21 (11); ord 24
# --- measures zero - 19 parks. The EXT43 @Op4_*/@Op21_* scaffolds
# --- (31) retire atomically and 93 new mints land (415 -> 477 inert
# --- retfs); ord 24 carried zero.
# --- W-10a (ticket 001-exe-w10a, run 20261024-1600): THE RELAY
# --- BATCH - FOUR ords per binary (SEG33C 3,660/3,637 / SEG23C
# --- 4,315/4,307 / SEG16C 7,386/7,301 / SEG35C 7,290/7,218, H/U;
# --- 48 cells, 22,651 + 22,463 = 45,114 B per pass; fresh
# --- exe_twin.py + relay_scope.py re-measure this round, no
# --- substitution) per the relay spec (readout 003-relay-scope):
# --- the -68 B law restated - same function set re-laid-out per
# --- binary (fn counts EQUAL 37/37, 45/45, 26/26, 53/53), so the
# --- cells are PER-SIDE CHAINS at each binary's own walked fn
# --- starts (the W-8 H==U span-table assert DROPPED; correspondence
# --- by chain index). THE PER-BINARY LENGTH-EQUALITY GATE (new):
# --- sum of chain cells == the side's own iso segment len
# --- (gate660.py PASS x8). THE RELAY MINT LAW: every walked fn
# --- start per side gets that side's PUBLIC (36 shared +1/1,
# --- 27 +18/18, 11 +15/15, 7 +46/46 names), so the EXT43
# --- @Op33_* x7 / @Op23_* x17 / @Op16_* x2 / @Op35_* x20 scaffolds
# --- (46) retire atomically and 93 new mints land (477 -> 524
# --- inert retfs; 9 H-only + 7 U-only per-side demands). Geometry:
# --- S43PB2C + S43PB2F + S43PB3C + S43PB3D ALL RETIRE (each was
# --- its ord's only coverage - the chains slot exactly where the
# --- pads were) - DEF ordinals 33/23/16/35 by first appearance;
# --- S43PB2CH/U + S43PB2FH/U + S43PB3CH/U + S43PB3DH/U retire
# --- (files stay in decomp/skel43/ as records). The pads are now
# --- FOUR files per binary (S43P{A2A,A2B,B3A,B4}{H,U}). The fold
# --- law triggers on ord 23 (1 self-9a park RAW per side) and ord
# --- 35 (14 per side); ords 33/16 measure zero - 30 parks. The
# --- DEAD-TILE SPLIT LAW per side (the relay delta: per-side split
# --- tables): ord 16's run bands (walked fnB only 30% of the
# --- segment) bisected at fixup-window-safe offsets - H
# --- 0x0656/0x0940/0x0c28/0x0f14/0x11ff, U
# --- 0x064c/0x092b/0x0c0b/0x0eec/0x11cc; ord 35 H 0x0c19/0x0fda,
# --- U 0x0bd1/0x0f92; cells stay DB-verbatim. Ord 16's +85 = five
# --- HH16-only 17-B table-init entries (c7 87 disp16 imm16) -
# --- plain DB rows in the H cells (the relay spec section 1).
# --- W-10b (ticket 001-exe-w10bc, run 20261027-1100): THE ORD-5 RELAY
# --- TAKE - SEG05C 15,689/15,985 (H/U; 11+12 cells,
# --- 31,674 B per pass; the resume kit 001-exe-w10bc
# --- section 2 pre-measures, restored-instrument re-verify this
# --- round). The bespoke UNLOCK-longer case: the U-only ~292-B
# --- duplicated block U[0x17ad,0x18d1) rides DB-verbatim in the
# --- U-side cells (targets exist in H's own fixups - a re-encoded
# --- duplicate, not new logic). Zero fold parks (self-9a 0/0);
# --- the 6-step staircase -1,-1,-212,+14,-95,-1 -> -296.
# --- Geometry: the chains slot exactly where S43PA2B was (between
# --- HC511F3E and H0000F8); S43PA2B RETIRES (SEG05C was its only
# --- coverage since the W-9 head shrink) - DEF ordinal 5 by first
# --- appearance; S43PA2BH/U retire records (files stay in
# --- decomp/skel43/). The pads are now THREE files per binary
# --- (S43P{A2A,B3A,B4}{H,U}).
# --- W-10c (ticket 001-exe-w10bc, run 20261027-1100): THE ORD-31
# --- RELAY TAKE - SEG31C 27,522/27,282 (H/U; 20+20 cells,
# --- 54,804 B per pass; the resume kit 001-exe-w10bc
# --- section 2 pre-measures, restored-instrument re-verify this
# --- round). The 17-step staircase (+240 cum; head +68 at
# --- 0x048a); run1's +29 an optimizer-isolate fragment (the
# --- REBUILD.md:182 precedent); IMP 93 H / 80 U into the landed
# --- @OpIMP umbrellas; 5 shared + 206/206 mints (the heaviest
# --- load); zero fold parks (self-9a 0/0).
# --- Geometry: the chains slot exactly where S43PB3A was (after
# --- H000061E/H061E993, before H00006BE); S43PB3A RETIRES (SEG31C
# --- was its only coverage since the W-7 PB3 split) - DEF
# --- ordinal 31 by first appearance; S43PB3AH/U retire records
# --- (files stay in decomp/skel43/). The pads are now TWO files
# --- per binary (S43P{A2A,B4}{H,U}).
# --- W-10d (ticket 003-exe-f1-39, run 20261027-1100): THE ORD-39
# --- RELAY TAKE - SEG39C 2,879/2,879 (H/U; 2+2 cells,
# --- 5,758 B per pass; fresh ground truth
# --- gt_f1_39.py re-measures, ALL GREEN). THE ATLAS-GAP TWIN:
# --- len delta +0, the shift staircase ONE local canceling
# --- pair (-54@0x04aa +54@0x0559, sum +0, assert-locked);
# --- elsewhere byte-aligned in place, differing in masked
# --- non-fixup clusters only; fixup tables BYTE-IDENTICAL
# --- (record-run
# --- md5 edb3051742 both sides); fn starts 21/21 EQUAL (all
# --- class 1E) - 21 shared + 0/0 mints, the lightest load;
# --- all 52 st3 sites cross-seg; zero fold parks (self-9a
# --- 0/0).
# --- Geometry: the chains slot exactly where S43PB4 was (after
# --- H23C1674/U23C1674, before H000006A/U000006A); S43PB4
# --- RETIRES (SEG39C was its only coverage, the twin row) -
# --- DEF ordinal 39 by first appearance; S43PB4H/U retire
# --- records (files stay in decomp/skel43/). The pads are now
# --- ONE file per binary (S43PA2A{H,U}).
# --- F1-42 (ticket 004-exe-f1-42, 20261027-1100, lane ExeF1b): the
# --- C0W RTL leaf seed mint. The 7 unresolved C0W leaves
# --- (__ExceptInit, _exit, __exit, __exitbuf, __exitfopen,
# --- __exitopen, __setupio) mint inert in EXT43 (+7 B to ord-1);
# --- the __ExceptInit seed's CWL C++-EH/typeinfo extraction dies:
# --- _TEXTB/_TEXTC vanish, cseg 43, the 16-B island lands at
# --- ord-42 (target slot; the F1-42 falsifier = the boot).
# --- The C0W build is UNCHANGED (decomp/twin/C0WG.ASM, the line-22
# --- staging; the seed census, not the C0W, was the pull's root).

# --- F4 (ticket 006-exe-f4-2, 20261027-1100, lane ExeF4 + CEO
# --- wiring): the ord-2 SEG02C chains: HH16 6,085-B live chain
# --- (4 cells) / UNLOCK 179-B stub trio (1 cell); the S43PA2A pads
# --- RETIRE (the last pads; all ordinals 1..42 wired). The export
# --- public @Op2_0289$qnv rides H00004CC (DEF EXPORTS pass =
# --- ticket 008-task-filetail). Canonical FN0717 -> @Op4_0717$qnv
# --- (H+U cells), FN0c76 -> @Op22_0c76$qnv (H): zero body bytes.

# --- F2+F3 COMBINED (tickets 005-exe-f2-43 + 007-exe-f3-1, run
# --- 20261027-1100, lane F2Wiring): the ord-43 DGROUP round + the
# --- ord-1 band chain. F2: 112 authored cells (59 DGH / 53 DGU),
# --- 11 falsifier stems stay records (cp-list excluded); 53/48
# --- wired cells + the DGBSSH/DGBSSU _BSS sizing carriers
# --- (16,108 zero B each) stage; 144/140 DD FAR PTR rows, 129/125
# --- @Op43_* exact-offset pins; EXT43 +19 inert retfs (11 F2
# --- truly-absent mints + 8 F3 new-scaffold; 476 -> 495). F3: the
# --- 14-cell per-side band chain [0x09f7,0x5376), 148 band mints
# --- per side, band-start 2,551 + 18,815 = 21,366 exact. DEF:
# --- export rows gain the per-entry RESIDENT flag (both copies,
# --- the drift guard holds). Battery: obj_gate --asm 101+2+28,
# --- gate660{,b,c,d} + padord_w10e + union660* + pad_check 48/0
# --- + union_f4_2 + gate_f4_2 + dgroup_fixups targets unchanged.
for f in DGBSSH.ASM \
         DGBSSU.ASM \
         DGH00BA.ASM \
         DGH01C2.ASM \
         DGH01CA.ASM \
         DGH06FA.ASM \
         DGH0702.ASM \
         DGH07CA.ASM \
         DGH0832.ASM \
         DGH0B6E.ASM \
         DGH0C96.ASM \
         DGH0F76.ASM \
         DGH0F82.ASM \
         DGH11EA.ASM \
         DGH11FA.ASM \
         DGH1380.ASM \
         DGH15AB.ASM \
         DGH18D2.ASM \
         DGH1B8D.ASM \
         DGH1BC4.ASM \
         DGH1BC8.ASM \
         DGH1F08.ASM \
         DGH2B38.ASM \
         DGH31F5.ASM \
         DGH32FC.ASM \
         DGH330A.ASM \
         DGH34F5.ASM \
         DGH3500.ASM \
         DGH35B5.ASM \
         DGH368C.ASM \
         DGH377E.ASM \
         DGH378E.ASM \
         DGH37C0.ASM \
         DGH3BD5.ASM \
         DGH3C7C.ASM \
         DGH3EC6.ASM \
         DGH3EDE.ASM \
         DGH3FDC.ASM \
         DGH412C.ASM \
         DGH41C1.ASM \
         DGH4226.ASM \
         DGH45B6.ASM \
         DGH4758.ASM \
         DGH4818.ASM \
         DGH49BB.ASM \
         DGH4A36.ASM \
         DGH4A66.ASM \
         DGH4B78.ASM \
         DGH4C2F.ASM \
         DGH4CA4.ASM \
         DGH4DC3.ASM \
         DGH4DFA.ASM \
         DGH4E54.ASM \
         DGH4E68.ASM \
         DGH4EA4.ASM \
         DGU00B8.ASM \
         DGU0120.ASM \
         DGU045C.ASM \
         DGU0584.ASM \
         DGU0864.ASM \
         DGU0870.ASM \
         DGU0AD8.ASM \
         DGU0AEE.ASM \
         DGU0C70.ASM \
         DGU0E9F.ASM \
         DGU11C6.ASM \
         DGU1481.ASM \
         DGU14B0.ASM \
         DGU14B4.ASM \
         DGU17F4.ASM \
         DGU2424.ASM \
         DGU2AE1.ASM \
         DGU2BE8.ASM \
         DGU2BF2.ASM \
         DGU2DDD.ASM \
         DGU2DE1.ASM \
         DGU2E96.ASM \
         DGU2E9D.ASM \
         DGU2F8F.ASM \
         DGU2FA0.ASM \
         DGU2FD4.ASM \
         DGU33E7.ASM \
         DGU348E.ASM \
         DGU36D8.ASM \
         DGU36F0.ASM \
         DGU37EE.ASM \
         DGU393E.ASM \
         DGU39D3.ASM \
         DGU3A38.ASM \
         DGU3DC8.ASM \
         DGU3F6A.ASM \
         DGU402A.ASM \
         DGU41CD.ASM \
         DGU4248.ASM \
         DGU4278.ASM \
         DGU438A.ASM \
         DGU4441.ASM \
         DGU44B6.ASM \
         DGU45D5.ASM \
         DGU460C.ASM \
         DGU4666.ASM \
         DGU467A.ASM \
         DGU46B6.ASM \
         C0WH.ASM \
         C0WU.ASM \
         CGPADH.ASM \
         CGPADU.ASM \
         HH001.ASM \
         HH002.ASM \
         HH003.ASM \
         HH004.ASM \
         HH005.ASM \
         HH006.ASM \
         HH007.ASM \
         HH008.ASM \
         HH009.ASM \
         UH001.ASM \
         UH002.ASM \
         UH003.ASM \
         UH004.ASM \
         UH005.ASM \
         UH006.ASM \
         UH007.ASM \
         UH008.ASM \
         UH009.ASM \
         H09F7D0A.ASM \
         H0D0AF43.ASM \
         HF4313C2.ASM \
         H3C2189A.ASM \
         H89A1F52.ASM \
         HF52292C.ASM \
         H92C2F82.ASM \
         HF82360B.ASM \
         H60B3D87.ASM \
         HD874221.ASM \
         H2214852.ASM \
         H8524E0C.ASM \
         HE0C52A5.ASM \
         H2A55376.ASM \
         U09F7D0A.ASM \
         U0D0AF43.ASM \
         UF4313C2.ASM \
         UFPINI43.ASM \
         HFPINI43.ASM \
         U3C2189A.ASM \
         U89A1F52.ASM \
         UF52292C.ASM \
         U92C2F82.ASM \
         UF82360B.ASM \
         U60B3D87.ASM \
         UD874221.ASM \
         U2214852.ASM \
         U8524E0C.ASM \
         UE0C52A5.ASM \
         U2A55376.ASM \
         H00004CC.ASM \
         H04CCADB.ASM \
         HADB1108.ASM \
         H10817C5.ASM \
         U0000B3.ASM \
         H00006C2.ASM \
         H06C2B3F.ASM \
         U00006C2.ASM \
         U06C2B3F.ASM \
         H00004ED.ASM \
         H04EDA51.ASM \
         H0A51F44.ASM \
         HF4414FB.ASM \
         H4FB1A97.ASM \
         HA97202A.ASM \
         H02A268D.ASM \
         H68D2B61.ASM \
         HB613014.ASM \
         H01435F2.ASM \
         H5F23AD9.ASM \
         HAD9421D.ASM \
         H21D47E9.ASM \
         H7E94D6F.ASM \
         HD6F52AD.ASM \
         H2AD57B0.ASM \
         H7B05D4C.ASM \
         HD4C634C.ASM \
         H34C689D.ASM \
         H89D6B82.ASM \
         U00004A9.ASM \
         U04A9A0D.ASM \
         U0A0DF00.ASM \
         UF0014B7.ASM \
         U4B71A53.ASM \
         UA531FE6.ASM \
         UFE62649.ASM \
         U6492B66.ASM \
         UB6630C6.ASM \
         U0C63625.ASM \
         U6253D62.ASM \
         UD624467.ASM \
         U46748F8.ASM \
         U8F84ED5.ASM \
         UED55394.ASM \
         U3945845.ASM \
         U8455E40.ASM \
         UE406349.ASM \
         U34967F6.ASM \
         U7F66A92.ASM \
         H0000583.ASM \
         H0583A75.ASM \
         HA7510C9.ASM \
         H0C91412.ASM \
         H4121B72.ASM \
         HB72206C.ASM \
         H06C260F.ASM \
         H60F2ACD.ASM \
         HACD3561.ASM \
         H5613BA7.ASM \
         HBA73D49.ASM \
         U0000583.ASM \
         U0583A75.ASM \
         UA7510C9.ASM \
         U0C91412.ASM \
         U4121B70.ASM \
         UB702038.ASM \
         U038240F.ASM \
         U40F2940.ASM \
         U9402BF5.ASM \
         UBF53689.ASM \
         U6893D58.ASM \
         UD583E71.ASM \
         H000006A.ASM H55B.ASM H55C.ASM H55D.ASM H55E.ASM H55F.ASM \
         H55G.ASM H55H.ASM H55I.ASM H3C2FD64.ASM \
         H0000E8.ASM H00E8A2D.ASM HA2DE8.ASM HAE8C38.ASM \
         U000006A.ASM U55B.ASM U55C.ASM U55D.ASM U55E.ASM U55F.ASM \
         U55G.ASM U55H.ASM U55I.ASM U3C2FD64.ASM \
         U0000E8.ASM U00E8A2D.ASM UA2DE8.ASM UAE8C38.ASM \
         H00002EF.ASM H02EF463.ASM H04636DE.ASM H06DE918.ASM \
         H0918D0D.ASM H0000010.ASM \
         U00002EF.ASM U02EF463.ASM U04636DE.ASM U06DE918.ASM \
         H00003CB.ASM \
         H03CB7B7.ASM \
         H07B794A.ASM \
         H094ABE4.ASM \
         H0BE4ED2.ASM \
         HED21378.ASM \
         H37818E8.ASM \
         H8E81DF3.ASM \
         HDF3201B.ASM \
         H0000187.ASM \
         H018748E.ASM \
         H048E843.ASM \
         H0843B2A.ASM \
         H0B2AF4E.ASM \
         HF4E1202.ASM \
         H0000393.ASM \
         H03936DD.ASM \
         H06DD987.ASM \
         H0987DCF.ASM \
         HDCF123C.ASM \
         H23C1674.ASM \
         U00003CB.ASM \
         U03CB7B7.ASM \
         U07B794A.ASM \
         U094ABE4.ASM \
         U0BE4ED2.ASM \
         UED21378.ASM \
         U37818E8.ASM \
         U8E81DF3.ASM \
         UDF3201B.ASM \
         U0000187.ASM \
         U018748E.ASM \
         U048E843.ASM \
         U0843B2A.ASM \
         U0B2AF4E.ASM \
         UF4E1202.ASM \
         U0000393.ASM \
         U03936DD.ASM \
         U06DD987.ASM \
         U0987DCF.ASM \
         UDCF123C.ASM \
         U23C1674.ASM \
         H9A.ASM H9B.ASM H9C.ASM H9D.ASM \
         H9E.ASM H9F.ASM H9G.ASM H9H.ASM \
         U9A.ASM U9B.ASM U9C.ASM U9D.ASM \
         U9E.ASM U9F.ASM U9G.ASM U9H.ASM \
         H00001A8.ASM H01A84DA.ASM H04DA860.ASM H0860C7D.ASM \
         HC7D104E.ASM H04E132C.ASM H32C18C2.ASM H8C21A8B.ASM \
         U00001A8.ASM U01A84DA.ASM U04DA860.ASM U0860C7D.ASM \
         UC7D104E.ASM U04E132C.ASM U32C18C2.ASM U8C21A8B.ASM \
         H0000191.ASM H0191791.ASM H0791B91.ASM HB91141C.ASM H41C1BAC.ASM \
         U0000191.ASM U0191791.ASM U0791B91.ASM UB91141C.ASM U41C1BAC.ASM \
         H000057C.ASM H057CBD7.ASM HBD71158.ASM H15817A2.ASM \
         H7A21D3A.ASM HD3A1E9C.ASM \
         U000057C.ASM U057CBD7.ASM UBD71158.ASM U15817A2.ASM \
         U7A21D3A.ASM UD3A1E9C.ASM \
         H00007DE.ASM H07DED30.ASM HD30138A.ASM H38A1930.ASM \
         H9301F3A.ASM HF3A2499.ASM H4993CDD.ASM HCDD46D1.ASM \
         H6D15125.ASM H1255DEC.ASM HDEC6391.ASM H3916690.ASM \
         U00007DE.ASM U07DED30.ASM UD30138A.ASM U38A1930.ASM \
         U9301F3A.ASM UF3A2499.ASM U4993CDD.ASM UCDD46D1.ASM \
         U6D15125.ASM U1255DEC.ASM UDEC6391.ASM U3916690.ASM \
         H0000581.ASM H0581BD9.ASM HBD91173.ASM H173170A.ASM \
         H70A1D91.ASM HD911FD7.ASM \
         U0000581.ASM U0581BD9.ASM UBD91173.ASM U173170A.ASM \
         U70A1D91.ASM UD911FD7.ASM \
         H0000617.ASM H0617B4D.ASM H0B4DFAB.ASM \
         U0000617.ASM U0617B4D.ASM U0B4DFAB.ASM \
         H00005E2.ASM H05E2BE8.ASM HBE8103C.ASM H03C15B5.ASM \
         H5B519AE.ASM H9AE1CD9.ASM HCD91FCC.ASM \
         U00005E2.ASM U05E2BE8.ASM UBE8103C.ASM U03C15B5.ASM \
         U5B519AE.ASM U9AE1CD9.ASM UCD91FCC.ASM \
         H0000457.ASM H0457836.ASM H0836ED5.ASM HED511C8.ASM \
         U0000457.ASM U0457836.ASM U0836ED5.ASM UED511C8.ASM \
         H0000627.ASM H0627D23.ASM HD23125F.ASM H25F1895.ASM \
         H895201F.ASM H01F26C9.ASM H6C92BF7.ASM \
         U0000627.ASM U0627D23.ASM UD23125F.ASM U25F1895.ASM \
         U895201F.ASM U01F26C9.ASM U6C92BF7.ASM \
         H00005E7.ASM H05E7B10.ASM H0B10FFF.ASM HFFF15F2.ASM \
         H5F21986.ASM H9861D32.ASM \
         U00005E7.ASM U05E7B10.ASM U0B10FFF.ASM UFFF15F2.ASM \
         U5F21986.ASM U9861D32.ASM \
         H00005CF.ASM H05CFB82.ASM HB8210BD.ASM H0BD1696.ASM \
         H6961BB9.ASM HBB921B1.ASM H1B1292C.ASM H92C2FFF.ASM \
         HFFF3390.ASM H39038EF.ASM H8EF3A75.ASM HA753F8B.ASM \
         U00005CF.ASM U05CFB82.ASM UB8210BD.ASM U0BD1696.ASM \
         U6961BB9.ASM UBB921B1.ASM U1B1292C.ASM U92C2FFF.ASM \
         UFFF3390.ASM U39038EF.ASM U8EF3A75.ASM UA753F8B.ASM \
         H0000F8.ASM U0000F8.ASM \
         H00004C6.ASM H04C6A76.ASM H0A76F9B.ASM HF9B14FF.ASM \
         H4FF1B30.ASM HB302108.ASM H108270A.ASM H70A2C76.ASM \
         HC762DEC.ASM \
         U00004C6.ASM U04C6A76.ASM U0A76F9B.ASM UF9B14FF.ASM \
         U4FF1B30.ASM UB302108.ASM U108270A.ASM U70A2C76.ASM \
         UC762DEC.ASM \
         H0000684.ASM H0684D89.ASM HD891456.ASM H4561C39.ASM \
         HC39251A.ASM H51A2ADF.ASM HADF30B4.ASM H0B4370A.ASM \
         H70A3EA7.ASM HEA7415B.ASM H15B486B.ASM H86B5003.ASM \
         H00357C4.ASM H7C460C9.ASM H0C968EC.ASM H8EC6BE5.ASM \
         U0000684.ASM U0684D89.ASM UD891456.ASM U4561C39.ASM \
         UC39251A.ASM U51A2ADF.ASM UADF30B4.ASM U0B4370A.ASM \
         U70A3EA7.ASM UEA7415B.ASM U15B486B.ASM U86B5003.ASM \
         U00357C4.ASM U7C460C9.ASM U0C968EC.ASM U8EC6BE5.ASM \
         H0000653.ASM H0653CF8.ASM HCF81335.ASM H33519CF.ASM \
         H9CF1E00.ASM \
         U0000653.ASM U0653CF8.ASM UCF81335.ASM U33519CF.ASM \
         U9CF1E00.ASM \
         H00006BE.ASM H06BEC16.ASM HC161172.ASM H1721555.ASM \
         H55518AB.ASM \
         U00006BE.ASM U06BEC16.ASM UC161172.ASM U1721555.ASM \
         U55518AB.ASM \
         H000061E.ASM H061E993.ASM \
         U000061E.ASM U061E993.ASM \
         H000050F.ASM H050F944.ASM H0944F13.ASM HF1312EA.ASM \
         U000050F.ASM U050F944.ASM U0944F13.ASM UF1312EA.ASM \
         H0000618.ASM H0618BBD.ASM HBBD109C.ASM H09C1A5A.ASM \
         HA5A21AC.ASM H1AC26CF.ASM H6CF2DCD.ASM HDCD2E49.ASM \
         U0000618.ASM U0618BBD.ASM UBBD109C.ASM U09C1A5A.ASM \
         UA5A21AC.ASM U1AC26CF.ASM U6CF2DCD.ASM UDCD2E49.ASM \
         H00004CE.ASM H04CEA16.ASM H0A16FBB.ASM HFBB1621.ASM \
         H62119E4.ASM \
         U00004CE.ASM U04CEA16.ASM U0A16FBB.ASM UFBB1621.ASM \
         U62119E4.ASM \
         H0000447.ASM H044786E.ASM H086EDCB.ASM HDCB1362.ASM \
         H3621A25.ASM \
         U0000447.ASM U044786E.ASM U086EDCB.ASM UDCB1362.ASM \
         U3621A25.ASM \
         H0000657.ASM H0657ACF.ASM H0ACFFBB.ASM HFBB13E3.ASM \
         H3E31966.ASM H9661F3F.ASM \
         U0000657.ASM U0657ACF.ASM U0ACFFBB.ASM UFBB13E3.ASM \
         U3E31966.ASM U9661F3F.ASM \
         H0000613.ASM H0613979.ASM H0979D1C.ASM HD1C11F7.ASM \
         H1F7178F.ASM H78F1C51.ASM HC511F3E.ASM \
         U0000613.ASM U0613979.ASM U0979D1C.ASM UD1C11F7.ASM \
         U1F7178F.ASM U78F1C51.ASM UC511F3E.ASM \
         H00003EB.ASM H03EB821.ASM H0821F5A.ASM HF5A1241.ASM \
         H241163E.ASM H63E1B64.ASM HB641D71.ASM \
         U00003EB.ASM U03EB821.ASM U0821F5A.ASM UF5A1241.ASM \
         U241163E.ASM U63E1B64.ASM UB641D71.ASM \
         H00003C4.ASM H03C4A43.ASM H0A43FDD.ASM HFDD1576.ASM \
         H5761B6B.ASM HB6B1FA7.ASM \
         U00003C4.ASM U03C4A43.ASM U0A43FDD.ASM UFDD1576.ASM \
         U5761B6B.ASM UB6B1FA7.ASM \
         H0000513.ASM H051395D.ASM H095DE4C.ASM \
         U0000513.ASM U051395D.ASM U095DE35.ASM \
         H00003BD.ASM H03BD8AB.ASM H08ABD8B.ASM HD8B10DB.ASM \
         U00003BD.ASM U03BD8AB.ASM U08ABDA0.ASM UDA010D3.ASM \
         H000036D.ASM H036D656.ASM H0656940.ASM H0940C28.ASM \
         H0C28F14.ASM HF1411FF.ASM H1FF14EA.ASM H4EA17D5.ASM \
         H7D51B4A.ASM HB4A1CDA.ASM \
         U000036D.ASM U036D64C.ASM U064C92B.ASM U092BC0B.ASM \
         U0C0BEEC.ASM UEEC11CC.ASM U1CC14AC.ASM U4AC178A.ASM \
         U78A1AF5.ASM UAF51C85.ASM \
         H000052F.ASM H052F974.ASM H0974C19.ASM H0C19FDA.ASM \
         HFDA1549.ASM H54919CA.ASM H9CA1C7A.ASM \
         U000051F.ASM U051F92C.ASM U092CBD1.ASM U0BD1F92.ASM \
         UF921565.ASM U5651A35.ASM UA351C32.ASM \
         U0918D0D.ASM U0000010.ASM EXT43.ASM; do
  cp "$SDIR/$f" "$W/SKEL43/SRC/"
done
# --- retired-record prune (the W-7/W-8 precedent, explicit from W-9):
# --- files that left the cp list leave the staging tree; the record
# --- copies stay in decomp/skel43/ (this round: the S43PB2C/PB2F/PB3C/
# --- PB3D pairs - the relay batch's four retirements).
rm -f "$W/SKEL43/SRC/S43PA2AH.ASM" "$W/SKEL43/SRC/S43PA2AU.ASM" \
      "$W/SKEL43/SRC/S43PB2EH.ASM" "$W/SKEL43/SRC/S43PB2EU.ASM" \
      "$W/SKEL43/SRC/S43PB2CH.ASM" "$W/SKEL43/SRC/S43PB2CU.ASM" \
      "$W/SKEL43/SRC/S43PB2FH.ASM" "$W/SKEL43/SRC/S43PB2FU.ASM" \
      "$W/SKEL43/SRC/S43PB3CH.ASM" "$W/SKEL43/SRC/S43PB3CU.ASM" \
      "$W/SKEL43/SRC/S43PB3DH.ASM" "$W/SKEL43/SRC/S43PB3DU.ASM" \
      "$W/SKEL43/SRC/S43PA2BH.ASM" "$W/SKEL43/SRC/S43PA2BU.ASM" \
      "$W/SKEL43/SRC/S43PB3AH.ASM" "$W/SKEL43/SRC/S43PB3AU.ASM" \
      "$W/SKEL43/SRC/S43PB4H.ASM" "$W/SKEL43/SRC/S43PB4U.ASM"
# --- FP carrier pre-flight (readout 079, lane F3x87): the six FP-carrier
# --- stems must carry EXACTLY the manifest's FP rows (count + sym + soff,
# --- in manifest order) BEFORE any dosbox time is burned; the sidecar
# --- injector keys off this manifest at run time (set -e aborts the
# --- stage on the first drift).
echo "--- FP carrier pre-flight (fp_sites.json vs stems) ---"
python3 - "$SDIR" <<'PYEOF'
import json, os, re, sys
sdir = sys.argv[1]
man = json.load(open(os.path.join(sdir, "fp_sites.json")))
bad = 0
for stem, st in sorted(man["stems"].items()):
    txt = open(os.path.join(sdir, stem + ".ASM"), encoding="latin1").read()
    got = re.findall(r"^\s+FP\s+(@Op\S+)\s.*?;\s*0x([0-9a-f]{4})\b",
                     txt, re.M)
    want = [(s["sym"], f"{s['soff']:04x}") for s in st["sites"]]
    if got != want:
        print(f"FP DRIFT: {stem}: {len(got)} rows != manifest "
              f"{len(want)} (or sym/soff/order mismatch)")
        bad = 1
n = sum(len(s["sites"]) for s in man["stems"].values())
print("FP carrier pre-flight:",
      f"PASS {len(man['stems'])} stems, {n} sites" if not bad else "FAIL")
sys.exit(1 if bad else 0)
PYEOF
# the RTL 8.0 C0W include set (COMMON16): cwd=D:\SKEL43\INC must resolve
# RULES.ASI to the RTL8 set (the twin law, STAGETWIN.SH + DGDGATE.BAT)
cp ~/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BCRTL8/RTLINC/COMMON16/* "$W/SKEL43/INC/"
# --- RSPs: compile cell (the EXE app tuple, DGCMP.RSP flags line verbatim,
# --- paths re-pointed D:\TWIN -> D:\SKEL43) + the two TLINK /Tw cells
cp "$SDIR"/S43CMP.RSP "$SDIR"/S43H16.RSP "$SDIR"/S43UNL.RSP "$W/SKEL43/"
# --- DEFs: the kit's staged copies of the boot-proven full DEFs
# --- (43 SEGMENTS stanzas; SEG01C-SEG41C + SEG42D + SEG43D)
cp "$SDIR/HH16.DEF" "$SDIR/UNLOCK.DEF" "$W/SKEL43/DEF/"
# the 2-line fallback DEF (spec Â§7.1 DEF row keeps it as the control;
# no skel43 RSP links it - the B-side stock-C0WL cells died at promotion)
printf 'DATA PRELOAD MOVEABLE MULTIPLE\r\nSTACKSIZE 8192\r\n' > "$W/SKEL43/DEF/DGSIMPLE.DEF"
# --- RC tail bind (readout 130, lane TailR, spec SS5): stage the two .RC
# --- sources (CRLF repo copies, string-id pool law) + the bind-cell cwd
# --- law: WORKOPT.DOS must sit in D:\ (the cwd at :link; rig-proven -
# --- without it the 32RTM tools die silently in plain-DOS sessions).
cp "$SDIR/HH16.RC" "$SDIR/UNLOCK.RC" "$W/SKEL43/"
cp "$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BORLAND/BIN/WORKOPT.DOS" "$W/SKEL43/"
# --- RES\ staging (RC header law): the image sources BRCC reads for the
# --- CURSOR/ICON statements. hh16 + unlock sets share C*.CUR, differ on
# --- I*.ICO; RUN43's host window swaps RES\ between the bind phases.
mkdir -p "$W/SKEL43/RES"
cp "$SDIR/../rc/res/hh16/"* "$W/SKEL43/RES/"
# --- COMMAND.COM CRLF law: the batch stages CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/S43.BAT" > "$W/SKEL43.BAT"
# --- 8.3 audit: every staged base <=8 chars, unique case-folded
echo "--- 8.3 audit ---"
bad=0
seen=""
for f in "$W/SKEL43"/SRC/* "$W/SKEL43"/*.RSP "$W/SKEL43"/DEF/* "$W"/SKEL43.BAT; do
  b=$(basename "$f"); base="${b%%.*}"
  low=$(printf '%s' "$base" | tr '[:upper:]' '[:lower:]')
  case " $seen " in *" $low "*) echo "8.3 COLLISION: $b"; bad=1;; esac
  seen="$seen $low"
  if [ "${#base}" -gt 8 ]; then echo "8.3 VIOLATION: $b (base ${#base})"; bad=1; fi
done
[ "$bad" -eq 0 ] && echo "8.3 audit: all staged bases legal"
# --- 126-col audit: no RSP or batch line may exceed 126 chars
echo "--- 126-col audit ---"
if awk 'length($0) > 126 { print "LONG LINE: " FILENAME ":" FNR " (" length($0) ")"; exit 1 }' \
     "$W/SKEL43"/*.RSP "$W/SKEL43.BAT"; then
  echo "126-col audit: clean"
else
  echo "126-col audit: VIOLATION"; exit 9
fi
# --- staging manifest (md5)
echo "--- staged manifest (md5) ---"
( cd "$W/SKEL43" && find . -type f \( -name "*.CPP" -o -name "*.C" -o -name "*.ASM" \
    -o -name "*.RSP" -o -name "*.DEF" \) ) | sort | while read -r f; do
  printf "%s  %s\n" "$(md5 -q "$W/SKEL43/$f")" "$f"
done
printf "%s  SKEL43.BAT\n" "$(md5 -q "$W/SKEL43.BAT")"
echo "--- next: python3 decomp/skel43/validate43.py (host-side path gate) ---"
echo "--- boot is the CEO's: sh decomp/skel43/RUN43.SH (runbook: decomp/skel43/RUNBOOK43.md) ---"
