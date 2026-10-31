#!/bin/sh
# STAGECUT.SH - host-side staging for the seg-27 CUTOVER link
# (cutover-prep 2026-10-21). Mirrors STAGE.SH with the cutover lists:
#   - the 11 compiled gap drafts join SRC (GD10A4 does NOT stage: its
#     bodies are folded into MEI1380.CPP; the file stays in decomp/app as
#     the census record)
#   - MNE075A.CPP + MCI0CC2.CPP + MID12DA.CPP + MO1C36.CPP stage as
#     INCLUDE payloads only (quoted text-includes; law L1 keeps SRC on
#     -I)
#   - ACTR10D0.CPP (decomp/viab) no longer stages: folded into GA04C4.CPP
#   - PCM27.ASM + G27FT.ASM join the TASM scaffold; G27A..G27F.ASM stop
#     staging (retired by the cutover OBJs)
#   - D:\SKEL27.BAT is written from S27CUT.BAT (the CRLF conversion)
# Run ONCE at window start (after director clearance), then boot with:
#   sh decomp/skel27/RUNCUT.SH
# Touches ONLY work/SKEL27/** and work/SKEL27.BAT.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app
mkdir -p "$W/SKEL27/OBJ" "$W/SKEL27/SRC" "$W/SKEL27/DEF"
# compile TUs: 10 surviving band app modules + 8 gap app drafts
# (GC0CDA includes MCI0CC2; FS1C99 includes MO1C36) + 4 EH band modules
# + 3 gap EH drafts (GA04C4 includes MNE075A; MEI1380A/B include MID12DA)
# FD07BA stops staging - the T7BAB9B band-cell cutover (ticket
# 002-task-wire28, org 20261023-0906); the CPP stays in decomp/app as the
# derivation record (the EC1354.CPP precedent)
for f in MTC0C6A PSC1594 PSR1698 PSD1706 MTL1A18 MM1A68 POP1AE2 MO1C36 \
         FS1C99 MF1CE0 SC1D7B GA025C G27B06D8 GB07E5 GB0BE1 GB0C18 MCI0CC2 GC0CDA \
         GE160C GF1DA8 GF1DCB GA0048 MNE075A GA04C4 MID12DA GD0E90 \
         MEI1380A MEI1380B MAA17C7 MA18B2 MCD1968; do
  cp "$APP/$f.CPP" "$W/SKEL27/SRC/"
done
# EC1354.CPP stops staging - the straddle ruling (b), org 20261022-1613:
# the ord-26 module is the EC1354L ladder cell; the CPP stays in
# decomp/app as the derivation record
cp "$SDIR/EXT27.CPP"    "$W/SKEL27/SRC/"
# the O48 compiled FP cutover (002-o48-cutover, org 20261023-2028; wired
# by 002-wire-compose, org 20261023-2124): the -f fn3/fn9 TU sources
# stage to SRC - S27CUT.BAT compiles them via the S48F3/S48TW9 RSPs and
# S27CUT-A.RSP swaps the renditions in (B keeps the DB cells)
cp "$APP"/O48F3N.C "$APP"/O48TW9N.C "$W/SKEL27/SRC/"
# the seg-53 band-ladder TRANCHE-1 TUs RETIRE with the w3c ord-53
# cutover (20261028, boot #15) - O53T32A-K leave the link (census: zero
# surviving demand, readout 078); the SEG53C band renders from the ten
# O53_* cells. Only the seat Times TU (O53T32Z.C, S27T3Z.RSP) stages on:
cp "$SDIR"/O53T32Z.C "$W/SKEL27/SRC/"
# the T3 wave stems (34 T33x TU sources) + the pilot TU (O53T25A.CPP)
# RETIRE with the same cutover - the O53 cell chain owns SEG53C.
cp "$SDIR"/O53T25CZ.C "$W/SKEL27/SRC/"
# the RTL 8.0 C0D (rtl8-adopt 2026-10-21): the target MAIN16.DLL's DGROUP
# carries BCRTL8's C0D signature ('Copyright 1995' @0x5c + KERNELSTRING
# @0x47 + FREELIBRARYSTRING @0x4e); the band link swaps C0DL -> the
# in-gate TASM product (S27CUT.BAT cell, cwd=D:\SKEL27\INC so RULES.ASI
# resolves to the RTL8 COMMON16 set - the twin DGDGATE.BAT law)
cp "$SDIR/C0DG.ASM" "$SDIR/C0DG.RSP" "$W/SKEL27/"
mkdir -p "$W/SKEL27/INC"
cp /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BCRTL8/RTLINC/COMMON16/* "$W/SKEL27/INC/"
# scaffold: TASM segments, entry stub, DEF, RSPs, compile RSPs, batch
cp "$SDIR"/SEG27A.ASM "$SDIR"/SEG27AO.ASM "$SDIR"/SEG27B.ASM "$W/SKEL27/"
# SEG28PAD.ASM stops staging - the T7BAB9B band-cell cutover (ticket
# 002-task-wire28, org 20261023-0906): the band ends exactly 0xb9b; no
# pad slot remains in ord-28 (the SEG26PAD ruling precedent)
# SEG26PAD.ASM stops staging - the straddle ruling (b), org 20261022-1613:
# EC1354L covers the slice exactly; no pad slot remains in ord-26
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
  "$SDIR"/TUEB26A.ASM "$SDIR"/TUEB26B.ASM "$SDIR"/TU1137.ASM "$SDIR"/T349A64.ASM "$SDIR"/TU11F6.ASM \
  "$SDIR"/EC1354L.ASM "$SDIR"/TU1724.ASM "$SDIR"/DGFD3T.ASM "$SDIR"/DG1F8BT.ASM \
  "$SDIR"/DG088T.ASM "$SDIR"/DG0620T.ASM "$SDIR"/DG0EB9T.ASM \
  "$SDIR"/DG127CT.ASM "$SDIR"/DG1BB6T.ASM "$SDIR"/DG23F7T.ASM \
  "$SDIR"/DG24F9T.ASM "$SDIR"/DG2C90T.ASM \
  "$SDIR"/DG2CF9T.ASM "$SDIR"/DG2DFBT.ASM "$SDIR"/DG3660T.ASM \
  "$SDIR"/DG3674T.ASM "$SDIR"/DG38CBT.ASM "$SDIR"/DG3CCDT.ASM \
  "$SDIR"/DG3D28T.ASM "$SDIR"/DG3E2AT.ASM \
  "$SDIR"/T0000E8.ASM "$SDIR"/T00E8A2D.ASM "$SDIR"/TA2DE8.ASM \
  "$SDIR"/TAE8C38.ASM "$SDIR"/T50TRIO.ASM "$SDIR"/T4421D4.ASM "$W/SKEL27/"
# megawire 20261022-1903 (ticket 006): the ord-39 16-cell set + the
# ord-55 TRUE-TRIPLE 10-cell set (SEG39C/SEG55C landings) + the rtl-3
# G1 graft's four DGROUP carriers (DG3E3AT..DG3F76T; H_CHKSTK already
# stages below as HCHK27G.ASM)
# (T55B..T55I are the 8.3 renames of T006A0363/T036305AD/T05AD0EFD/
# T0EFD1ADA/T1ADA2296/T22962ACD/T2ACD35CC/T35CC3C2F - 9-char basenames
# are invisible to DOS TASM; spans unchanged, see ord55-triple doc S1)
cp "$SDIR"/T000048.ASM "$SDIR"/T0480DE.ASM "$SDIR"/T0DE11A.ASM \
  "$SDIR"/T11A19D.ASM "$SDIR"/T19D1D9.ASM "$SDIR"/T1D925C.ASM \
  "$SDIR"/T25C294.ASM "$SDIR"/T294307.ASM "$SDIR"/T307360.ASM \
  "$SDIR"/T360454.ASM "$SDIR"/T454576.ASM "$SDIR"/T5765A8.ASM \
  "$SDIR"/T5A86CD.ASM "$SDIR"/T6CD703.ASM "$SDIR"/T703790.ASM \
  "$SDIR"/T7907AC.ASM \
  "$SDIR"/T000006A.ASM "$SDIR"/T55B.ASM "$SDIR"/T55C.ASM \
  "$SDIR"/T55D.ASM "$SDIR"/T55E.ASM "$SDIR"/T55F.ASM \
  "$SDIR"/T55G.ASM "$SDIR"/T55H.ASM "$SDIR"/T55I.ASM \
  "$SDIR"/T3C2FD64.ASM \
  "$SDIR"/DG3E3AT.ASM "$SDIR"/DG3F48T.ASM "$SDIR"/DG3F5AT.ASM \
  "$SDIR"/DG3F76T.ASM "$W/SKEL27/"
# batch-3 wiring 20261023 (ticket 002-task-wire-m16): the ord-24 hub (5),
# ord-31 (5), ord-28 head (4) cell sets - wired into S27CUT-A/B.RSP
# ord-28 band+tail wiring 20261023 (ticket 002-task-wire28, org
# 20261023-0906): T7BAB9B (the [0x07ba,0x0b9b) band cell) + the tail-four
# (TB9BCC6/TCC6D82/TD82F96/TF9613C4) join the link; FD07BA+SEG28PAD
# retire (chain law: 1,978 head + 993 band + 2,089 tail = 5,060 EXACT)
cp "$SDIR"/T000025C.ASM "$SDIR"/T025C575.ASM "$SDIR"/T0575878.ASM \
  "$SDIR"/T0878D13.ASM "$SDIR"/T0D13F6B.ASM \
  "$SDIR"/T000011A.ASM "$SDIR"/T011A3B7.ASM "$SDIR"/T03B75F9.ASM \
  "$SDIR"/T05F9995.ASM "$SDIR"/T0995EB3.ASM \
  "$SDIR"/T00002E2.ASM "$SDIR"/T02E2396.ASM "$SDIR"/T39655E.ASM \
  "$SDIR"/T55E7BA.ASM \
  "$SDIR"/T7BAB9B.ASM \
  "$SDIR"/TB9BCC6.ASM "$SDIR"/TCC6D82.ASM "$SDIR"/TD82F96.ASM \
  "$SDIR"/TF9613C4.ASM "$W/SKEL27/"
# seg-1 spine lanes 3-8 + lane-10 cells (org 20261023-1236 CUTOVER,
# tickets 001+002+003+004): S1FPRCVT [0x0252,0x0424) + S1STRMEM
# [0x0d14,0x1052) + S1DYNBND [0x1052,0x14b6) + S1STR2 [0x14b6,0x17a0) +
# S1STDIO [0x17a0,0x3212) at their FINAL _TEXT offsets (EXT27's
# [0x19c,0x1345) scaffold retired; the cell file is S1DYNBND.ASM - DOS
# 8.3, TASM cannot open 10-char names). Lane 8 [0x3212,0x36d4) = 8 cells
# + 8 member OBJs; lane 10 [0x3cc8,0x48ef) = 5 cells + 6 member OBJs.
# 001-ord1-parity (org 20261023-2028): the six lane-10 members LINK
# IN-BAND at their target seams (S27CUT-A.RSP lane-10 slots) - the
# +282 B the 20:25 boot smeared; the ATEXIT member swaps out the
# retired rtl8 recompile.
cp "$SDIR"/S1STRMEM.ASM "$SDIR"/S1DYNBND.ASM "$SDIR"/S1STR2.ASM "$W/SKEL27/"
cp "$SDIR"/S1STDIO.ASM "$W/SKEL27/"
cp "$SDIR"/S1CTYPE.ASM "$SDIR"/S1CTP1.ASM "$SDIR"/S1CTP2.ASM \
  "$SDIR"/S1HEAPA.ASM "$SDIR"/S1HEAPB.ASM "$SDIR"/S1HEAPC.ASM \
  "$SDIR"/S1HEAPD.ASM "$SDIR"/S1HEAPE.ASM "$SDIR"/DG3E20T.ASM \
  "$SDIR"/XEXIT27.ASM "$SDIR"/XSAV027.ASM "$W/SKEL27/"
# Q5 TRANCHE A (ticket 002-m16-q5-vacate, org run 20261027-1100): the
# four DGROUP-side twins stage with the scaffold - XIOERR27/XPERR27/
# XPUTC027/XSUBAL27 (SEG53C sides ABSENT; the IOERROR/PERROR/SUBALLOC/
# PUTC BCC pairs retire in S27CUT.BAT). The 001-atomic35 hold is
# LIFTED for the 7 zero-demand members (readout 002 D2, re-verified
# 20261027); EXT27AV/EXT27AM are KEEP (36/100 live publics; TU-track).
cp "$SDIR"/XIOERR27.ASM "$SDIR"/XPERR27.ASM \
  "$SDIR"/XPUTC027.ASM "$SDIR"/XSUBAL27.ASM "$W/SKEL27/"
# EXT27AM stops staging - the carrier vacate (boot #19; census readout
# 091 + the mintall16 lane): the ASM file stays in decomp/skel27 as a
# derivation record.
# seg-1 spine lanes 9+11+12+13 (org 20261023-1902, tickets 002/003):
# S1REAL (the __realfmt island) + S1EHTBL (the EH park) + the S1EXIT*
# exit band cells (S1EXITC = the REAL __errorBox; the EXT27AM mint
# retirement is the paired edit) + the S1TIME* tiles; the lane-13
# members GETDATE/SETDATE stage as-is (no compile; MEM guards the
# BAT's OBJ wipe).
cp "$SDIR"/S1REAL.ASM "$SDIR"/S1EHTBL.ASM "$W/SKEL27/"
cp "$SDIR"/S1EXIT.ASM "$SDIR"/S1EXITB.ASM "$SDIR"/S1EXITC.ASM \
  "$SDIR"/S1TIME.ASM "$SDIR"/S1TIMEB.ASM "$W/SKEL27/"
cp "$SDIR"/S1TIME/GETDATE.OBJ "$SDIR"/S1TIME/SETDATE.OBJ "$W/SKEL27/OBJ/"
# EXT27AV stops staging - the carrier vacate (boot #19; census readout
# 091 + the mintall16 lane): the cp row retires with the RSP tail row;
# the ASM file stays in decomp/skel27 as a derivation record.
# the T1 mint module (the EXT27AM retf form; LINK-A-ONLY) rides the same
# scaffold staging (009-m16-ladder T1, 20261027-1100)
# T32MINT stops staging - the T2 re-home (boot #22; readout 102): all 13
# minted publics re-homed iso-true in their owner cells (mirror census
# orphan = 0, FIXUPP+EXTDEF closure); the cp row retires with the RSP
# tail row; the ASM file stays in decomp/skel27 as a derivation record
# (the EXT27AV 092-4 law).
# the EXT27AV staging-row KEEP note retires with the carrier vacate
# (boot #19; readout 091 + mintall16).
# ord-48 landing (ticket 004-ord48): the 11 DB-verbatim SEG48C cells
# (the O48F3N/O48TW9N BCC cutover stays UNWIRED this boot - kit parked).
cp "$SDIR"/O48_0000.ASM "$SDIR"/O48_025C.ASM "$SDIR"/O48_0308.ASM \
  "$SDIR"/O48_0624.ASM "$SDIR"/O48_080E.ASM "$SDIR"/O48_09C2.ASM \
  "$SDIR"/O48_0D7C.ASM "$SDIR"/O48_10FF.ASM "$SDIR"/O48_156C.ASM \
  "$SDIR"/O48_1A2E.ASM "$SDIR"/O48_1C38.ASM "$W/SKEL27/"
# wave-W1B landing (ticket 004-wave-w1b, wired by 002-w1-compose, org
# 20261023-2235): the 20 DB-verbatim SEG16C/SEG46C/SEG54C cells
cp "$SDIR"/O16_0000.ASM "$SDIR"/O16_012B.ASM "$SDIR"/O16_0339.ASM \
  "$SDIR"/O16_0552.ASM "$SDIR"/O16_0698.ASM "$SDIR"/O16_081B.ASM \
  "$SDIR"/O16_0ACC.ASM "$SDIR"/O46_0000.ASM "$SDIR"/O46_019D.ASM \
  "$SDIR"/O46_03B0.ASM "$SDIR"/O46_05D4.ASM "$SDIR"/O46_088C.ASM \
  "$SDIR"/O46_0AD9.ASM "$SDIR"/O54_0000.ASM "$SDIR"/O54_019D.ASM \
  "$SDIR"/O54_04E6.ASM "$SDIR"/O54_074D.ASM "$SDIR"/O54_0A20.ASM \
  "$SDIR"/O54_0CCF.ASM "$SDIR"/O54_0EA8.ASM "$W/SKEL27/"
# wave-W2A landing (w2a-manifest, ticket 004-wave-w2a, wired by
# 001-compose31, org 20261023-2328): the 22 DB-verbatim SEG10C/SEG41C
# cells (ords 10/41, 5,666 + 5,595 B; ALL-PARKED form per the W1B law;
# the SEG10C/SEG41C stub bytes retire in SEG27A/B.ASM the same round)
cp "$SDIR"/O10_0000.ASM "$SDIR"/O10_011A.ASM "$SDIR"/O10_025C.ASM \
  "$SDIR"/O10_0486.ASM "$SDIR"/O10_078B.ASM "$SDIR"/O10_0967.ASM \
  "$SDIR"/O10_0B9C.ASM "$SDIR"/O10_0E4F.ASM "$SDIR"/O10_115F.ASM \
  "$SDIR"/O10_1294.ASM "$SDIR"/O10_14DF.ASM \
  "$SDIR"/O41_0000.ASM "$SDIR"/O41_0106.ASM "$SDIR"/O41_02E8.ASM \
  "$SDIR"/O41_0522.ASM "$SDIR"/O41_070E.ASM "$SDIR"/O41_0921.ASM \
  "$SDIR"/O41_0AB5.ASM "$SDIR"/O41_0D0A.ASM "$SDIR"/O41_0FFC.ASM \
  "$SDIR"/O41_124F.ASM "$SDIR"/O41_140F.ASM "$W/SKEL27/"
# wave-W2B landing (w2b-manifest, ticket 003-wave-w2b, wired by
# 001-converge32, org 20261024-0025): the 23 DB-verbatim SEG23C/SEG25C
# cells (ords 23/25, 6,552 + 6,788 B; ALL-PARKED form; the three mints
# land as real PUBLICs - the EXT27AM/EXT27A/EXT27AV scaffold trios and
# the SEG23C/SEG25C stub bytes retire the same round)
cp "$SDIR"/O23_0000.ASM "$SDIR"/O23_025C.ASM "$SDIR"/O23_0442.ASM \
  "$SDIR"/O23_0711.ASM "$SDIR"/O23_0903.ASM "$SDIR"/O23_0B6C.ASM \
  "$SDIR"/O23_0EB0.ASM "$SDIR"/O23_129C.ASM "$SDIR"/O23_15E7.ASM \
  "$SDIR"/O23_1825.ASM \
  "$SDIR"/O25_0000.ASM "$SDIR"/O25_025C.ASM "$SDIR"/O25_03CB.ASM \
  "$SDIR"/O25_04B7.ASM "$SDIR"/O25_0667.ASM "$SDIR"/O25_09F3.ASM \
  "$SDIR"/O25_0BC8.ASM "$SDIR"/O25_0D11.ASM "$SDIR"/O25_0ED7.ASM \
  "$SDIR"/O25_0FF3.ASM "$SDIR"/O25_1365.ASM "$SDIR"/O25_1582.ASM \
  "$SDIR"/O25_1730.ASM "$W/SKEL27/"
# wave-W2C landing (w2c-manifest, ticket 004-wave-w2c, wired by
# 001-converge32, org 20261024-0025): the 24 DB-verbatim SEG09C/SEG45C
# cells (ords 9/45, 6,003 + 6,788 B; ALL-PARKED form, zero mints; the
# SEG09C/SEG45C stub bytes retire in SEG27A/B.ASM the same round)
cp "$SDIR"/O9_0000.ASM "$SDIR"/O9_0235.ASM "$SDIR"/O9_03FC.ASM \
  "$SDIR"/O9_05BA.ASM "$SDIR"/O9_0798.ASM "$SDIR"/O9_0929.ASM \
  "$SDIR"/O9_0B32.ASM "$SDIR"/O9_0C86.ASM "$SDIR"/O9_0E17.ASM \
  "$SDIR"/O9_0F8F.ASM "$SDIR"/O9_1218.ASM "$SDIR"/O9_160B.ASM \
  "$SDIR"/O45_0000.ASM "$SDIR"/O45_025C.ASM "$SDIR"/O45_047C.ASM \
  "$SDIR"/O45_05E8.ASM "$SDIR"/O45_080F.ASM "$SDIR"/O45_0961.ASM \
  "$SDIR"/O45_09A8.ASM "$SDIR"/O45_0AAC.ASM "$SDIR"/O45_0D24.ASM \
  "$SDIR"/O45_112E.ASM "$SDIR"/O45_133D.ASM "$SDIR"/O45_190B.ASM \
  "$W/SKEL27/"
# wave-W2D landing (w2d-manifest, ticket 002-wave-w2d, wired by
# 001-converge33, org 20261024-0109): the 39 DB-verbatim SEG32C/SEG07C/
# SEG52C cells (ords 32/7/52, 7,124 + 6,316 + 6,693 B; ALL-PARKED form;
# the SEG07C/SEG32C/SEG52C stub bytes retire in SEG27A/B.ASM the same
# round; the five ord-7 mints re-bind from the EXT27AV scaffold)
cp "$SDIR"/O32_0000.ASM "$SDIR"/O32_025C.ASM "$SDIR"/O32_044D.ASM \
  "$SDIR"/O32_064A.ASM "$SDIR"/O32_07D1.ASM "$SDIR"/O32_0978.ASM \
  "$SDIR"/O32_0B56.ASM "$SDIR"/O32_0D39.ASM "$SDIR"/O32_1249.ASM \
  "$SDIR"/O32_1497.ASM "$SDIR"/O32_1736.ASM "$SDIR"/O32_18C0.ASM \
  "$SDIR"/O32_1A09.ASM "$SDIR"/O7_0000.ASM "$SDIR"/O7_025C.ASM \
  "$SDIR"/O7_03AE.ASM "$SDIR"/O7_0584.ASM "$SDIR"/O7_070C.ASM \
  "$SDIR"/O7_0876.ASM "$SDIR"/O7_0A23.ASM "$SDIR"/O7_0BE9.ASM \
  "$SDIR"/O7_0DA3.ASM "$SDIR"/O7_0F37.ASM "$SDIR"/O7_115E.ASM \
  "$SDIR"/O7_12DC.ASM "$SDIR"/O7_1406.ASM "$SDIR"/O52_0000.ASM \
  "$SDIR"/O52_025C.ASM "$SDIR"/O52_0466.ASM "$SDIR"/O52_05F7.ASM \
  "$SDIR"/O52_07DB.ASM "$SDIR"/O52_0857.ASM "$SDIR"/O52_0B5A.ASM \
  "$SDIR"/O52_0D82.ASM "$SDIR"/O52_105E.ASM "$SDIR"/O52_126E.ASM \
  "$SDIR"/O52_14B6.ASM "$SDIR"/O52_1662.ASM "$SDIR"/O52_195B.ASM \
  "$W/SKEL27/"
# wave-W2E landing (w2e-manifest, ticket 003-wave-w2e, wired by
# 001-converge33, org 20261024-0109): the 38 DB-verbatim SEG19C/SEG49C/
# SEG06C cells (ords 19/49/6, 6,169 + 6,810 + 7,219 B; ALL-PARKED form,
# zero mints; the SEG19C/SEG49C/SEG06C stub bytes retire in SEG27A/B.ASM
# the same round)
cp "$SDIR"/O19_0000.ASM "$SDIR"/O19_025C.ASM "$SDIR"/O19_04FF.ASM \
  "$SDIR"/O19_074F.ASM "$SDIR"/O19_0928.ASM "$SDIR"/O19_0B01.ASM \
  "$SDIR"/O19_0C6E.ASM "$SDIR"/O19_0E56.ASM "$SDIR"/O19_103C.ASM \
  "$SDIR"/O19_1219.ASM "$SDIR"/O19_139A.ASM "$SDIR"/O19_1603.ASM \
  "$SDIR"/O19_17F5.ASM "$SDIR"/O49_0000.ASM "$SDIR"/O49_025C.ASM \
  "$SDIR"/O49_047B.ASM "$SDIR"/O49_0608.ASM "$SDIR"/O49_0786.ASM \
  "$SDIR"/O49_0957.ASM "$SDIR"/O49_0A4D.ASM "$SDIR"/O49_0F6C.ASM \
  "$SDIR"/O49_1094.ASM "$SDIR"/O49_11E9.ASM "$SDIR"/O49_132A.ASM \
  "$SDIR"/O49_150A.ASM "$SDIR"/O49_1919.ASM "$SDIR"/O6_0000.ASM \
  "$SDIR"/O6_025C.ASM "$SDIR"/O6_0498.ASM "$SDIR"/O6_0726.ASM \
  "$SDIR"/O6_09CB.ASM "$SDIR"/O6_0B7C.ASM "$SDIR"/O6_0DCB.ASM \
  "$SDIR"/O6_1005.ASM "$SDIR"/O6_1207.ASM "$SDIR"/O6_1477.ASM \
  "$SDIR"/O6_16A8.ASM "$SDIR"/O6_189F.ASM \
  "$W/SKEL27/"
# wave-W3A landing (w3a-manifest, ticket 002-wave-w3a, cells by
# 002-wave-w3a, wired by 001-converge33, org 20261024-0109): the 27
# DB-verbatim SEG34C/SEG38C cells (ords 34/38, 7,659 + 6,947 B;
# ALL-PARKED form; the SEG34C/SEG38C stub bytes retire in SEG27B.ASM and
# the five EXT27AV @Op34_* scaffold trios retire the same round)
cp "$SDIR"/O34_0000.ASM "$SDIR"/O34_025C.ASM "$SDIR"/O34_0491.ASM \
  "$SDIR"/O34_0667.ASM "$SDIR"/O34_08A3.ASM "$SDIR"/O34_0ACD.ASM \
  "$SDIR"/O34_0D00.ASM "$SDIR"/O34_0F3C.ASM "$SDIR"/O34_10E3.ASM \
  "$SDIR"/O34_12CC.ASM "$SDIR"/O34_14FA.ASM "$SDIR"/O34_1725.ASM \
  "$SDIR"/O34_1907.ASM "$SDIR"/O34_1BEB.ASM "$SDIR"/O38_0000.ASM \
  "$SDIR"/O38_0235.ASM "$SDIR"/O38_0466.ASM "$SDIR"/O38_068F.ASM \
  "$SDIR"/O38_088F.ASM "$SDIR"/O38_0AC5.ASM "$SDIR"/O38_0CC1.ASM \
  "$SDIR"/O38_0EFC.ASM "$SDIR"/O38_114D.ASM "$SDIR"/O38_1345.ASM \
  "$SDIR"/O38_1552.ASM "$SDIR"/O38_1786.ASM "$SDIR"/O38_1901.ASM \
  "$W/SKEL27/"
# wave-W3B landing (w3b-manifest sec.1, wired 006-wirefix, org
# 20261024-0401): the 44 DB-verbatim SEG33C/SEG20C/SEG21C cells (ords
# 33/20/21, 7,496 + 7,893 + 7,044 B; ALL-PARKED form, zero mints (sec.3);
# the SEG33C/SEG20C/SEG21C stub bytes retire in SEG27B/SEG27A)
cp "$SDIR"/O33_0000.ASM "$SDIR"/O33_028E.ASM "$SDIR"/O33_049D.ASM \
  "$SDIR"/O33_06DA.ASM "$SDIR"/O33_086B.ASM "$SDIR"/O33_0AC5.ASM \
  "$SDIR"/O33_0C48.ASM "$SDIR"/O33_0E39.ASM "$SDIR"/O33_1094.ASM \
  "$SDIR"/O33_1225.ASM "$SDIR"/O33_1424.ASM "$SDIR"/O33_15BF.ASM \
  "$SDIR"/O33_1736.ASM "$SDIR"/O33_1912.ASM "$SDIR"/O33_1B5D.ASM \
  "$SDIR"/O20_0000.ASM "$SDIR"/O20_025C.ASM "$SDIR"/O20_04F4.ASM \
  "$SDIR"/O20_06D4.ASM "$SDIR"/O20_0830.ASM "$SDIR"/O20_0A2B.ASM \
  "$SDIR"/O20_0D44.ASM "$SDIR"/O20_0F2B.ASM "$SDIR"/O20_1170.ASM \
  "$SDIR"/O20_12C9.ASM "$SDIR"/O20_1445.ASM "$SDIR"/O20_158F.ASM \
  "$SDIR"/O20_1804.ASM "$SDIR"/O20_1B12.ASM "$SDIR"/O20_1C13.ASM \
  "$SDIR"/O21_0000.ASM "$SDIR"/O21_025C.ASM "$SDIR"/O21_04F4.ASM \
  "$SDIR"/O21_0748.ASM "$SDIR"/O21_08CA.ASM "$SDIR"/O21_0A64.ASM \
  "$SDIR"/O21_0C88.ASM "$SDIR"/O21_0E19.ASM "$SDIR"/O21_0FB2.ASM \
  "$SDIR"/O21_1204.ASM "$SDIR"/O21_1479.ASM "$SDIR"/O21_1670.ASM \
  "$SDIR"/O21_1801.ASM "$SDIR"/O21_1A03.ASM "$W/SKEL27/"
# wave-W3C landing (w3c-manifest sec.1, wired 001-atomic35, org
# 20261024-0252): the 36 DB-verbatim SEG13C/SEG53C/SEG18C cells (ords
# 13/53/18, 7,355 + 7,383 + 7,962 B; ALL-PARKED form; the SEG13C/SEG18C/
# SEG53C stub bytes retire in SEG27A/SEG27B and SEG53C's ten-contributor
# parking lot vacates the same round - sec.2 SS1)
cp "$SDIR"/O13_0000.ASM "$SDIR"/O13_023E.ASM "$SDIR"/O13_046C.ASM \
  "$SDIR"/O13_06AA.ASM "$SDIR"/O13_0940.ASM "$SDIR"/O13_0B87.ASM \
  "$SDIR"/O13_0DD0.ASM "$SDIR"/O13_1015.ASM "$SDIR"/O13_1259.ASM \
  "$SDIR"/O13_1483.ASM "$SDIR"/O13_16BE.ASM "$SDIR"/O13_18F8.ASM \
  "$SDIR"/O13_1B3B.ASM \
  "$SDIR"/O53_0000.ASM "$SDIR"/O53_04D4.ASM \
  "$SDIR"/O53_06FB.ASM "$SDIR"/O53_0A00.ASM "$SDIR"/O53_0CB2.ASM \
  "$SDIR"/O53_10A5.ASM "$SDIR"/O53_13C0.ASM "$SDIR"/O53_1732.ASM \
  "$SDIR"/O53_19B9.ASM \
  "$SDIR"/O18_0000.ASM "$SDIR"/O18_028E.ASM "$SDIR"/O18_04C2.ASM \
  "$SDIR"/O18_070C.ASM "$SDIR"/O18_0957.ASM "$SDIR"/O18_0CC5.ASM \
  "$SDIR"/O18_0F01.ASM "$SDIR"/O18_1162.ASM "$SDIR"/O18_138F.ASM \
  "$SDIR"/O18_1721.ASM "$SDIR"/O18_1948.ASM "$SDIR"/O18_1BDE.ASM \
  "$SDIR"/O18_1E06.ASM "$W/SKEL27/"
# BCC pilot (readout 003, org 20261029-0900): the O53_025C TASM cell
# retires (stays as a derivation record); the SEG53C 0x25c band TU rides
# BCC. The ext53fix post-processor stages too (host window, RUNCUT).
cp "$SDIR"/O53B025C.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B025C.RSP "$W/SKEL27/"
cp "$SDIR"/O53B0CB2.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B0CB2.RSP "$W/SKEL27/"
cp "$SDIR"/O53B0000.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B0000.RSP "$W/SKEL27/"
cp "$SDIR"/O53B04DF.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B04DF.RSP "$W/SKEL27/"
cp "$SDIR"/O53B06FB.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B06FB.RSP "$W/SKEL27/"
cp "$SDIR"/O53B0A00.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B0A00.RSP "$W/SKEL27/"
cp "$SDIR"/O53B10A5.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B10A5.RSP "$W/SKEL27/"
cp "$SDIR"/O53B13C0.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B13C0.RSP "$W/SKEL27/"
cp "$SDIR"/O53B1732.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B1732.RSP "$W/SKEL27/"
cp "$SDIR"/O53B19B9.CPP "$W/SKEL27/SRC/"
cp "$SDIR"/O53B19B9.RSP "$W/SKEL27/"
cp "$SDIR"/ext53fix.py "$W/SKEL27/"
# wave-W3D landing (w3d-manifest sec.1, wired 001-wire36, org
# 20261024-0401): the 41 DB-verbatim SEG30C/SEG14C/SEG47C cells (ords
# 30/14/47, 7,351 + 7,953 + 8,698 B; ALL-PARKED form; the ONE mint
# @Op14_02d3$qnv lands in O14_0219 and EXT27AV's trio retires
# name-matched; SEG14C/SEG30C/SEG47C stub bytes retire in
# SEG27A/SEG27B)
cp "$SDIR"/O30_0000.ASM "$SDIR"/O30_025C.ASM "$SDIR"/O30_0527.ASM \
  "$SDIR"/O30_0739.ASM "$SDIR"/O30_09C2.ASM "$SDIR"/O30_0C3A.ASM \
  "$SDIR"/O30_0EDA.ASM "$SDIR"/O30_10EB.ASM "$SDIR"/O30_136F.ASM \
  "$SDIR"/O30_1629.ASM "$SDIR"/O30_18BA.ASM "$SDIR"/O30_1A4B.ASM \
  "$SDIR"/O14_0000.ASM "$SDIR"/O14_0219.ASM "$SDIR"/O14_0402.ASM \
  "$SDIR"/O14_05E7.ASM "$SDIR"/O14_07D7.ASM "$SDIR"/O14_09C2.ASM \
  "$SDIR"/O14_0BC7.ASM "$SDIR"/O14_0DFC.ASM "$SDIR"/O14_10B1.ASM \
  "$SDIR"/O14_1462.ASM "$SDIR"/O14_1697.ASM "$SDIR"/O14_1887.ASM \
  "$SDIR"/O14_1A67.ASM "$SDIR"/O14_1C48.ASM "$SDIR"/O14_1E5D.ASM \
  "$SDIR"/O47_0000.ASM "$SDIR"/O47_025C.ASM "$SDIR"/O47_04F9.ASM \
  "$SDIR"/O47_082C.ASM "$SDIR"/O47_0A60.ASM "$SDIR"/O47_0D16.ASM \
  "$SDIR"/O47_0F0B.ASM "$SDIR"/O47_10EE.ASM "$SDIR"/O47_12E0.ASM \
  "$SDIR"/O47_14CA.ASM "$SDIR"/O47_1838.ASM "$SDIR"/O47_1AA7.ASM \
  "$SDIR"/O47_1C97.ASM "$SDIR"/O47_1E55.ASM "$W/SKEL27/"
# wave-W3E landing (w3e-manifest sec.1, wired 001-wire36, org
# 20261024-0401): the 59 DB-verbatim SEG51C/SEG37C/SEG12C/SEG15C cells
# (ords 51/37/12/15, 8,014 + 8,463 + 8,139 + 8,028 B; ALL-PARKED form
# plus the NINE ord-51 offset-pinned mints; the EXT27AV x7 + EXT27AM x2
# scaffold trios retire name-matched the same round; SEG51C/SEG37C/
# SEG12C/SEG15C stub bytes retire in SEG27B/SEG27A)
cp "$SDIR"/O51_0000.ASM "$SDIR"/O51_0266.ASM "$SDIR"/O51_04CA.ASM \
  "$SDIR"/O51_0746.ASM "$SDIR"/O51_096C.ASM "$SDIR"/O51_0C03.ASM \
  "$SDIR"/O51_0E70.ASM "$SDIR"/O51_10C2.ASM "$SDIR"/O51_1360.ASM \
  "$SDIR"/O51_15DA.ASM "$SDIR"/O51_1821.ASM "$SDIR"/O51_1A8A.ASM \
  "$SDIR"/O51_1C14.ASM "$SDIR"/O51_1DE1.ASM "$SDIR"/O37_0000.ASM \
  "$SDIR"/O37_025C.ASM "$SDIR"/O37_0425.ASM "$SDIR"/O37_06C5.ASM \
  "$SDIR"/O37_098C.ASM "$SDIR"/O37_0BEC.ASM "$SDIR"/O37_0E42.ASM \
  "$SDIR"/O37_10BD.ASM "$SDIR"/O37_131D.ASM "$SDIR"/O37_152A.ASM \
  "$SDIR"/O37_1780.ASM "$SDIR"/O37_19C6.ASM "$SDIR"/O37_1C56.ASM \
  "$SDIR"/O37_1CCC.ASM "$SDIR"/O37_1E0F.ASM "$SDIR"/O12_0000.ASM \
  "$SDIR"/O12_025C.ASM "$SDIR"/O12_054D.ASM "$SDIR"/O12_07A4.ASM \
  "$SDIR"/O12_0A2E.ASM "$SDIR"/O12_0CBF.ASM "$SDIR"/O12_0F45.ASM \
  "$SDIR"/O12_1199.ASM "$SDIR"/O12_13B0.ASM "$SDIR"/O12_1616.ASM \
  "$SDIR"/O12_1834.ASM "$SDIR"/O12_1A8E.ASM "$SDIR"/O12_1D01.ASM \
  "$SDIR"/O12_1DAB.ASM "$SDIR"/O12_1EF3.ASM "$SDIR"/O15_0000.ASM \
  "$SDIR"/O15_0235.ASM "$SDIR"/O15_0499.ASM "$SDIR"/O15_06FD.ASM \
  "$SDIR"/O15_0959.ASM "$SDIR"/O15_0C1E.ASM "$SDIR"/O15_0E25.ASM \
  "$SDIR"/O15_1073.ASM "$SDIR"/O15_11C2.ASM "$SDIR"/O15_14FE.ASM \
  "$SDIR"/O15_1760.ASM "$SDIR"/O15_19E9.ASM "$SDIR"/O15_1C1E.ASM \
  "$SDIR"/O15_1C90.ASM "$SDIR"/O15_1E33.ASM "$W/SKEL27/"
# wave-W4 landing (w4a/w4b manifests sec.1, wired 001-wirew4, org
# 20261024-0705): the 57 DB-verbatim SEG17C/SEG11C/SEG08C/SEG04C cells
# (ords 17/11/8/4, 10,040 + 10,840 + 9,192 + 11,791 B; uniform
# cost-rank order 39 < 41 < 42 < 44; ALL-PARKED form plus the FOUR
# flags-law DD conversions, one per ord; the SEG17C/SEG11C/SEG08C/
# SEG04C stub bytes retire in SEG27A)
cp "$SDIR"/O17_0000.ASM "$SDIR"/O17_025C.ASM "$SDIR"/O17_05B7.ASM \
  "$SDIR"/O17_085A.ASM "$SDIR"/O17_0C51.ASM "$SDIR"/O17_0ECC.ASM \
  "$SDIR"/O17_111F.ASM "$SDIR"/O17_145A.ASM "$SDIR"/O17_23D6.ASM \
  "$SDIR"/O17_25A8.ASM "$SDIR"/O17_2633.ASM \
  "$SDIR"/O11_0000.ASM "$SDIR"/O11_025C.ASM "$SDIR"/O11_05C5.ASM \
  "$SDIR"/O11_0817.ASM "$SDIR"/O11_0BCA.ASM "$SDIR"/O11_0F68.ASM \
  "$SDIR"/O11_121B.ASM "$SDIR"/O11_15C0.ASM "$SDIR"/O11_19D6.ASM \
  "$SDIR"/O11_1EA4.ASM "$SDIR"/O11_2248.ASM "$SDIR"/O11_249C.ASM \
  "$SDIR"/O11_2748.ASM "$SDIR"/O11_2855.ASM "$SDIR"/O11_2933.ASM \
  "$SDIR"/O8_0000.ASM "$SDIR"/O8_025C.ASM "$SDIR"/O8_030D.ASM \
  "$SDIR"/O8_0691.ASM "$SDIR"/O8_0F7C.ASM "$SDIR"/O8_1278.ASM \
  "$SDIR"/O8_1550.ASM "$SDIR"/O8_1610.ASM "$SDIR"/O8_190F.ASM \
  "$SDIR"/O8_1A20.ASM "$SDIR"/O8_1C0E.ASM "$SDIR"/O8_2327.ASM \
  "$SDIR"/O4_0000.ASM "$SDIR"/O4_025C.ASM "$SDIR"/O4_0403.ASM \
  "$SDIR"/O4_0AA3.ASM "$SDIR"/O4_0DAA.ASM "$SDIR"/O4_0F2B.ASM \
  "$SDIR"/O4_1274.ASM "$SDIR"/O4_1427.ASM "$SDIR"/O4_16B2.ASM \
  "$SDIR"/O4_187E.ASM "$SDIR"/O4_1A29.ASM "$SDIR"/O4_1C8C.ASM \
  "$SDIR"/O4_1EB6.ASM "$SDIR"/O4_212D.ASM "$SDIR"/O4_2296.ASM \
  "$SDIR"/O4_2502.ASM "$SDIR"/O4_2583.ASM "$SDIR"/O4_26DB.ASM \
  "$SDIR"/O4_28B9.ASM "$W/SKEL27/"
# wave-W4C landing (w4c-manifest sec.1, wired 001-wirew4c, org
# 20261024-0800): the 19 DB-verbatim SEG29C/SEG50C cells (ords 29/50,
# 6,892 + 9,128 B; uniform cost-rank order 24 < 38; the band slots
# INSIDE the wave-W4 band, before the landed W4A group; ALL-PARKED form
# plus the TWO flags-law DD conversions, one per ord; the SEG29C stub
# byte retires in SEG27B; SEG50C's pre-wave contributors T50TRIO +
# PQ0E6E + T4421D4 retire from the link-A RSP)
cp "$SDIR"/O29_0000.ASM "$SDIR"/O29_027E.ASM "$SDIR"/O29_06E3.ASM \
  "$SDIR"/O29_0A51.ASM "$SDIR"/O29_0DC5.ASM "$SDIR"/O29_10EC.ASM \
  "$SDIR"/O29_14F2.ASM "$SDIR"/O29_198E.ASM "$SDIR"/O29_1A6D.ASM \
  "$SDIR"/O50_0000.ASM "$SDIR"/O50_0334.ASM "$SDIR"/O50_079E.ASM \
  "$SDIR"/O50_0C38.ASM "$SDIR"/O50_108C.ASM "$SDIR"/O50_14C8.ASM \
  "$SDIR"/O50_1941.ASM "$SDIR"/O50_1D87.ASM "$SDIR"/O50_21D4.ASM \
  "$SDIR"/O50_2277.ASM "$W/SKEL27/"
# wave-W4D landing (w4d-manifest sec.1, wired 001-wirew4d, org
# 20261024-0900): the 28 DB-verbatim SEG40C/SEG42C cells (ords 40/42,
# 9,975 + 16,078 B; uniform cost-rank order 43 < 45; the band slots
# INSIDE the wave-W4 band by rank: O40 after O8 (42 < 43), O42 after
# O4 (44 < 45); ALL-PARKED form plus the TWO flags-law DD conversions,
# one per ord; the SEG40C/SEG42C stub bytes retire in SEG27B; the
# @Op42_3b4b$qnvt1ul inert trio retires name-matched in EXT27AM -
# LINK-A ONLY (B never references EXT27AM; link B untouched)
cp "$SDIR"/O40_0000.ASM "$SDIR"/O40_033A.ASM "$SDIR"/O40_07BF.ASM \
  "$SDIR"/O40_0BBB.ASM "$SDIR"/O40_0DDB.ASM "$SDIR"/O40_111D.ASM \
  "$SDIR"/O40_1542.ASM "$SDIR"/O40_1B6C.ASM "$SDIR"/O40_1F09.ASM \
  "$SDIR"/O40_235A.ASM "$SDIR"/O40_260D.ASM \
  "$SDIR"/O42_0000.ASM "$SDIR"/O42_03F6.ASM "$SDIR"/O42_0D8B.ASM \
  "$SDIR"/O42_11BD.ASM "$SDIR"/O42_15AB.ASM "$SDIR"/O42_196E.ASM \
  "$SDIR"/O42_1DB5.ASM "$SDIR"/O42_2087.ASM "$SDIR"/O42_24CB.ASM \
  "$SDIR"/O42_2815.ASM "$SDIR"/O42_2BA3.ASM "$SDIR"/O42_2FAF.ASM \
  "$SDIR"/O42_33A6.ASM "$SDIR"/O42_357E.ASM "$SDIR"/O42_391E.ASM \
  "$SDIR"/O42_3BE5.ASM "$SDIR"/O42_3DF9.ASM "$W/SKEL27/"
# wave-W4E landing (w4e-manifest sec.1, wired 001-wirew4d round-2, org
# 20261024-0900): the 25 DB-verbatim SEG35C/SEG44C cells (ords 35/44,
# 8,886 + 17,498 B; uniform cost-rank order 40 < 46; the band completes
# by rank: O35 after O17 (39 < 40), before O11 (40 < 41); O44 closes
# the band after O42 (45 < 46); ALL-PARKED form plus the TWO flags-law
# DD conversions, one per ord; the SEG35C/SEG44C stub bytes retire in
# SEG27B; the @Op44_2c2b$qnv inert trio retires name-matched in
# EXT27AV - LINK-A provider; EXT27A's LINK-B-ONLY twin STAYS, the W3A
# law)
cp "$SDIR"/O35_0000.ASM "$SDIR"/O35_0360.ASM "$SDIR"/O35_0850.ASM \
  "$SDIR"/O35_0BEB.ASM "$SDIR"/O35_0F79.ASM "$SDIR"/O35_135F.ASM \
  "$SDIR"/O35_174A.ASM "$SDIR"/O35_1B17.ASM "$SDIR"/O35_20C0.ASM \
  "$SDIR"/O35_215F.ASM \
  "$SDIR"/O44_0000.ASM "$SDIR"/O44_03AC.ASM "$SDIR"/O44_0B6A.ASM \
  "$SDIR"/O44_0F4A.ASM "$SDIR"/O44_1417.ASM "$SDIR"/O44_1C24.ASM \
  "$SDIR"/O44_2004.ASM "$SDIR"/O44_2401.ASM "$SDIR"/O44_2619.ASM \
  "$SDIR"/O44_2A1C.ASM "$SDIR"/O44_2DFF.ASM "$SDIR"/O44_30EA.ASM \
  "$SDIR"/O44_3444.ASM "$SDIR"/O44_39BE.ASM "$SDIR"/O44_39FB.ASM \
  "$W/SKEL27/"
# seg-2 wiring (ticket 002-wire-compose, org 20261023-2124): the 12
# DB-verbatim SEG02C cells (the PUBLICDLL _SCRIPTMAIN EP flip rides in
# S2TAIL - directive-only; the DEF fallback stays unused; SEG27A.ASM's
# SEG02C stub byte retires in the same landing)
cp "$SDIR"/S2HEAD.ASM "$SDIR"/S2OPMVE.ASM "$SDIR"/S2APIC.ASM \
  "$SDIR"/S2APDSP.ASM "$SDIR"/S2MVR82.ASM "$SDIR"/S2ENGRT.ASM \
  "$SDIR"/S2APPLY.ASM "$SDIR"/S2API58.ASM "$SDIR"/S2AP88C.ASM \
  "$SDIR"/S2FONT.ASM "$SDIR"/S2RELAY.ASM "$SDIR"/S2TAIL.ASM "$W/SKEL27/"
# wave-W1A landing (w1a-manifest, ticket 003-wave-w1a, wired by
# 002-w1-compose, org 20261023-2235): the five single-cell segments
cp "$SDIR"/O3_0000.ASM "$SDIR"/O5_0000.ASM "$SDIR"/O22_0000.ASM \
  "$SDIR"/O36_0000.ASM "$SDIR"/O43_0000.ASM "$W/SKEL27/"
# T3 LEDGER WINDOW (Tq3Ledger16, run 20261030-1100, readout 028; mirrors
# the T1/T2/TQ staging windows): the ledgers for ords 21 / 34 / 23 / 9
# ride the standing cp rows - all ten T3-touched cells already stage:
# O21_* (wave-W1C), O34_0000/025C/085A/0ACD/0D00/0EC9/119C/1301/142B/1572/
# 16D6/1842/1907/1BEB (wave-W3A), O23_0000/025C/0442/069E/092F/0B29/0F34/
# 107C/1326/1468/15E7/1825 (wave-W3B), O9_0000/0235/0407/05BA/071C/0929/
# 0B32/0D36/0E17/0FF3/1218/148A/160B (wave-W2C), O8_1C0E (wave-W2A). The
# nine T3 mints are ZERO-IMAGE-BYTE label edits inside those same cells
# (four offset-0 anchors, five additive homes; two rows split at a seat,
# the zero-image-byte O35_215F precedent), so no cp row changes and no
# RSP row changes. Readout 028 records the per-cell mint map and the
# header-PUBLIC placement law (TASM emits the PUBDEF only for a PUBLIC
# written in the header block, above the SEGMENT directive).
# lane-8/10 member OBJs stage as-is (no compile; ticket 004 manifest):
# 8 lane-8 members (link) + 6 lane-10 members (staged, unlinked)
cp "$SDIR"/S1CTYPE/*.OBJ "$SDIR"/S1HEAP/*.OBJ "$W/SKEL27/OBJ/"
# rtl8 corridors (ticket 002, org 20261022-2100): the CWL member
# sources stage into SRC - ioerror.cas stages as IOERROR.C (it is C with
# #pragma inline, so BCC drives TASM for it; .CAS is not a BCC input
# extension). _NFILE.H stages into INC AFTER the RTLINC copy above (kit
# override: the stock 6.5 header hard-defines _NFILE_ 20 with no guard;
# the target's RTL8 DLL build used 50 - the FILES2 gate is __nfile=32 00).
# The 28 corridor carriers (the 16 rtl-3 sec.4 cells + the DG4462T seam
# + the G8 re-cuts/class cells DG4A32CT/DG4A7CT/DG4E8C4T/DG4EB8AT/
# DG4EB8BT/DG4F06XT/DG4F0CBT + the G8-r1 DG487CT seam) and the ten member
# compile RSPs stage; G8 (2026-10-23) landed all three members and
# retired six carriers from the LINK; G8-r1 (2026-10-23) adds PUTC and
# retires DG487AT from the LINK (the putc.c `cr` seam law). The seven
# link-retired cells stay compiled as gate artifacts - the DG41A4T law.
RTLSRC=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BCRTL8/SOURCE
cp "$RTLSRC/IO/COMMON16/FILES.C" "$RTLSRC/IO/COMMON16/FILES2.C" \
  "$RTLSRC/IO/COMMON16/PERROR.C" "$W/SKEL27/SRC/"
# Q5 TRANCHE A (ticket 002-m16-q5-vacate, org run 20261027-1100): the
# IOERROR/PERROR/SUBALLOC/PUTC source-staging rows stay as the DERIVATION
# RECORDS (the ATEXIT.RSP retirement precedent) - their vendor BCC build
# pairs retire in S27CUT.BAT; the DGROUP-class data lands via the four
# DGROUP-side twins staged above, and the __CG_QUIET EXTDEF stays via
# XEXIT27 (the standing undefined set is census-locked).
cp "$RTLSRC/IO/COMMON16/IOERROR.CAS" "$W/SKEL27/SRC/IOERROR.C"
cp "$RTLSRC/IO/WIN16/WCFNCPTR.CPP" "$W/SKEL27/SRC/"
# Q3 TWIN (002-o53-resid, org 20261024-1600): SETARGV0.C/EXIT.C stop
# staging - the vendor BCC pairs retire; XSAV027.ASM/XEXIT27.ASM are the
# byte-exact TASM twins (iso SE/trio deltas) and stage with the TASM
# scaffold below. The SETARGV0.RSP/EXIT.RSP rows keep the derivation
# record (the ATEXIT.RSP retirement precedent).
cp "$RTLSRC/MEMORY/WIN16/SUBALLOC.CPP" "$W/SKEL27/SRC/"
# G8-r1 (2026-10-23): the rtlvar SUBALLOC variant overrides the RTLSRC
# copy - the source `#undef`s __DLL__ because -WD PREDEFINEs it and
# -U__DLL__ cannot (the 00:29 boot compiled the TU empty). And PUTC.C
# stages: the pulled CWL putc.c member owns the `0d`+pad seam head at
# [0x487a) - the minimal-member law recompiles it in-kit.
cp "$SDIR/../rtlvar/SUBALLOC.CPP" "$W/SKEL27/SRC/SUBALLOC.CPP"
# 001-ord1-parity (org 20261023-2028): rtlvar EXIT.C overrode the RTLSRC
# copy (the variant dropped the TU's own _cexit definition; the provider
# is S1EXIT.ASM's PUBLIC __cexit at the F499A seam). ATEXIT.C/ATEXIT.RSP
# retired with the enumerated ATEXIT swap. Q3 (002-o53resid): the
# rtlvar/EXIT.C row retires with the EXIT.BCC pair - the twin carries
# the TU (the rtlvar variant's ledger note stands in the readout).
cp "$RTLSRC/IO/COMMON16/PUTC.C" "$W/SKEL27/SRC/"
cp "$SDIR/_NFILE.H" "$W/SKEL27/INC/"
cp "$SDIR"/DG41A4T.ASM "$SDIR"/DG4426T.ASM "$SDIR"/DG4462T.ASM \
  "$SDIR"/DG487AT.ASM "$SDIR"/DG487CT.ASM "$SDIR"/DG44C2T.ASM "$SDIR"/DG4888T.ASM "$SDIR"/DG4945T.ASM \
  "$SDIR"/DG49FET.ASM "$SDIR"/DG4A32T.ASM "$SDIR"/DG4A6ET.ASM \
  "$SDIR"/DG4A7AT.ASM "$SDIR"/DG4ABCT.ASM "$SDIR"/DG4C9AT.ASM \
  "$SDIR"/DG4E5DT.ASM "$SDIR"/DG4E84T.ASM "$SDIR"/DG4E8CT.ASM \
  "$SDIR"/DG4EB8T.ASM "$SDIR"/DG4F0CT.ASM \
  "$SDIR"/DG4A32CT.ASM "$SDIR"/DG4A7CT.ASM "$SDIR"/DG4E8C4T.ASM \
  "$SDIR"/DG4EB8AT.ASM "$SDIR"/DG4EB8BT.ASM "$SDIR"/DG4F06XT.ASM \
  "$SDIR"/DG4F0CBT.ASM "$SDIR"/DG4A14T.ASM \
  "$SDIR"/T48B8AT.ASM "$SDIR"/DG4A6CT.ASM "$SDIR"/DG4F0ET.ASM "$W/SKEL27/"
# 020 seg-57 SURGERY (Surg57B16, org 20261030-1100): the 10 zone carriers +
# the trimmed SETARGV0 twin - the vendor-partition-matched re-carriers that
# close the ord-57 tail-band wall (readout 020): P1..P4/Q1..Q5/R own the
# fixup-bearing runs of the retired DG4EB8AT/DG4EB8BT/DG4F06XT cells
# (byte-verbatim vs iso; DD seats) under the C0D group skeleton (_CVTSEG /
# _INIT_ / _INITEND_ / _EXIT_); XSAV027T keeps the _DATA 31 B + __argv0.
# The retired three stay compiled above as gate artifacts (DG41A4T law).
cp "$SDIR"/S57P1.ASM "$SDIR"/S57P2.ASM "$SDIR"/S57P3.ASM "$SDIR"/S57P4.ASM \
  "$SDIR"/S57Q1.ASM "$SDIR"/S57Q2.ASM "$SDIR"/S57Q3.ASM "$SDIR"/S57Q4.ASM \
  "$SDIR"/S57Q5.ASM "$SDIR"/S57R.ASM "$SDIR"/XSAV027T.ASM "$W/SKEL27/"
# corridor-fix (ticket 001-corridor-fix, org 20261023-2124): the
# ATEXIT member re-home cells ride the corridor cp block above
# (T48B8AT band + DG4A6CT/DG4F0ET DGROUP); ATEXIT.OBJ stops being
# link-referenced (staged MEM copy remains the unlinked artifact).
cp "$SDIR"/FILES.RSP "$SDIR"/FILES2.RSP "$SDIR"/IOERROR.RSP \
  "$SDIR"/PERROR.RSP "$SDIR"/WCFNCPTR.RSP "$SDIR"/SETARGV0.RSP \
  "$SDIR"/EXIT.RSP "$SDIR"/SUBALLOC.RSP "$SDIR"/PUTC.RSP "$W/SKEL27/"
# Q5 TRANCHE A (002-m16-q5-vacate): the IOERROR.RSP/PERROR.RSP/SUBALLOC.RSP/
# PUTC.RSP staging rows stay as derivation records (their BCC build pairs
# retire in S27CUT.BAT); SETARGV0.RSP/EXIT.RSP stay per the Q3 precedent.
# lane-3 fp band (001-s1-fpconv): the 10 MATHWL members extract
# host-side (byte-exact TLIB-equivalent module streams; S1FPSCAN
# loses its _SCNSEG record - see tool docstring) and the realcvt2
# verbatim cell stages. Tool path is SDIR-relative: staging must work
# from any cwd (002-r2: the old decomp/tools relative path silently
# depended on repo-root cwd - the boot-2 member-OBJ miss class).
python3 "$SDIR/../tools/s1fp_census.py" --extract \
    /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BORLAND/LIB/MATHWL.LIB \
    "$W/SKEL27/OBJ"
# 002-r2 member-OBJ gate: every RSP-referenced member must exist
# post-stage (16 MATHWL/fpinit extracts + 8 lane-8 + 6 lane-10 + 2
# lane-13 members) or staging aborts HERE - a host-side FAIL beats a
# DOS TLINK 'Unable to open file' mid-boot (the boot-2 failure class).
for m in S1FPLDTR S1FPSCAN S1FPSCND S1FPXCVT S1FPFBST S1FPMERR \
         S1FPPW10 S1FPMTH1 S1FPMTHD S1FPSQRT S1FPSQTD S1FPP10C \
         S1FPP10T S1FPFTOL S1FPINIT S1FPINI2 \
         GETDATE SETDATE \
         TOUPPER FSTRUPR FLXMUL HLDIV NLXMUL LONGTOA SCANTOL ATOL \
         WINMEM FSCOPY HSPUSH NSCOPY MOVEDATA; do
  [ -f "$W/SKEL27/OBJ/$m.OBJ" ] || { echo "STAGE FAILED: missing member OBJ $m.OBJ"; exit 9; }
done
echo "member OBJ gate: 31/31 staged"
# 002-r3 (CEO): the BAT wipes OBJ\*.OBJ at boot start (line 6 del) -
# stage the member OBJs into MEM/ too; the BAT restores them post-del
mkdir -p "$W/SKEL27/MEM"
cp "$W"/SKEL27/OBJ/*.OBJ "$W/SKEL27/MEM/"
cp "$SDIR/S1FPRCVT.ASM" "$W/SKEL27/"
# the T3-wave carves (T33CAR/T33GRG/T337CT ASM) RETIRE with the w3c
# ord-53 cutover (20261028, boot #15): their windows render from the
# O53 cells; the ASM files stay in decomp/skel27 as derivation records.
# M4 chkstk swap (g1-chain 2026-10-22): the RTL8 H_CHKSTK.ASM verbatim twin
cp "$SDIR"/HCHK27G.ASM "$SDIR"/HCHK27G.RSP "$W/SKEL27/"
cp "$SDIR"/SKELD27.C "$W/SKEL27/"
cp "$SDIR"/S27CA.RSP "$SDIR"/S27CUTEH.RSP "$SDIR"/S27EHVS2.RSP \
  "$SDIR"/S27EHVS3.RSP "$SDIR"/S27STB.RSP \
  "$SDIR"/S27PQ.RSP "$SDIR"/S48F3.RSP "$SDIR"/S48TW9.RSP \
  "$SDIR"/S27T3Z.RSP \
  "$SDIR"/S27T3Z2.RSP "$W/SKEL27/"
# S27T3{A..K}/S27T3{30A..37C}/S27T325A.RSP stop staging - the w3c ord-53
# cutover (20261028, boot #15): the stem/pilot compile tuples retire with
# the BCC rows (the RSP files stay in decomp/skel27 as derivation records).
# S27FD.RSP stops staging - the T7BAB9B band-cell cutover (ticket
# 002-task-wire28): FD07BA no longer compiles (see the SRC loop note)
# S27EC.RSP stops staging - the straddle ruling (b), org 20261022-1613
# (the CC-EC1354 compile cell is retired from S27CUT.BAT; the RSP file
# stays in decomp/skel27 as the compile-tuple record)
cp "$SDIR"/S27CUT-A.RSP "$SDIR"/S27CUT-B.RSP "$W/SKEL27/"
cp "$SDIR"/S27.DEF "$W/SKEL27/DEF/"
# 002-r1 DEF CRLF law (RUNBOOK43 sec.0): TLINK (DOS) needs CRLF BETWEEN
# DEF statements - the staged DEF must carry CRLF terminators; any LF
# terminator fails staging (exit 9, the DEF DRIFT convention). CR count
# must equal LF count (every line CRLF).
DEF="$W/SKEL27/DEF/S27.DEF"
if [ "$(tr -cd '\r' < "$DEF" | wc -c)" -ne "$(tr -cd '\n' < "$DEF" | wc -c)" ]; then
  echo "DEF CRLF FAIL: $DEF (LF terminators - TLINK needs CRLF between statements)"
  exit 9
fi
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
echo "--- next: sh decomp/skel27/RUNCUT.SH ; then copy out + gate ---"
