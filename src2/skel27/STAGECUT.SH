#!/bin/sh
# STAGECUT.SH - host-side staging for the seg-27 CUTOVER link
# (cutover-prep 2026-10-21). Mirrors STAGE.SH with the cutover lists:
#   - the 11 compiled gap drafts join SRC (GD10A4 does NOT stage: its
#     bodies are folded into MEI1380.CPP; the file stays in src2/app as
#     the census record)
#   - MNE075A.CPP + MCI0CC2.CPP + MID12DA.CPP + MO1C36.CPP stage as
#     INCLUDE payloads only (quoted text-includes; law L1 keeps SRC on
#     -I)
#   - ACTR10D0.CPP (src2/viab) no longer stages: folded into GA04C4.CPP
#   - PCM27.ASM + G27FT.ASM join the TASM scaffold; G27A..G27F.ASM stop
#     staging (retired by the cutover OBJs)
#   - D:\SKEL27.BAT is written from S27CUT.BAT (the CRLF conversion)
# Run ONCE at window start (after director clearance), then boot with:
#   sh src2/skel27/RUNCUT.SH
# Touches ONLY work/SKEL27/** and work/SKEL27.BAT.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/.cache/hh-borland/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/src2/app
mkdir -p "$W/SKEL27/OBJ" "$W/SKEL27/SRC" "$W/SKEL27/DEF"
# compile TUs: 10 surviving band app modules + 8 gap app drafts
# (GC0CDA includes MCI0CC2; FS1C99 includes MO1C36) + 4 EH band modules
# + 3 gap EH drafts (GA04C4 includes MNE075A; MEI1380A/B include MID12DA)
for f in MTC0C6A PSC1594 PSR1698 PSD1706 MTL1A18 MM1A68 POP1AE2 MO1C36 \
         FS1C99 MF1CE0 SC1D7B GA025C G27B06D8 GB07E5 GB0BE1 GB0C18 MCI0CC2 GC0CDA \
         GE160C GF1DA8 GF1DCB GA0048 MNE075A GA04C4 MID12DA GD0E90 \
         MEI1380A MEI1380B MAA17C7 MA18B2 MCD1968 FD07BA EC1354 PQ0E6E; do
  cp "$APP/$f.CPP" "$W/SKEL27/SRC/"
done
cp "$SDIR/EXT27.CPP"    "$W/SKEL27/SRC/"
# the RTL 8.0 C0D (rtl8-adopt 2026-10-21): the target MAIN16.DLL's DGROUP
# carries BCRTL8's C0D signature ('Copyright 1995' @0x5c + KERNELSTRING
# @0x47 + FREELIBRARYSTRING @0x4e); the band link swaps C0DL -> the
# in-gate TASM product (S27CUT.BAT cell, cwd=D:\SKEL27\INC so RULES.ASI
# resolves to the RTL8 COMMON16 set - the twin DGDGATE.BAT law)
cp "$SDIR/C0DG.ASM" "$W/SKEL27/"
mkdir -p "$W/SKEL27/INC"
cp /Users/mitch/.cache/hh-borland/win31/Win/BCRTL8/RTLINC/COMMON16/* "$W/SKEL27/INC/"
# scaffold: TASM segments, entry stub, DEF, RSPs, compile RSPs, batch
cp "$SDIR"/SEG27A.ASM "$SDIR"/SEG27AO.ASM "$SDIR"/SEG27B.ASM "$W/SKEL27/"
cp "$SDIR"/SEG26PAD.ASM "$SDIR"/SEG28PAD.ASM "$W/SKEL27/"
cp "$SDIR"/EXT27A.ASM "$SDIR"/PCM27.ASM "$SDIR"/G27FT.ASM "$SDIR"/DT27.ASM \
  "$SDIR"/ZUM27.ASM "$SDIR"/GA48T.ASM "$SDIR"/MEI1380T.ASM "$SDIR"/GC0CDAT.ASM \
  "$SDIR"/GB07E5T.ASM "$SDIR"/GB0BE1T.ASM "$SDIR"/GB0C18T.ASM "$SDIR"/GE160CT.ASM \
  "$SDIR"/MM1A68T.ASM "$SDIR"/MF1CE0T.ASM "$SDIR"/GF1DCBT.ASM \
  "$SDIR"/GA025CT.ASM "$SDIR"/MTC0C6AT.ASM \
  "$SDIR"/GA04C4T.ASM "$SDIR"/GD0E90T.ASM "$SDIR"/MEIFUSE.ASM \
  "$SDIR"/MCD1968T.ASM "$SDIR"/MA18B2T.ASM "$SDIR"/PSDT.ASM \
  "$SDIR"/MAAT.ASM "$SDIR"/POPFST.ASM "$SDIR"/FS1C99T.ASM \
  "$SDIR"/PSC1594T.ASM "$SDIR"/SC1D7BT.ASM "$SDIR"/GF1DA8T.ASM \
  "$SDIR"/H26HEAD.ASM "$SDIR"/CASTTU.ASM "$SDIR"/TRIO26.ASM \
  "$SDIR"/TUEB26.ASM "$SDIR"/TU1137.ASM "$W/SKEL27/"
# M4 chkstk swap (g1-chain 2026-10-22): the RTL8 H_CHKSTK.ASM verbatim twin
cp "$SDIR"/HCHK27G.ASM "$W/SKEL27/"
cp "$SDIR"/SKELD27.C "$W/SKEL27/"
cp "$SDIR"/S27CA.RSP "$SDIR"/S27CUTEH.RSP "$SDIR"/S27EHVS2.RSP \
  "$SDIR"/S27EHVS3.RSP "$SDIR"/S27STB.RSP "$SDIR"/S27EC.RSP "$SDIR"/S27FD.RSP \
  "$SDIR"/S27PQ.RSP "$W/SKEL27/"
cp "$SDIR"/S27CUT-A.RSP "$SDIR"/S27CUT-B.RSP "$W/SKEL27/"
cp "$SDIR"/S27.DEF "$W/SKEL27/DEF/"
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/S27CUT.BAT" > "$W/SKEL27.BAT"
# staging md5 verify (one verify per boot; compare against this manifest)
echo "--- staged manifest (md5) ---"
( cd "$W/SKEL27" && find . -type f -name "*.CPP" -o -type f -name "*.ASM" \
  -o -type f -name "*.RSP" -o -type f -name "*.C" -o -type f -name "*.DEF" ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/SKEL27/$f")" "$f"
  done
printf "%s  SKEL27.BAT\n" "$(md5 -q "$W/SKEL27.BAT")"
echo "--- next: sh src2/skel27/RUNCUT.SH ; then copy out + gate ---"
