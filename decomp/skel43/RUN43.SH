#!/bin/sh
# RUN43.SH - run the skel43 GATE LINK boot window (RUNCUT.SH discipline:
# restage via STAGE43.SH, kill zombies, boot headless-audio, poll
# SKEL43.LOG, kill, report FAIL/Fatal lines + outputs).
# BOOT POLICY: the CEO owns every boot (standing rule) - the CEO runs
# this script; the gate battery + predictions live in RUNBOOK43.md.
#
# FP-HINT TWO-PHASE WINDOW (readout 079, lane F3x87): the 219 x87
# FP-hint FIXUPP sidecars are injected HOST-SIDE into the six staged
# FP-carrier OBJs BETWEEN two dosbox boots of S43.BAT:
#   boot 1 (phase 1): BCC + TASM only; S43.BAT stops at the phase gate
# CEO law (boot-32 postmortem, readout 135): boot43's pre-launch
# `pkill -9 -f dosbox-x` is GLOBAL - NEVER run RUN43.SH concurrently
# with RUNCUT.SH or any dosbox consumer; a parallel boot kills the
# other's session mid-write (boot-32: HH16.EXE truncated 155,648).
# NEVER edit this file while a boot runs (sh re-reads by byte offset;
# boot-33 died at a mid-line parse from a live edit).
#                     and logs S43-COMPILED (the FP MACRO is DB-verbatim,
#                     TASM never emits the sidecars - 054 sec 2).
#   host window:      python3 decomp/skel43/fp_sidecar.py --work
#                     $WORK/SKEL43/OBJ  (EXTDEF + FIXUPP sidecars,
#                     manifest fp_sites.json; rc != 0 aborts the run),
#                     then python3 decomp/skel43/x_sidecar.py --work
#                     $WORK/SKEL43/OBJ (the (02 04) additive FIXUPPs,
#                     x_sites.json, lane XLane1628, 087; rc != 0 aborts).
#                     then st5_sidecar.py (the loc5/fd=0x56 subrecords,
#                     lane XLane0715, 089) then order_stamp.py (the
#                     per-block (LEDATA,FIXUPP) iso-order restamp,
#                     089 ORDER-axis law); rc != 0 aborts.
#   boot 2 (phase 2): staged S43LINK.GO makes S43.BAT jump to :link
#                     (TLINK cells + S43-DONE).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$SDIR/../.." && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGE43.SH" > /tmp/s43-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/s43-stage.log
# FX16: the pre-TASM offset-pinned provider mints (024 §5.2 - the 90
# F2 mint rows split the provider cells' DB rows at the target offsets;
# idempotent, byte-plane asserted).
python3 decomp/skel43/ext16fix.py --mint --src "$WORK/SKEL43/SRC" \
  --iso-h iso_extract/HH16.EXE --iso-u iso_extract/UNLOCK.EXE || {
  echo "FATAL: FX16 mint pass failed (FX16-MINT class)"; exit 9; }
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/SKEL43.LOG" "$WORK/SKEL43/S43LINK.GO" "$WORK/SKEL43/S43DONE.FLG" \
      "$WORK/SKEL43/S43BRC1.GO" "$WORK/SKEL43/S43BRC2.GO"

boot43() {  # boot43 <wait-marker>: boot dosbox-x, poll the LOG for the
            # marker (or dosbox exit), reap. Sets PLOG globals.
  MARK="$1"
  SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
    --conf "$SDIR/dosbox-x-s43.conf" > /tmp/dbx-s43.log 2>&1 &
  DB=$!
  TMO=900; n=0
  while [ $n -lt $((TMO / 3)) ]; do
    if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
    if [ -f "$WORK/SKEL43.LOG" ] && grep -q "$MARK" "$WORK/SKEL43.LOG" 2>/dev/null
    then echo "$MARK ~$((n*3))s"; break; fi
    sleep 3; n=$((n+1))
  done
  sleep 3
  kill -9 $DB 2>/dev/null
  pkill -9 -f dosbox-x 2>/dev/null
  grep -E "FAIL|Fatal|Error|NO-STAGE" "$WORK/SKEL43.LOG" 2>/dev/null
}

echo "=== phase 1: BCC + TASM (S43-COMPILED) ==="
boot43 "S43-COMPILED"
if ! grep -q "S43-COMPILED" "$WORK/SKEL43.LOG" 2>/dev/null; then
  echo "FATAL: phase 1 never completed (no S43-COMPILED)"; exit 9
fi
# pad_check gate view (readout 005 SS3-5): the LINK_SEQ names are
# INITCB/C0W; the RSP names are CGPADH/C0WH, and the staged twin-kit
# C0W.OBJ (compiled, never linked) would answer at 420 B. Alias:
cp "$WORK/SKEL43/OBJ/CGPADH.OBJ" "$WORK/SKEL43/OBJ/INITCB.OBJ" 2>/dev/null
cp "$WORK/SKEL43/OBJ/C0WH.OBJ" "$WORK/SKEL43/OBJ/C0W.OBJ" 2>/dev/null
# EXT43 park-surpass patch (boot-35b postmortem, readout 007): real TASM
# emits the 12 CB park bytes a SECOND time as a 0xA0 record (the seg-1
# +12 B tail); delete it, every other byte verbatim.
python3 decomp/skel43/ext43fix.py "$WORK/SKEL43/OBJ/EXT43.OBJ" "$WORK/SKEL43/OBJ/EXT43.OBJ" || {
  echo "FATAL: ext43fix failed (X43-FIX class)"; exit 9; }

echo "=== host window: fp_sidecar.py (219 FP-hint sidecars) ==="
cd "$REPO" || exit 9
python3 decomp/skel43/fp_sidecar.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: FP sidecar injection failed (F-INJ class)"; exit 9; }
python3 decomp/skel43/x_sidecar.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: X sidecar injection failed (X-INJ class)"; exit 9; }
python3 decomp/skel43/st5_sidecar.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ST5 sidecar injection failed (S-INJ class)"; exit 9; }
# 117: the st2 loc2 sidecar (class A imm16-SEG fd56 + class E MOV-SEG
# fd52+disp0); manifest = decomp/skel43/st2_sites.json (246 sites).
python3 decomp/tools/st2_sidecar.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ST2 sidecar injection failed (T2-INJ class)"; exit 9; }
# 021: the T0 P0 restamp (the 5 seg-1 add-bit seats; iso add=0 law,
# fd50 SEGDEF-target form; idempotent, seg==1 + cls=="a" seats only)
python3 decomp/skel43/st2a0_sidecar.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: st2a0 restamp failed (A0-INJ class)"; exit 9; }
# 023: the ord-3/12/21 parked-import-call rewrite (238 fd02 rows, 37
# fd52 mov-imm16, 39 FP hints, 29 loc3, 29 st5-internal; 702-row
# landing; site-keyed idempotence; the 8-row st2 OFFSET residual is
# excluded atomically).
python3 decomp/skel43/ext31221fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ext31221fix injection failed (FT3-INJ class)"; exit 9; }
# 025: the ord-35 loc3 far-call seat injector (28 sites, 6 stems,
# 28 FIXUPP subrecords + 4 appended EXTDEF per binary; additive,
# site-keyed idempotence; runs with the demand-adders, pre-mint).
python3 decomp/skel43/ext35fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: EXT35 sidecar injection failed (T35-INJ class)"; exit 9; }
# 174: the ord-40 dropped-disp EXTDEF restorer (U-B: 6 fm rows x2;
# manifest = decomp/skel43/ext40_sites.json; fd 0x56 (F5 T2 P1) -> 0x52
# (P0, method 2 = EXTDEF idx + disp16, frame5 KEPT for cross-seg
# tgtA=1), disp = T - pubaddr + 1 (0x9d x4 / 0x651 / 0x6f1); 70 70
# walk pads; site-keyed idempotence, LEDATA untouched, F-SEAT refuse
# = boot abort; H+U twins one pass; rc != 0 aborts).
python3 decomp/skel43/ext40disp.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ext40disp restamp failed (UB-DISP class)"; exit 9; }
# 162 §6 #5: the FM-B import-ordinal restamper (U-B2: 11 fm rows x2,
# manifest = decomp/skel43/ub2_sites.json, regenerated by
# gen_ub2_sites.py from the live tree - census fm300 H6/H10/U6/U10,
# IMPORT.LIB-resolved API names, base/anchor = live MAP law).  The
# ext31221fix imp_call law verbatim (fd02 + frame segidx 1 + EXTDEF
# idx + disp16 +1; EXTDEF name = the real API name, bound via the
# RSP's own IMPORT.LIB line - ordinal rows consume only the modref
# slot, USER/KERNEL merge into the 7-row table, plane cannot drift).
# Site-keyed idempotence (injected fd02 dl>=4 = skip), LEDATA
# untouched, EXTDEF zero-delta loud, F-SEAT/X-FIX refuse = boot
# abort; H+U twins one pass; rc != 0 aborts.
if [ -f /tmp/FMCensus162/fm300.json ]; then
  python3 decomp/skel43/gen_ub2_sites.py || {
    echo "FATAL: ub2 manifest regen failed (UB2-GEN class)"; exit 9; }
fi
python3 decomp/skel43/ub2imp.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ub2imp restamp failed (UB2-IMP class)"; exit 9; }
# 166: the ord-2 FIXUPP injector (the campaign's LAST 35 target-only
# rows; manifest = decomp/skel43/ext2_sites.json = 163 §5 verbatim;
# 34x fd50-self + 1x fd56 (+1 EXTDEF 112->113 <= 0x7F asserted, +
# @Op2_0914$qnv PUBDEF mint in H04CCADB); site-keyed idempotence,
# LEDATA untouched, omf_idx index law at runtime, 156 §5 budget
# asserted; seg-2 is NOT in order_sites coverage (190 stems, segs
# {1,7..15,37,39,43}) so no stamp interaction; rc != 0 aborts).
python3 decomp/skel43/ext2fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ext2fix injection failed (T2-FIX class)"; exit 9; }
# FX16: the ord-16 FIXUPP synth (F1 354H/349U, F2 48/42, F3 20/20;
# 024 §5.3 - after the LAST demand-adder, before the re-mint;
# idempotent; X-FIX refuse = boot abort).
python3 decomp/skel43/ext16fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: FX16 sidecar injection failed (FX16-INJ class)"; exit 9; }
# 117 V3: st2's EXTDEF demands postdate st5's mint pass - re-mint HERE
# (the 110 law: mints run after the LAST demand-adding injector).
python3 -c "import sys; sys.path.insert(0, 'decomp/skel43'); import x_sidecar; x_sidecar.mint_rows(sys.argv[1])" "$WORK/SKEL43/OBJ" || {
  echo "FATAL: re-mint failed (MINT class)"; exit 9; }
# 004-exe-ua2: U-A2 cross-seg FM-A provider-stub closure (20 fm rows x2;
# manifest = decomp/skel43/ua2_sites.json, regenerated EVERY run per 176;
# POST-RE-MINT (mints land before the fd52 anchors are orphaned), PRE-
# CMP-GEN (the comp_fix/c32 regens see the post-UA2 tree); LEDATA+
# EXTDEF zero-delta loud, render-law check rc!=0 = boot abort; H+U
# twins one pass; segs 27/41 are NOT in order_sites coverage (7-15).
python3 decomp/skel43/gen_ua2_sites.py || {
  echo "FATAL: ua2 manifest regen failed (UA2-GEN class)"; exit 9; }
python3 decomp/skel43/ua2_fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: ua2 restamp failed (UA2-INJ class)"; exit 9; }
# 176 (CEO): the comp_fix manifest = LIVE-tree truth.  The 175 rig
# pinned gen's output to the post-stamp boot-47 merge tree, which
# drifts the (ledata_off, mpo) seat keys the moment U-C cells /
# ext40disp shift FIXUPP geometry (boot-48c: seat H10 mpo 0x38
# missing).  Regenerate EVERY run on the exact pre-stamp tree,
# immediately before comp_fix; the MAP inputs are the prior boot's
# stem/segment tables (absent = keep the checked-in manifest).
if [ -f /tmp/s43out/HH16.MAP ] && [ -f /tmp/s43out/DGUNL.MAP ]; then
  python3 decomp/skel43/gen_comp_fix_sites.py || {
    echo "FATAL: comp_fix manifest regen failed (CMP-GEN class)"; exit 9; }
  python3 decomp/skel43/gen_c32_sites.py || {
    echo "FATAL: c32 manifest regen failed (C32-GEN class)"; exit 9; }
fi
# 168: U-A comp/add-bit re-stamp (218+218 seats: FM-A same-seg 115 +
# D-disp 60 + FM-E 37 + F-lit 6; the fd52 P=0 route FALSIFIED by 021 §2
# - the add bit is target-method-keyed - so EXTDEF rows re-bind in
# place to the st2a0 SEGDEF form, disp = tgt - cell_start + 1, 70 70
# pad; budget 156 §5 clean; order_stamp overlap 100 seats = FIXUPP-
# bodies-only, benign, the boot fixdiff row bytes = the live detector).
python3 decomp/skel43/comp_fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: comp_fix re-stamp failed (CMP-INJ class)"; exit 9; }
# 171/185: the U-C32 PTR32 species rewriter (162 §6 unit #2, CEO
# redesign 2026-10-29: 58 seats H29/U29 - ords 31:6 32:6 35:2 38:2
# 40:13 per binary - TASM loc2 fd54 SEGDEF seats -> loc5 fd50-self
# PTR32 rows; disp = (iso_t2 - word_seat - cell_base) & 0xFFFF, the
# 185 additive law (boot-48e live: t2 = word + base + disp EXACT,
# the 163 SS5 "-1" probe arithmetic falsified), renders NE
# (5,0,0,seg,t2) == iso; ZERO EXTDEF, zero budget; site-keyed
# idempotence, LEDATA untouched, EXTDEF zero-delta asserted; rc != 0
# aborts the run).  Manifest regen runs pre-comp_fix (C32-GEN above);
# this restamp rides the post-comp_fix tree (FM-C disjoint from the
# comp_fix FM-A/D/E/F families; x_sidecar matches by mpo, so the
# +2 B/seat in-record growth is benign).
python3 decomp/skel43/c32fix.py --work "$WORK/SKEL43/OBJ" || {
  echo "FATAL: c32fix rewrite failed (C32-FIX class)"; exit 9; }
# boot-64/64b law (CEO, readout 007 §2): the TARGET-plain splice form
# (C4|hi, 50 01, disp16, 70 70; the 005 plan-A) is FALSIFIED at the
# link - boot-64b ord-24 = target-only x2 (rows vanish) + seg-24 data
# +4 B (TLINK writes t2 absolute; iso's row writes NOTHING). The
# plain-class seats (HFDD1576/UFDD1576 soff 5321/5379, 24:0000 rows)
# ride the SELF-RELATIVE ADD no-op splice: [b0, mpo, 54, 01] ->
# [b0, mpo, 00, 01, 01] (fd 0x00 F0/T0 SEGDEF-idx-1, loc16 = mpo self
# datum: render = word + base - base = word = image UNCHANGED, row =
# 02 00 <self> 0000 = iso). Sim: /tmp/s43selfrel rc=0, self-check
# passes, OBJ +2 B. Post-c32fix/RC, pre-vintage (boot-64 law: the
# provider fd54 records exist only post-injectors).
python3 decomp/skel43/x_sidecar.py --work "$WORK/SKEL43/OBJ" --plain-only || {
  echo "FATAL: plain late splice failed (XPLAIN class)"; exit 9; }
# 144 §6 (CEO): the authoritative vintage gate (137 §7 law) - refile on a
# FRESH tree copy AFTER the injectors/re-mint, BEFORE the stamp line.
# Expect "0 entries regenerated, 136 already iso-true"; rc != 0 = STOP.
rm -rf /tmp/stamp42fresh && cp -r "$WORK/SKEL43/OBJ" /tmp/stamp42fresh
python3 decomp/skel43/refile_order_sites.py --objtree /tmp/stamp42fresh || {
  echo "FATAL: order_sites vintage gate failed (VINTAGE class)"; exit 9; }
# 113 addendum: order_sites.json is STALE for the seg 7-15 band
# stems (H00002EF 4/16 seats died in the DB-literal reverts, no
# 100-law re-file) -> the stamp fail-stops by law. Drop =
# S43_DROP_STAMP=1 (V1 state, the 29/43 pin); the re-file is the
# mechanical fix (the stamp's own missing[] diagnostics), then
# un-drop.
if [ -z "${S43_DROP_STAMP:-}" ]; then
  python3 decomp/skel43/order_stamp.py --work "$WORK/SKEL43/OBJ" || {
    echo "FATAL: order stamp failed (O-ST class)"; exit 9; }
fi
: > "$WORK/SKEL43/S43LINK.GO"

echo "=== phase 2: TLINK (:link, S43-DONE) ==="
boot43 "S43-DONE"
rm -f "$WORK/SKEL43/S43LINK.GO"
grep -q "S43-DONE" "$WORK/SKEL43.LOG" 2>/dev/null \
  || echo "NO S43-DONE (phase 2 incomplete)"
grep "S43-COMPILED\|S43-DONE" "$WORK/SKEL43.LOG" 2>/dev/null

# --- RC bind phases (readout 130 rig law: ONE BRC bind per WIN.COM
# --- session; RES\ swaps hh16 -> unlock in the host window between them).
: > "$WORK/SKEL43/S43BRC1.GO"
echo "=== phase 3: BRC bind HH16 (S43-BRC1) ==="
boot43 "S43-BRC1"
rm -f "$WORK/SKEL43/S43BRC1.GO"
grep -q "S43-BRC1" "$WORK/SKEL43.LOG" 2>/dev/null \
  || echo "NO S43-BRC1 (bind phase 1 incomplete)"
cp "$SDIR/../rc/res/unlock/"* "$WORK/SKEL43/RES/" || { echo "FATAL: RES swap failed"; exit 9; }
: > "$WORK/SKEL43/S43BRC2.GO"
echo "=== phase 4: BRC bind UNLOCK (S43-BRC2) ==="
boot43 "S43-BRC2"
rm -f "$WORK/SKEL43/S43BRC2.GO"
grep -q "S43-BRC2" "$WORK/SKEL43.LOG" 2>/dev/null \
  || echo "NO S43-BRC2 (bind phase 2 incomplete)"
grep "BRC-H16\|BRC-UNL\|S43-BRC\|Cannot open" "$WORK/SKEL43.LOG" 2>/dev/null
# --- phase 5: EXE-plane close (ExeTail lane, 2026-10-31, /tmp/ethandoff):
# the BRC-bound products land 0x200 under the iso geometry (G-512: the
# compact 144-B stub + the 64-B pad-grid effect) + NE+0x38 3v4 + the
# vendor row-order law planes (SEGFIX/HEADLAW/FIXLAW; the seg-43 slice =
# the 329/426 B tail drift, resource data ZERO diffs). rc_emit rebind
# closes every window md5-gated; exe_close gates md5==iso + ne_cmp
# 43/43 + tail full-match at EQUAL tail_start, then swaps in-place.
# Idempotent (already-closed short-circuit); rc != 0 aborts (XCLOSE).
python3 decomp/skel43/exe_close.py --work "$WORK/SKEL43" || {
  echo "FATAL: EXE-plane close failed (XCLOSE class)"; exit 9; }
md5 -q "$WORK/SKEL43/HH16.EXE" "$WORK/SKEL43/DGUNL.EXE"
echo "--- outputs ---"
ls -la "$WORK/SKEL43/"*.EXE "$WORK/SKEL43/"*.MAP "$WORK/SKEL43/S43DONE.FLG" 2>/dev/null || echo "NO OUTPUTS"
echo "--- gate (copy out first) ---"
echo "  mkdir -p /tmp/s43out && cp $WORK/SKEL43/HH16.EXE $WORK/SKEL43/DGUNL.EXE \\"
echo "      $WORK/SKEL43/HH16.MAP $WORK/SKEL43/DGUNL.MAP /tmp/s43out/"
echo "  python3 decomp/skel43/validate43.py"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/HH16.EXE /tmp/s43out/HH16.EXE"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/UNLOCK.EXE /tmp/s43out/DGUNL.EXE"
echo "  python3 decomp/tools/dgroup_fixups.py exe /tmp/s43out/HH16.EXE"
echo "  python3 decomp/tools/dgroup_fixups.py exe /tmp/s43out/DGUNL.EXE"
echo "  python3 decomp/tools/dgroup_fixups.py targets --iso iso_extract"
echo "  --- F-FP record gate (readout 079) ---"
echo "  python3 decomp/tools/fixdiff.py /tmp/s43out/HH16.EXE iso_extract/HH16.EXE --ord 1"
echo "  python3 decomp/tools/fixdiff.py /tmp/s43out/DGUNL.EXE iso_extract/UNLOCK.EXE --ord 1"
echo "  --- RC resource tail (Gate E; rebind supersedes build for bound inputs, readout 020 SS6) ---"
echo "  python3 decomp/rc/rc_emit.py rebind hh16 $WORK/SKEL43/HH16.EXE decomp/rc/out/HH16.EXE"
echo "  python3 decomp/rc/rc_emit.py rebind unlock $WORK/SKEL43/DGUNL.EXE decomp/rc/out/DGUNL.EXE"
echo "  python3 decomp/rc/rcgate.py decomp/rc/out/HH16.EXE --iso iso_extract/HH16.EXE"
echo "  python3 decomp/rc/rcgate.py decomp/rc/out/DGUNL.EXE --iso iso_extract/UNLOCK.EXE"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/HH16.EXE decomp/rc/out/HH16.EXE"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/UNLOCK.EXE decomp/rc/out/DGUNL.EXE"
echo "  python3 decomp/skel43/validate43.py rcgate"
echo "  (window gate + MAP row checks: decomp/skel43/RUNBOOK43.md G5/G4)"
echo "  --- EXE-plane product gate (phase 5 closes in-place; ExeTail readout) ---"
echo "  md5 -q $WORK/SKEL43/HH16.EXE $WORK/SKEL43/DGUNL.EXE"
echo "      # law: 7c91ab60465478e6d21c131fcfa76497 / 05ad1eb9e04ccbb49fbef1b81a0353bc (== iso)"
