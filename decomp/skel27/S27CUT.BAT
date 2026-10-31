@echo off
echo S27-START > D:\SKEL27.LOG
if not exist D:\SKEL27\S27CA.RSP echo NO-STAGE >> D:\SKEL27.LOG
if not exist D:\SKEL27\S27CA.RSP goto done
rem ==== ST5 SIDECAR TWO-PHASE WINDOW (readout 111, lane LaneLC54): phase 1 =
rem ==== BCC + TASM ONLY. The host-side injector st5_sidecar.py rewrites the
rem ==== eight staged ord-53 cell OBJs (EXTDEF + loc5 FIXUPP sidecars,
rem ==== manifest st5_sites.json; the 51 convertible rows of the 54-row iso
rem ==== st5 census) BETWEEN the two boots, then stages S27LINK.GO; the
rem ==== second boot jumps to :link for the TLINK cells. Without the GO
rem ==== flag the link cells are unreachable - a FIXUPP sidecar injected
rem ==== AFTER TLINK would be read by nothing (the skel43 F-FP law, 079),
rem ==== and TASM itself never emits loc5 (104 §0 item 2).
if exist D:\SKEL27\S27LINK.GO goto link
if not exist D:\SKEL27\OBJ md D:\SKEL27\OBJ >nul
del D:\SKEL27\OBJ\*.OBJ >nul
del D:\SKEL27\*.DLL D:\SKEL27\*.MAP >nul
rem ---- 002-r3 (CEO): restore the staged member OBJs the line-6 del
rem ---- wiped (30 members: 14 MATHWL + 8 lane-8 + 6 lane-10 + 2 lane-13
rem ---- GETDATE/SETDATE; they have NO compile line - STAGECUT
rem ---- extracts/copies them to MEM)
copy D:\SKEL27\MEM\*.OBJ D:\SKEL27\OBJ\ >nul
if not exist D:\SKEL27\OBJ\S1FPLDTR.OBJ echo FAIL MEM-RESTORE >> D:\SKEL27.LOG
rem ==== CUTOVER (cutover-prep 2026-10-21): the 11 gap drafts + the 14
rem ==== surviving band modules + the folds (ACTR10D0->GA04C4,
rem ==== GD10A4->MEI1380, MNE075A->GA04C4 include, MCI0CC2->GC0CDA
rem ==== include). G27A..G27E retired; G27F -> G27FT (28-B tail);
rem ==== PCM27 added at the [045f,047c) seam.
rem ---- band modules: app tuple, 14 TUs (GC0CDA + GB07E5 + GB0BE1 +
rem ---- GB0C18 + GE160C ride the TASM ladder below - sessions 10/11) ----
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27CA.RSP >> D:\SKEL27.LOG
rem (CC-GA025C retired — GA025CT ladder cell below, ord27-residuals 2026-10-22)
rem (CC-G27B06D8 retired — rides GA04C4T below, g1-ga04c4 2026-10-22)
rem (CC-MTC0C6A retired — MTC0C6AT ladder cell below, ord27-residuals 2026-10-22)
rem (CC-PSC1594 retired — PSC1594T ladder cell below, g1-plus5 2026-10-22)
if not exist D:\SKEL27\OBJ\PSR1698.OBJ echo FAIL CC-PSR1698 >> D:\SKEL27.LOG
rem (CC-PSD1706 retired — PSDT ladder cell below, g1-popfs-psdmaa 2026-10-22)
if not exist D:\SKEL27\OBJ\MTL1A18.OBJ echo FAIL CC-MTL1A18 >> D:\SKEL27.LOG
rem ---- MM1A68 + MF1CE0 + GF1DCB ride the TASM ladder below (session-12
rem ---- fix-forward: ladder cells 8/9 + the CommitDispatch tail staged
rem ---- 05:18, wired here — the BCC gates retire with the CPPs)
rem (CC-POP1AE2/CC-FS1C99 retired — POPFST/FS1C99T ladder cells below)
rem (CC-MF1CE0 retired — MF1CE0T ladder cell below)
rem (CC-SC1D7B retired — SC1D7BT BYTE-SEGDEF ladder cell below, g1-plus5)
rem (CC-GF1DA8 retired — GF1DA8T ladder cell below, g1-plus5)
rem (CC-GF1DCB retired — GF1DCBT ladder cell below)
rem ---- the EH tuple retires ENTIRELY (session 14, org 20261022-1320):
rem ---- MEI1380A+ZUM27 -> MEIFUSE; MAA17C7 -> MAAT; MA18B2 -> MA18B2T;
rem ---- MCD1968 -> MCD1968T; GA04C4(+G27B06D8) -> GA04C4T; GD0E90 ->
rem ---- GD0E90T — every -Vf/-Vs TU is now a TASM ladder cell below
rem ---- extern-resolution stub TU (ord-1 band, -zC_TEXT, -w-par law) ----
rem ---- (cutover 20261023-1236, ticket 002: EXT27.OBJ RETIRES from
rem ---- S27CUT-A.RSP line 2; the compile rides as the gate artifact -
rem ---- the DG41A4T law. The 159 demanded publics mint in EXT27A.ASM -
rem ---- the census table in readout 002-cut-over.) ----
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27STB.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\EXT27.OBJ echo FAIL CC-EXT27 >> D:\SKEL27.LOG
rem ---- band-span landings (band-span 2026-10-21): FD07BA = the ord-28
rem ---- module (gid 0x10d8, slice 988 B); own segment via -zCSEG28C.
rem ---- (CC-EC1354 retired — the EC1354-straddle ruling (b), org
rem ---- 20261022-1613: the ord-26 module is the EC1354L ladder cell
rem ---- below; SEG26C is declared by the ord-26 TASM cells themselves)
rem ---- (CC-FD07BA retired — the T7BAB9B band-cell cutover (ticket
rem ---- 002-task-wire28, org 20261023-0906): the [0x07ba,0x0b9b) band
rem ---- lands as the T7BAB9B TASM cell below; SEG28PAD retires with it
rem ---- (the band ends exactly 0xb9b); S27FD.RSP stops staging;
rem ---- FD07BA.CPP stays in decomp/app as the derivation record)
rem ---- (CC-PQ0E6E retired -- the O50 cell cutover (ticket 001-wirew4c,
rem ---- org 20261024-0800): the 10 DB-verbatim SEG50C cells land the full
rem ---- 9,128 B; PQ0E6E.OBJ leaves the link-A RSP (with the T50TRIO and
rem ---- T4421D4 tokens -- all three contributed SEG50C) and stops
rem ---- compiling/staging. S27CUT-B.RSP keeps its pre-wave PQ0E6E row;
rem ---- link B resolves it from the persisted OBJ (staging is additive).
rem ---- DLL entry stub (phase-C SKELD shape) ----
C:\BORLAND\BIN\BCC.EXE -ml -WD -c -IC:\BORLAND\INCLUDE -zC_TEXT -oD:\SKEL27\OBJ\SKELD16.OBJ D:\SKEL27\SKELD27.C >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SKELD16.OBJ echo FAIL CC-SKELD16 >> D:\SKEL27.LOG
rem ---- Q5 TRANCHE A (ticket 002-m16-q5-vacate, org run 20261027-1100):
rem ---- the 001-atomic35 hold is LIFTED for 7 of the 9 lot members: the
rem ---- DGROUP-class sides the hold protected are KEPT as DGROUP-side-
rem ---- only TASM twins (PERROR 720, IOERROR 91, SETARGV0 43, EXIT 14,
rem ---- PUTC 1, SUBALLOC 0 + the twins' 6+6 INIT/EXIT), only the SEG53C
rem ---- code sides retire - every SEG53C public measured zero live
rem ---- demand (readout 002 D2, re-verified 20261027 pre-edit). The
rem ---- EXT27AV/EXT27AM front-end family is KEEP (36/100 live publics;
rem ---- vacate only at TU-track completion). SKELD53C = the LINK-A-ONLY
rem ---- SEG53C carrier of SKELD27.C's publics (__LockDLL + LibMain;
rem ---- C0D's EXTDEFs bind by name, segment-free) - all sides measured
rem ---- zero (D2: _DATA/_BSS 0+0), so it leaves WHOLE: the BCC line
rem ---- retires, RSP line 207 drops the stem. SKELD16.OBJ stays _TEXT
rem ---- for link B. SKELD27.C stays as the derivation record.
rem ==== the RTL 8.0 C0D (rtl8-adopt 2026-10-21): MAIN16.DLL's _DATA renders
rem ==== 'Copyright 1995' + the KERNEL/FREELIBRARY string trio (DGROUP
rem ==== 0x47/0x4e, iso re-read) = BCRTL8's C0D.ASM verbatim; stock C0DL.OBJ
rem ==== is the 6.5 drop ('Copyright 1994', no trio). cwd=D:\SKEL27\INC so
rem ==== RULES.ASI resolves to the staged RTL8 COMMON16 set (the twin law,
rem ==== DGDGATE.BAT); __LockDLL still resolves from the SKELD27.C stub.
cd D:\SKEL27\INC
C:\BORLAND\BIN\TASM.EXE @D:\SKEL27\C0DG.RSP >> D:\SKEL27.LOG
cd D:\
if not exist D:\SKEL27\OBJ\C0D.OBJ echo FAIL TASM-C0D >> D:\SKEL27.LOG
rem ---- TASM scaffold: cushions + the two seam/tail stubs + data ----
rem ---- seg-1 spine lanes 3/4/5/6/7 (cutover 20261023-1236, tickets
rem ---- 001+002+003): S1FPRCVT = the realcvt2 verbatim cell (the 10
rem ---- MATHWL members need NO compile - s1fp_census.py --extract
rem ---- writes their OBJs host-side, STAGECUT.SH); S1DYNBND (8.3
rem ---- rename of S1DYNBIND) carries 6 real KERNEL import fixups
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1FPRCVT.ASM, D:\SKEL27\OBJ\S1FPRCVT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1FPRCVT.OBJ echo FAIL ASM-S1FPRCVT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1STRMEM.ASM, D:\SKEL27\OBJ\S1STRMEM.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1STRMEM.OBJ echo FAIL ASM-S1STRMEM >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1DYNBND.ASM, D:\SKEL27\OBJ\S1DYNBND.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1DYNBND.OBJ echo FAIL ASM-S1DYNBND >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1STR2.ASM, D:\SKEL27\OBJ\S1STR2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1STR2.OBJ echo FAIL ASM-S1STR2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1STDIO.ASM, D:\SKEL27\OBJ\S1STDIO.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1STDIO.OBJ echo FAIL ASM-S1STDIO >> D:\SKEL27.LOG
rem ---- seg-1 spine lanes 8+10 (cutover 20261023-1236, ticket 004-s1-
rem ---- ctype-heap): the 8 DB cells (S1CTYPE = the USER!1 import band;
rem ---- S1CTP1/S1CTP2 = the two declared pad bytes; S1HEAP* = the
rem ---- far-heap cells). The 14 CWL member OBJs need NO compile (they
rem ---- stage as-is, STAGECUT.SH). 001-ord1-parity (org 20261023-2028):
rem ---- the six lane-10 members now LINK IN-BAND at their target seams
rem ---- (S27CUT-A.RSP): WINMEM [0x446d,0x44d2), FSCOPY/HSPUSH/NSCOPY
rem ---- [0x47c9,0x4828), MOVEDATA [0x4882,0x48a6), ATEXIT [0x48b8,
rem ---- 0x48ea) - the +282 B the 20:25 boot smeared (S1HEAPB landed
rem ---- -101 B, S1EXIT -282 B; the dense 0x446d..0x6005 drift).
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1CTYPE.ASM, D:\SKEL27\OBJ\S1CTYPE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1CTYPE.OBJ echo FAIL ASM-S1CTYPE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1CTP1.ASM, D:\SKEL27\OBJ\S1CTP1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1CTP1.OBJ echo FAIL ASM-S1CTP1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1CTP2.ASM, D:\SKEL27\OBJ\S1CTP2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1CTP2.OBJ echo FAIL ASM-S1CTP2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1HEAPA.ASM, D:\SKEL27\OBJ\S1HEAPA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1HEAPA.OBJ echo FAIL ASM-S1HEAPA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1HEAPB.ASM, D:\SKEL27\OBJ\S1HEAPB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1HEAPB.OBJ echo FAIL ASM-S1HEAPB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1HEAPC.ASM, D:\SKEL27\OBJ\S1HEAPC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1HEAPC.OBJ echo FAIL ASM-S1HEAPC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1HEAPD.ASM, D:\SKEL27\OBJ\S1HEAPD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1HEAPD.OBJ echo FAIL ASM-S1HEAPD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1HEAPE.ASM, D:\SKEL27\OBJ\S1HEAPE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1HEAPE.OBJ echo FAIL ASM-S1HEAPE >> D:\SKEL27.LOG
rem ---- seg-1 spine lanes 9+11+12+13 (org 20261023-1902, tickets
rem ---- 002-s1-tables + 003-s1-exit-time): S1REAL = the __realfmt
rem ---- dispatch-thunk island cell [0x36d4,0x3cc8); S1EXIT* = the
rem ---- exit/signal band cells (S1EXITC carries the REAL __errorBox
rem ---- body + the WIN87EM!1=__FPMATH row - the EXT27AM mint retirement
rem ---- is the paired edit); S1EHTBL = the EH dispatch-thunk park cell
rem ---- [0x5058,0x53ea); S1TIME* = the time band tiles. The lane-13
rem ---- members GETDATE.OBJ/SETDATE.OBJ need NO compile (they stage
rem ---- as-is, STAGECUT.SH; MEM holds them against the line-6 del).
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1REAL.ASM, D:\SKEL27\OBJ\S1REAL.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1REAL.OBJ echo FAIL ASM-S1REAL >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1EHTBL.ASM, D:\SKEL27\OBJ\S1EHTBL.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1EHTBL.OBJ echo FAIL ASM-S1EHTBL >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1EXIT.ASM, D:\SKEL27\OBJ\S1EXIT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1EXIT.OBJ echo FAIL ASM-S1EXIT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1EXITB.ASM, D:\SKEL27\OBJ\S1EXITB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1EXITB.OBJ echo FAIL ASM-S1EXITB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1EXITC.ASM, D:\SKEL27\OBJ\S1EXITC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1EXITC.OBJ echo FAIL ASM-S1EXITC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1TIME.ASM, D:\SKEL27\OBJ\S1TIME.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1TIME.OBJ echo FAIL ASM-S1TIME >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S1TIMEB.ASM, D:\SKEL27\OBJ\S1TIMEB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S1TIMEB.OBJ echo FAIL ASM-S1TIMEB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\EXT27A.ASM, D:\SKEL27\OBJ\EXT27A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\EXT27A.OBJ echo FAIL ASM-EXT27A >> D:\SKEL27.LOG
rem ---- the carrier twins RETIRE (boot #19; the 114-name owner-cell mint
rem ---- program, census readout 091 + the mintall16 lane): EXT27AV/EXT27AM
rem ---- leave link A with every demanded public re-homed iso-true
rem ---- (mirror census orphan = 0 at land time; 757 covered). EXT27A
rem ---- stays (link B evidence state); T32MINT retired at the T2 re-home
rem ---- (boot #22, readout 102).
rem ---- The ASM files stay in decomp/skel27 as derivation records.
rem ---- 009-m16-ladder T1 (20261027-1100): the seg-53 demand-root mint
rem ---- module (the EXT27AM retf form; LINK-A-ONLY - link B never links
rem ---- it; per-mint census in T32MINT.ASM header)
rem ---- T32MINT RETIRES (the T2 re-home, boot #22; readout 102): all 13
rem ---- minted publics re-homed as zero-byte label mints at their
rem ---- iso-true owner-cell seats (O7_025C x2, O7_03AE x3, O7_0584 x2,
rem ---- O29_14F2, O34_1725, O42_2FAF, O42_3DF9, O43_0000, O53_1732;
rem ---- mirror census orphan = 0, FIXUPP+EXTDEF closure; the 12-B
rem ---- module + 1 seam pad leave seg-53, render 7,396 -> 7,383 EXACT).
rem ---- T32MINT.ASM stays in decomp/skel27 as the derivation record
rem ---- (the EXT27AV/AM 092-4 law); the TASM+guard rows above retire.
rem ---- the T3-wave carves (T33CAR/T33GRG/T337CT) RETIRE - the w3c
rem ---- ord-53 cutover (20261028, boot #15): the O53 cell chain owns
rem ---- SEG53C; the 333C/333G/337C windows render from O53_04D4/O53_06FB/
rem ---- O53_1732 (readout 078).
rem ---- the TASM ladder (ga0048-ladder 2026-10-22): GA0048's whole
rem ---- 604-B zone [0,0x25c) as period TASM - the aggregated EH form
rem ---- no compiler emits (M1); CEO-verified zero-diff vs target
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GA48T.ASM, D:\SKEL27\OBJ\GA48T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GA48T.OBJ echo FAIL ASM-GA48T >> D:\SKEL27.LOG
rem ---- the TASM ladder cells 2+3 (session 10, org 20261022-0438):
rem ---- MEI1380T = the Z-trio zone (the GA48T twin; -4 + tuple retire);
rem ---- GC0CDAT = the creator TU (+38; .386 USE16 - first 386-form cell)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MEI1380T.ASM, D:\SKEL27\OBJ\MEI1380T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MEI1380T.OBJ echo FAIL ASM-MEI1380T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GC0CDAT.ASM, D:\SKEL27\OBJ\GC0CDAT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GC0CDAT.OBJ echo FAIL ASM-GC0CDAT >> D:\SKEL27.LOG
rem ---- the TASM ladder cells 4-7 (session 11, org 20261022-0500):
rem ---- the four stragglers close: si-save/stamped-vt/ss-prefix/
rem ---- fused-dword classes authored (the -3 codegen cannot)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GB07E5T.ASM, D:\SKEL27\OBJ\GB07E5T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GB07E5T.OBJ echo FAIL ASM-GB07E5T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GB0BE1T.ASM, D:\SKEL27\OBJ\GB0BE1T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GB0BE1T.OBJ echo FAIL ASM-GB0BE1T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GB0C18T.ASM, D:\SKEL27\OBJ\GB0C18T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GB0C18T.OBJ echo FAIL ASM-GB0C18T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GE160CT.ASM, D:\SKEL27\OBJ\GE160CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GE160CT.OBJ echo FAIL ASM-GE160CT >> D:\SKEL27.LOG
rem ---- the TASM ladder cells 8-10 (session 12): MenuMode 122 B, the
rem ---- MF1CE0 zone, CommitDispatch 84 B — staged 2026-10-22 05:18,
rem ---- wired session-12 fix-forward (the BCC renders' wrong-byte
rem ---- classes: fused-dword pushes, wrong struct offsets, les-elisions)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MM1A68T.ASM, D:\SKEL27\OBJ\MM1A68T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MM1A68T.OBJ echo FAIL ASM-MM1A68T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MF1CE0T.ASM, D:\SKEL27\OBJ\MF1CE0T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MF1CE0T.OBJ echo FAIL ASM-MF1CE0T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GF1DCBT.ASM, D:\SKEL27\OBJ\GF1DCBT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GF1DCBT.OBJ echo FAIL ASM-GF1DCBT >> D:\SKEL27.LOG
rem ---- the ord-27 pose-class cells (ord27-residuals 2026-10-22):
rem ---- GA025CT = the 543-B family (515 code + the 28-B method table
rem ---- folded, retiring PCM27's link slot); MTC0C6AT = EntryMatches 88 B
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GA025CT.ASM, D:\SKEL27\OBJ\GA025CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GA025CT.OBJ echo FAIL ASM-GA025CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MTC0C6AT.ASM, D:\SKEL27\OBJ\MTC0C6AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MTC0C6AT.OBJ echo FAIL ASM-MTC0C6AT >> D:\SKEL27.LOG
rem ---- the session-14 G1 cells (org 20261022-1320): GA04C4T = the
rem ---- whole menuEntry family [0x47c,0xc18) 1,948 B ONE cell (absorbs
rem ---- the GB07E5T/GB0BE1T slots); GD0E90T 608 B; MEIFUSE = the 660-B
rem ---- MEI+ZUM one-contribution fold; MCD1968T 176 B; MA18B2T 182 B;
rem ---- PSDT 157 B; MAAT 271 B (BYTE SEGDEF); POPFST 340 B; FS1C99T 170 B
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GA04C4T.ASM, D:\SKEL27\OBJ\GA04C4T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GA04C4T.OBJ echo FAIL ASM-GA04C4T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GD0E90T.ASM, D:\SKEL27\OBJ\GD0E90T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GD0E90T.OBJ echo FAIL ASM-GD0E90T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MEIFUSE.ASM, D:\SKEL27\OBJ\MEIFUSE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MEIFUSE.OBJ echo FAIL ASM-MEIFUSE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MCD1968T.ASM, D:\SKEL27\OBJ\MCD1968T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MCD1968T.OBJ echo FAIL ASM-MCD1968T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MA18B2T.ASM, D:\SKEL27\OBJ\MA18B2T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MA18B2T.OBJ echo FAIL ASM-MA18B2T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\PSDT.ASM, D:\SKEL27\OBJ\PSDT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\PSDT.OBJ echo FAIL ASM-PSDT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\MAAT.ASM, D:\SKEL27\OBJ\MAAT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\MAAT.OBJ echo FAIL ASM-MAAT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\POPFST.ASM, D:\SKEL27\OBJ\POPFST.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\POPFST.OBJ echo FAIL ASM-POPFST >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\FS1C99T.ASM, D:\SKEL27\OBJ\FS1C99T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\FS1C99T.OBJ echo FAIL ASM-FS1C99T >> D:\SKEL27.LOG
rem ---- the G1-closure cells (g1-plus5 2026-10-22): PSC1594T 120 B
rem ---- (the callee-law fix + four shift-hidden classes); SC1D7BT 45 B +
rem ---- GF1DA8T 35 B (BYTE SEGDEFs — the unpadded odd tail seams; the
rem ---- six same-seg far-call literal parks ride them + GA04C4T/MEIFUSE)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\PSC1594T.ASM, D:\SKEL27\OBJ\PSC1594T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\PSC1594T.OBJ echo FAIL ASM-PSC1594T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SC1D7BT.ASM, D:\SKEL27\OBJ\SC1D7BT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SC1D7BT.OBJ echo FAIL ASM-SC1D7BT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\GF1DA8T.ASM, D:\SKEL27\OBJ\GF1DA8T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\GF1DA8T.OBJ echo FAIL ASM-GF1DA8T >> D:\SKEL27.LOG
rem ---- the DGROUP lane opens (dgroup-steps 2026-10-22, spec §8 steps
rem ---- 1-2): DG2C90T 105 B + DG3D28T 258 B + DG3E2AT 8 B — the first
rem ---- authored blocks past the C0D head (grafted right after C0D.OBJ
rem ---- in S27CUT-A.RSP per the RSP order law)
rem ---- DGROUP steps 3-4 (dgroup-wall1 2026-10-22): wall-1 block 4 +
rem ---- zeros-A, six carriers tiling [0x87,0x24f9) 9,329 B exactly;
rem ---- DG0EB9T + DG23F7T are BYTE SEGDEFs (the odd-start law)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG088T.ASM, D:\SKEL27\OBJ\DG088T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG088T.OBJ echo FAIL ASM-DG088T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG0620T.ASM, D:\SKEL27\OBJ\DG0620T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG0620T.OBJ echo FAIL ASM-DG0620T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG0EB9T.ASM, D:\SKEL27\OBJ\DG0EB9T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG0EB9T.OBJ echo FAIL ASM-DG0EB9T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG127CT.ASM, D:\SKEL27\OBJ\DG127CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG127CT.OBJ echo FAIL ASM-DG127CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG1BB6T.ASM, D:\SKEL27\OBJ\DG1BB6T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG1BB6T.OBJ echo FAIL ASM-DG1BB6T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG23F7T.ASM, D:\SKEL27\OBJ\DG23F7T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG23F7T.OBJ echo FAIL ASM-DG23F7T >> D:\SKEL27.LOG
rem ---- DGROUP wall-2a (dgroup-wall2a 2026-10-22): DG24F9T 1,943 B, ONE
rem ---- carrier (no zero seam >= 8 B), BYTE SEGDEF (odd start 0x24f9)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG24F9T.ASM, D:\SKEL27\OBJ\DG24F9T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG24F9T.OBJ echo FAIL ASM-DG24F9T >> D:\SKEL27.LOG
rem ---- DGROUP wall-2b (dgroup-wall2b 2026-10-22): six carriers tiling
rem ---- [0x2cf9,0x3d28) 4,143 B; BYTE SEGDEFs at odd starts (2cf9/2dfb/
rem ---- 38cb/3ccd), WORD at even (3660/3674); DG3D28T returns to 0x3d28
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG2CF9T.ASM, D:\SKEL27\OBJ\DG2CF9T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG2CF9T.OBJ echo FAIL ASM-DG2CF9T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG2DFBT.ASM, D:\SKEL27\OBJ\DG2DFBT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG2DFBT.OBJ echo FAIL ASM-DG2DFBT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3660T.ASM, D:\SKEL27\OBJ\DG3660T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3660T.OBJ echo FAIL ASM-DG3660T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3674T.ASM, D:\SKEL27\OBJ\DG3674T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3674T.OBJ echo FAIL ASM-DG3674T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG38CBT.ASM, D:\SKEL27\OBJ\DG38CBT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG38CBT.OBJ echo FAIL ASM-DG38CBT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3CCDT.ASM, D:\SKEL27\OBJ\DG3CCDT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3CCDT.OBJ echo FAIL ASM-DG3CCDT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG2C90T.ASM, D:\SKEL27\OBJ\DG2C90T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG2C90T.OBJ echo FAIL ASM-DG2C90T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3D28T.ASM, D:\SKEL27\OBJ\DG3D28T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3D28T.OBJ echo FAIL ASM-DG3D28T >> D:\SKEL27.LOG
rem ---- 002-r1 (2026-10-23, manifest 001-s1-fpconv sec.D): the DG3D28T
rem ---- RE-CUT (shrink to 68 B, [0x3d28,0x3d6c)) + the DG3E20T mint
rem ---- ([0x3e20,0x3e2a), publishes __huge_dble) - the lane-3 members'
rem ---- 180 B of DGROUP data lands between them via the four D-half
rem ---- OBJs in S27CUT-A.RSP (the two DGROUP edits compose at one boot)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3E20T.ASM, D:\SKEL27\OBJ\DG3E20T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3E20T.OBJ echo FAIL ASM-DG3E20T >> D:\SKEL27.LOG
rem ---- (ASM-DG3D6CT retired 001-r1: the S1FPSCND member now carries the
rem ---- target-true data half + binding publics in-module; DG3D6CT.ASM deleted)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3E2AT.ASM, D:\SKEL27\OBJ\DG3E2AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3E2AT.OBJ echo FAIL ASM-DG3E2AT >> D:\SKEL27.LOG
rem ---- DGROUP rtl-3 G1 graft (dgroup-rtl3 2026-10-22, sec G1): the
rem ---- four carrier cells after DG3E2AT + FD07BA's 8 B (RSP order:
rem ---- DG3E3AT lands 0x3e3a); H_CHKSTK moves to after DG3F76T (its
rem ---- interim slot, parks 0x4014) - +474 -> DGROUP 17,902/0x45ee
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3E3AT.ASM, D:\SKEL27\OBJ\DG3E3AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3E3AT.OBJ echo FAIL ASM-DG3E3AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3F48T.ASM, D:\SKEL27\OBJ\DG3F48T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3F48T.OBJ echo FAIL ASM-DG3F48T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3F5AT.ASM, D:\SKEL27\OBJ\DG3F5AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3F5AT.OBJ echo FAIL ASM-DG3F5AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG3F76T.ASM, D:\SKEL27\OBJ\DG3F76T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG3F76T.OBJ echo FAIL ASM-DG3F76T >> D:\SKEL27.LOG
rem ---- M4 chkstk swap (g1-chain 2026-10-22): the RTL8 H_CHKSTK.ASM real
rem ---- body (HCHK27G.ASM, the C0DG twin law) — cwd=D:\SKEL27\INC so
rem ---- RULES.ASI resolves to the staged RTL8 COMMON16 set
cd D:\SKEL27\INC
C:\BORLAND\BIN\TASM.EXE @D:\SKEL27\HCHK27G.RSP >> D:\SKEL27.LOG
cd D:\
if not exist D:\SKEL27\OBJ\H_CHKSTK.OBJ echo FAIL ASM-HCHK27G >> D:\SKEL27.LOG
rem ---- the rtl8 member recompiles (rtl8-corridors 2026-10-22, G2-G6):
rem ---- six CWL data members from BCRTL8/SOURCE (staged to SRC by
rem ---- STAGECUT.SH; ioerror.cas stages as IOERROR.C - it is C with
rem ---- #pragma inline, so BCC drives TASM for it). Every RSP carries
rem ---- -D_NFILE_=50 and resolves INC/_NFILE.H first (the stock 6.5
rem ---- header hard-defines 20); NO _RTLDLL anywhere (ioerror keeps
rem ---- _doserrno). G8 (2026-10-23) lands the three parked members:
rem ---- SUBALLOC.RSP adds -U__DLL__ (its body is #if !defined(__DLL__)).
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\FILES.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\FILES.OBJ echo FAIL CC-FILES >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\FILES2.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\FILES2.OBJ echo FAIL CC-FILES2 >> D:\SKEL27.LOG
rem ---- Q5 TRANCHE A (002-m16-q5-vacate): IOERROR.OBJ + PERROR.OBJ
rem ---- RETIRE - XIOERR27.ASM (91 B _DATA, fixupless, publics
rem ---- __doserrno/__dosErrorToSV, EXTDEFs _errno/__sys_nerr kept) and
rem ---- XPERR27.ASM (720 B _DATA @DGROUP 0x45aa, publics
rem ---- __sys_errlist/__sys_nerr, EXTDEFs __streams/_fputs/_errno kept)
rem ---- are the DGROUP-side twins; SEG53C sides dropped (zero live
rem ---- demand, readout 002 D2). IOERROR.RSP/PERROR.RSP stay as the
rem ---- derivation records. TASM /ml /t.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XIOERR27.ASM, D:\SKEL27\OBJ\XIOERR27.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XIOERR27.OBJ echo FAIL ASM-XIOERR27 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XPERR27.ASM, D:\SKEL27\OBJ\XPERR27.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XPERR27.OBJ echo FAIL ASM-XPERR27 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\WCFNCPTR.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\WCFNCPTR.OBJ echo FAIL CC-WCFNCPTR >> D:\SKEL27.LOG
rem ---- Q3 TWIN (002-o53-resid, org 20261024-1600): SETARGV0.OBJ RETIRES
rem ---- - XSAV027.ASM is the byte-exact TASM twin (110 B SEG53C + 31 B
rem ---- _DATA + 6+6 B _INIT_/_EXIT_), with the two iso deltas: the SE
rem ---- entries re-target @Op1_4ae8/@Op1_4a7b (iso 1:0x4ae8 / 1:0x4a7b)
rem ---- so ord-57's 0x4ede/0x4f02 rows leave the vendor self-fixup form.
rem ---- SETARGV0.RSP stays as the derivation record.
rem ---- Q5 TRANCHE A (002-m16-q5-vacate): the XSAV027 SEG53C side
rem ---- retires in place (it carried no publics; zero demand); the
rem ---- _DATA/_INIT_/_EXIT_ sides and the EXTDEF set are untouched.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XSAV027.ASM, D:\SKEL27\OBJ\XSAV027.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XSAV027.OBJ echo FAIL ASM-XSAV027 >> D:\SKEL27.LOG
rem ---- 001-ord1-parity (org 20261023-2028): ATEXIT.RSP RETIRES - the
rem ---- enumerated ATEXIT swap: the 55-B rtl8 recompile is replaced by
rem ---- the 50-B CWL atexit member (staged S1HEAP\ATEXIT.OBJ, byte-exact
rem ---- THEADR..MODEND extract), LINKED IN-BAND at S27CUT-A.RSP lane-10
rem ---- slot [0x48b8,0x48ea) (its _TEXT must not append past 0x6005).
rem ---- The member's _DATA 1 B (__atexitcnt head) is byte-equal to the
rem ---- recompile's - the corridor stays raw-0. The six corridor code
rem ---- RSPs above now carry -zCSEG53C (the SEG53C vacate idiom): the
rem ---- members' DGROUP/corridor bytes are untouched, their code parks
rem ---- in the SEG53C placeholder instead of appending past 0x6005 -
rem ---- with the 11 EXT27AM pull-root mints, the 17 standing CWL tail
rem ---- pulls never fire: ord-1 = 24,581 EXACT.
rem ---- Q5 TRANCHE A (002-m16-q5-vacate): SUBALLOC.OBJ + PUTC.OBJ
rem ---- RETIRE - XSUBAL27.ASM (6 B _BSS, public _SubAllocClientData,
rem ---- no EXTDEFs) and XPUTC027.ASM (1 B _DATA @DGROUP 0x487a + 1 B
rem ---- _BSS, no DGROUP publics, the 7 vendor EXTDEFs kept) are the
rem ---- DGROUP-side twins; SEG53C sides dropped (zero live demand,
rem ---- readout 002 D2). SUBALLOC.RSP/PUTC.RSP stay as derivation
rem ---- records. TASM /ml /t.
rem ---- Q3 TWIN (002-o53-resid, org 20261024-1600): EXIT.OBJ RETIRES -
rem ---- XEXIT27.ASM is the byte-exact TASM twin (211 B SEG53C + 14 B
rem ---- _DATA), with the iso delta: the _DATA trio re-targets
rem ---- @Op1_48ea (iso 1:0x48ea x3) so ord-57's 0x4a6e/72/76 rows leave
rem ---- the vendor self-fixup form. EXIT.OBJ was __CG_QUIET's only
rem ---- EXTDEF: the twin keeps the call, so the standing undefined set
rem ---- holds. EXIT.RSP stays as the derivation record.
rem ---- Q5 TRANCHE A (002-m16-q5-vacate): the XEXIT27 SEG53C side
rem ---- retires in place (_exit/__exit/__c_exit zero demand); the
rem ---- _DATA side and the full EXTDEF set (incl. __CG_QUIET) stay -
rem ---- the standing undefined set {__CG_QUIET} is census-locked.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XEXIT27.ASM, D:\SKEL27\OBJ\XEXIT27.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XEXIT27.OBJ echo FAIL ASM-XEXIT27 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XSUBAL27.ASM, D:\SKEL27\OBJ\XSUBAL27.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XSUBAL27.OBJ echo FAIL ASM-XSUBAL27 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XPUTC027.ASM, D:\SKEL27\OBJ\XPUTC027.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XPUTC027.OBJ echo FAIL ASM-XPUTC027 >> D:\SKEL27.LOG
rem ---- the rtl8 corridor carriers (rtl-3 sec.4 cells + the DG4462T
rem ---- seam + the G8 re-cuts/class cells + the DG487CT seam): TASM /ml /t.
rem ---- All 27 compile every boot (OBJ truth for corridor_gate.py);
rem ---- the S27CUT-A.RSP slots follow the doc sec.6 order with the two
rem ---- wide fillers DG41A4T/DG4426T and the seven G8/G8-r1 retirees
rem ---- (DG4A6ET, DG4A32T, DG4A7AT, DG4E8CT, DG4EB8T, DG4F0CT, DG487AT)
rem ---- RETIRED FROM THE LINK (their spans are absorbed by the members
rem ---- and the re-cut/class cells; they stay here as gate artifacts -
rem ---- the DG41A4T law)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG41A4T.ASM, D:\SKEL27\OBJ\DG41A4T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG41A4T.OBJ echo FAIL ASM-DG41A4T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4426T.ASM, D:\SKEL27\OBJ\DG4426T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4426T.OBJ echo FAIL ASM-DG4426T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4462T.ASM, D:\SKEL27\OBJ\DG4462T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4462T.OBJ echo FAIL ASM-DG4462T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG487AT.ASM, D:\SKEL27\OBJ\DG487AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG487AT.OBJ echo FAIL ASM-DG487AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG487CT.ASM, D:\SKEL27\OBJ\DG487CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG487CT.OBJ echo FAIL ASM-DG487CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG44C2T.ASM, D:\SKEL27\OBJ\DG44C2T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG44C2T.OBJ echo FAIL ASM-DG44C2T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4888T.ASM, D:\SKEL27\OBJ\DG4888T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4888T.OBJ echo FAIL ASM-DG4888T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4945T.ASM, D:\SKEL27\OBJ\DG4945T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4945T.OBJ echo FAIL ASM-DG4945T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG49FET.ASM, D:\SKEL27\OBJ\DG49FET.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG49FET.OBJ echo FAIL ASM-DG49FET >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A32T.ASM, D:\SKEL27\OBJ\DG4A32T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A32T.OBJ echo FAIL ASM-DG4A32T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A6ET.ASM, D:\SKEL27\OBJ\DG4A6ET.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A6ET.OBJ echo FAIL ASM-DG4A6ET >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A7AT.ASM, D:\SKEL27\OBJ\DG4A7AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A7AT.OBJ echo FAIL ASM-DG4A7AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4ABCT.ASM, D:\SKEL27\OBJ\DG4ABCT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4ABCT.OBJ echo FAIL ASM-DG4ABCT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4C9AT.ASM, D:\SKEL27\OBJ\DG4C9AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4C9AT.OBJ echo FAIL ASM-DG4C9AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4E5DT.ASM, D:\SKEL27\OBJ\DG4E5DT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4E5DT.OBJ echo FAIL ASM-DG4E5DT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4E84T.ASM, D:\SKEL27\OBJ\DG4E84T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4E84T.OBJ echo FAIL ASM-DG4E84T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4E8CT.ASM, D:\SKEL27\OBJ\DG4E8CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4E8CT.OBJ echo FAIL ASM-DG4E8CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4EB8T.ASM, D:\SKEL27\OBJ\DG4EB8T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4EB8T.OBJ echo FAIL ASM-DG4EB8T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4F0CT.ASM, D:\SKEL27\OBJ\DG4F0CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4F0CT.OBJ echo FAIL ASM-DG4F0CT >> D:\SKEL27.LOG
rem ---- the G8 re-cuts + class cells (rtl8-corridors 2026-10-23): the
rem ---- DG4A32CT/DG4A7CT/DG4E8C4T seams leave the member-owned 2/2/4-B
rem ---- tails to ATEXIT/EXIT/C0D-FPSEG; DG4EB8AT/BT + DG4F06XT carry the
rem ---- INITDATA/EXITDATA SE zone; DG4F0CBT closes the BSS block.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A32CT.ASM, D:\SKEL27\OBJ\DG4A32CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A32CT.OBJ echo FAIL ASM-DG4A32CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A7CT.ASM, D:\SKEL27\OBJ\DG4A7CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A7CT.OBJ echo FAIL ASM-DG4A7CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4E8C4T.ASM, D:\SKEL27\OBJ\DG4E8C4T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4E8C4T.OBJ echo FAIL ASM-DG4E8C4T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4EB8AT.ASM, D:\SKEL27\OBJ\DG4EB8AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4EB8AT.OBJ echo FAIL ASM-DG4EB8AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4EB8BT.ASM, D:\SKEL27\OBJ\DG4EB8BT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4EB8BT.OBJ echo FAIL ASM-DG4EB8BT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4F06XT.ASM, D:\SKEL27\OBJ\DG4F06XT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4F06XT.OBJ echo FAIL ASM-DG4F06XT >> D:\SKEL27.LOG
rem ---- 020 seg-57 SURGERY carriers (Surg57B16, readout 020): the zone
rem ---- re-carriers (P1..P4/Q1..Q5/R + XSAV027T). DG4EB8AT/BT/F06XT above
rem ---- stop being LINK-referenced (S27CUT-A.RSP graft) but keep compiling
rem ---- as gate artifacts (the DG41A4T law). order57_stamp.py restamps
rem ---- S57P1/XEXIT27/DG4C9AT desc runs host-side between the phases.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57P1.ASM, D:\SKEL27\OBJ\S57P1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57P1.OBJ echo FAIL ASM-S57P1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57P2.ASM, D:\SKEL27\OBJ\S57P2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57P2.OBJ echo FAIL ASM-S57P2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57P3.ASM, D:\SKEL27\OBJ\S57P3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57P3.OBJ echo FAIL ASM-S57P3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57P4.ASM, D:\SKEL27\OBJ\S57P4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57P4.OBJ echo FAIL ASM-S57P4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57Q1.ASM, D:\SKEL27\OBJ\S57Q1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57Q1.OBJ echo FAIL ASM-S57Q1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57Q2.ASM, D:\SKEL27\OBJ\S57Q2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57Q2.OBJ echo FAIL ASM-S57Q2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57Q3.ASM, D:\SKEL27\OBJ\S57Q3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57Q3.OBJ echo FAIL ASM-S57Q3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57Q4.ASM, D:\SKEL27\OBJ\S57Q4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57Q4.OBJ echo FAIL ASM-S57Q4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57Q5.ASM, D:\SKEL27\OBJ\S57Q5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57Q5.OBJ echo FAIL ASM-S57Q5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S57R.ASM, D:\SKEL27\OBJ\S57R.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S57R.OBJ echo FAIL ASM-S57R >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\XSAV027T.ASM, D:\SKEL27\OBJ\XSAV027T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\XSAV027T.OBJ echo FAIL ASM-XSAV027T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4F0CBT.ASM, D:\SKEL27\OBJ\DG4F0CBT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4F0CBT.OBJ echo FAIL ASM-DG4F0CBT >> D:\SKEL27.LOG
rem ---- 001-ord1-parity (org 20261023-2028): DG4A14T = the H_CHKSTK
rem ---- DROP (the lane-10 composition decision): the chkstk _TEXT was a
rem ---- duplicate (the target's chkstk lives inside S1HEAPA's bytes at
rem ---- 0x4103 with the 1-B skew absorbed there) and appended past the
rem ---- tiled 0x6005; its DGROUP 30-B string is corridor-critical -
rem ---- this verbatim cell replaces the OBJ at the same RSP slot (link
rem ---- B keeps H_CHKSTK.OBJ; HCHK27G.ASM untouched). F_CHKSTK@ (the
rem ---- 36 cell demands) mints in EXT27AM.ASM.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A14T.ASM, D:\SKEL27\OBJ\DG4A14T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A14T.OBJ echo FAIL ASM-DG4A14T >> D:\SKEL27.LOG
rem ---- the corridor-fix wiring (ticket 001-corridor-fix, org
rem ---- 20261023-2124): the vendor ATEXIT member re-homes - code ->
rem ---- T48B8AT (verbatim [0x48b8,0x48ea) band cell, no fixups),
rem ---- _DATA 2-B __atexitcnt -> DG4A6CT [0x4a6c,0x4a6e), BSS 128-B
rem ---- __atexittbl -> DG4F0ET [0x4f0e,0x4f8e) - one module cannot sit
rem ---- in both places (the DGROUP +2 zeros @0x8a heal). EXIT.OBJ's
rem ---- EXTDEFs __atexitcnt/__atexittbl keep pull-free via the new
rem ---- publics. (The ord-1 +1 heals in C0DG.ASM: _TEXT segment BYTE.)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T48B8AT.ASM, D:\SKEL27\OBJ\T48B8AT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T48B8AT.OBJ echo FAIL ASM-T48B8AT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4A6CT.ASM, D:\SKEL27\OBJ\DG4A6CT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4A6CT.OBJ echo FAIL ASM-DG4A6CT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG4F0ET.ASM, D:\SKEL27\OBJ\DG4F0ET.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG4F0ET.OBJ echo FAIL ASM-DG4F0ET >> D:\SKEL27.LOG
rem ---- the seg-2 wiring (ticket 002-wire-compose, org 20261023-2124):
rem ---- 12 DB-verbatim cells = the whole 7,799-B SEG02C physical (gid
rem ---- 0x1008), RSP target-offset order immediately before SEG27A.OBJ;
rem ---- SEG02C's stub byte retires in SEG27A.ASM (the SEG24C law) and
rem ---- S2TAIL carries the PUBLICDLL _SCRIPTMAIN flip (the movable EP
rem ---- seg2:0x1e00, the corrected R4 - the DEF fallback stays unused)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2HEAD.ASM, D:\SKEL27\OBJ\S2HEAD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2HEAD.OBJ echo FAIL ASM-S2HEAD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2OPMVE.ASM, D:\SKEL27\OBJ\S2OPMVE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2OPMVE.OBJ echo FAIL ASM-S2OPMVE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2APIC.ASM, D:\SKEL27\OBJ\S2APIC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2APIC.OBJ echo FAIL ASM-S2APIC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2APDSP.ASM, D:\SKEL27\OBJ\S2APDSP.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2APDSP.OBJ echo FAIL ASM-S2APDSP >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2MVR82.ASM, D:\SKEL27\OBJ\S2MVR82.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2MVR82.OBJ echo FAIL ASM-S2MVR82 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2ENGRT.ASM, D:\SKEL27\OBJ\S2ENGRT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2ENGRT.OBJ echo FAIL ASM-S2ENGRT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2APPLY.ASM, D:\SKEL27\OBJ\S2APPLY.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2APPLY.OBJ echo FAIL ASM-S2APPLY >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2API58.ASM, D:\SKEL27\OBJ\S2API58.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2API58.OBJ echo FAIL ASM-S2API58 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2AP88C.ASM, D:\SKEL27\OBJ\S2AP88C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2AP88C.OBJ echo FAIL ASM-S2AP88C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2FONT.ASM, D:\SKEL27\OBJ\S2FONT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2FONT.OBJ echo FAIL ASM-S2FONT >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2RELAY.ASM, D:\SKEL27\OBJ\S2RELAY.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2RELAY.OBJ echo FAIL ASM-S2RELAY >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\S2TAIL.ASM, D:\SKEL27\OBJ\S2TAIL.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\S2TAIL.OBJ echo FAIL ASM-S2TAIL >> D:\SKEL27.LOG
rem ---- wave-W1A landing (w1a-manifest, ticket 003-wave-w1a, wired by
rem ---- 002-w1-compose, org 20261023-2235): the five DB-verbatim
rem ---- SEG03C/SEG05C/SEG22C/SEG36C/SEG43C single-cell segments (ord
rem ---- order 3/5/22/36/43; RSP slot: S27CUT-A.RSP immediately after
rem ---- SEG27B.OBJ, LINK A ONLY - B keeps its pre-W1 evidence state).
rem ---- The SEG03C/SEG05C/SEG22C stub bytes retire in SEG27A.ASM and
rem ---- SEG36C/SEG43C in SEG27B.ASM in the same landing (cushion-byte
rem ---- law); EXT27AV's 13 @Op5_* inert mints retire the same round
rem ---- (O5_0000 re-PUBLICs all 13 at their true offsets).
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O3_0000.ASM, D:\SKEL27\OBJ\O3_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O3_0000.OBJ echo FAIL ASM-O3_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O5_0000.ASM, D:\SKEL27\OBJ\O5_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O5_0000.OBJ echo FAIL ASM-O5_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O22_0000.ASM, D:\SKEL27\OBJ\O22_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O22_0000.OBJ echo FAIL ASM-O22_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O36_0000.ASM, D:\SKEL27\OBJ\O36_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O36_0000.OBJ echo FAIL ASM-O36_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O43_0000.ASM, D:\SKEL27\OBJ\O43_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O43_0000.OBJ echo FAIL ASM-O43_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG27A.ASM, D:\SKEL27\OBJ\SEG27A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG27A.OBJ echo FAIL ASM-SEG27A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG27AO.ASM, D:\SKEL27\OBJ\SEG27AO.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG27AO.OBJ echo FAIL ASM-SEG27AO >> D:\SKEL27.LOG
rem (ASM-SEG26PAD retired — the EC1354-straddle ruling (b), org
rem 20261022-1613: EC1354L covers the slice exactly; the app-band pad
rem exception dies with the ruling — no pad slot remains in ord-26)
rem ---- the ord-26 ladder cells (ladder-ord26 wiring, ticket 002 org
rem ---- 20261022-1217): H26HEAD = the TD-head cluster [0x10c0,0x1138)
rem ---- 120 B; CASTTU = TU-EG fn18+fn25 [0x19c1,0x1f8b) 1482 B - both
rem ---- declare SEG26C WORD PUBLIC 'CODE' and merge into EC1354's
rem ---- -zCSEG26C physical (link slot: S27CUT-A/B.RSP). The EXT27.CPP
rem ---- @CastCount$qv stub retired in the same window (duplicate-public
rem ---- law); the 5 scaffold providers stand in EXT27.CPP
rem ---- (ScanFields/DynListFetch/ObjDrop/IsAlpha/IsDigit)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\H26HEAD.ASM, D:\SKEL27\OBJ\H26HEAD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\H26HEAD.OBJ echo FAIL ASM-H26HEAD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\CASTTU.ASM, D:\SKEL27\OBJ\CASTTU.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\CASTTU.OBJ echo FAIL ASM-CASTTU >> D:\SKEL27.LOG
rem ---- the ord-26 batch-2 cells (ladder-ord26-session13 wiring, ticket
rem ---- 004 org 20261022-1320): TRIO26 = the unit-1 trio TU [0x0000,
rem ---- 0x25c) 604 B (the GA48T byte-twin, SEG26C head); TUEB26 = TU-EB
rem ---- fn@0x25c + fn09 1628 B (disjoint target spans, one module);
rem ---- TU1137 = the ZUM27-seam TU [0x1138,0x11f6) 190 B. CASTTU's
rem ---- fnB/fnC publics landed (wiring step 0b: ThingRefAdd/
rem ---- ThingStrCopy); the 8 TUEB26 binding names + 4 live-name
rem ---- drift overloads stand in EXT27.CPP
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TRIO26.ASM, D:\SKEL27\OBJ\TRIO26.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TRIO26.OBJ echo FAIL ASM-TRIO26 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TUEB26A.ASM, D:\SKEL27\OBJ\TUEB26A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TUEB26A.OBJ echo FAIL ASM-TUEB26A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TUEB26B.ASM, D:\SKEL27\OBJ\TUEB26B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TUEB26B.OBJ echo FAIL ASM-TUEB26B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TU1137.ASM, D:\SKEL27\OBJ\TU1137.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TU1137.OBJ echo FAIL ASM-TU1137 >> D:\SKEL27.LOG
rem ---- the ord-26 batch-3 cells (ord26-gaps wiring, ticket 001 org
rem ---- 20261022-1540): T349A64 = the mid-fns span [0x0349,0x0a64)
rem ---- 1819 B; TU11F6 = the sel-site TU [0x11f6,0x1354) 350 B. The 18
rem ---- binding demands stand in EXT27.CPP (+1: @ScenePair6$qnvt1t2t3
rem ---- is BCC-mangle-impossible, the EXT27A.ASM literal class).
rem ---- (T349A64's A-ONLY disposition retired session 17: its
rem ---- @CastNew$qululul demand now binds EC1354L's public in-cell
rem ---- - the cell rides BOTH links)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T349A64.ASM, D:\SKEL27\OBJ\T349A64.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T349A64.OBJ echo FAIL ASM-T349A64 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TU11F6.ASM, D:\SKEL27\OBJ\TU11F6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TU11F6.OBJ echo FAIL ASM-TU11F6 >> D:\SKEL27.LOG
rem ---- the ord-26 ruling-(b) cells (ticket 001, org 20261022-1613):
rem ---- EC1354L = the reladder [0x1354,0x16be) 874 B (retires
rem ---- EC1354.OBJ + SEG26PAD; publishes @CastNew/@CastFree/@CastDup
rem ---- - T349A64's @CastNew demand binds it in-cell, so T349A64 rides
rem ---- BOTH links now); TU1724 re-sliced to its TU-true span
rem ---- [0x16be,0x19c1) 771 B; DGFD3T = the EH class-descriptor
rem ---- [0x0fd3,0x10c0) 237 B; DG1F8BT = the -Vs far-vtable + thunk
rem ---- [0x1f8b,0x1fff) 116 B - SEG26C lands 8,191 EXACT physical,
rem ---- zero pad
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\EC1354L.ASM, D:\SKEL27\OBJ\EC1354L.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\EC1354L.OBJ echo FAIL ASM-EC1354L >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TU1724.ASM, D:\SKEL27\OBJ\TU1724.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TU1724.OBJ echo FAIL ASM-TU1724 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DGFD3T.ASM, D:\SKEL27\OBJ\DGFD3T.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DGFD3T.OBJ echo FAIL ASM-DGFD3T >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DG1F8BT.ASM, D:\SKEL27\OBJ\DG1F8BT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DG1F8BT.OBJ echo FAIL ASM-DG1F8BT >> D:\SKEL27.LOG
rem ---- the twin-wiring cells (ticket 001, org 20261022-1753): ord-56 =
rem ---- T0000E8 + T00E8A2D + TA2DE8 (BYTE SEGDEF, the odd-start law) +
rem ---- TAE8C38 (raw-DB tail; SEG56C 3,128 EXACT once the SEG27B stub
rem ---- byte retires); ord-50 = T50TRIO (SEG50C head) + T4421D4 (tail;
rem ---- its @O37_1e0f$qnvt1ust1/@O4_177a$qnvt1ust1 demands now resolve
rem ---- in EXT27A.ASM) -> SEG50C 5,779 with the farm
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0000E8.ASM, D:\SKEL27\OBJ\T0000E8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0000E8.OBJ echo FAIL ASM-T0000E8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T00E8A2D.ASM, D:\SKEL27\OBJ\T00E8A2D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T00E8A2D.OBJ echo FAIL ASM-T00E8A2D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TA2DE8.ASM, D:\SKEL27\OBJ\TA2DE8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TA2DE8.OBJ echo FAIL ASM-TA2DE8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TAE8C38.ASM, D:\SKEL27\OBJ\TAE8C38.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TAE8C38.OBJ echo FAIL ASM-TAE8C38 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T50TRIO.ASM, D:\SKEL27\OBJ\T50TRIO.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T50TRIO.OBJ echo FAIL ASM-T50TRIO >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T4421D4.ASM, D:\SKEL27\OBJ\T4421D4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T4421D4.OBJ echo FAIL ASM-T4421D4 >> D:\SKEL27.LOG
rem ---- the ord-39 megawire (ticket 006, org 20261022-1903): 16 DB-
rem ---- verbatim cells, the whole 1,964-B segment, RSP target-offset
rem ---- order (doc sec 4.2); five BYTE SEGDEFs carry the odd starts
rem ---- (19d/1d9/307/6cd/703); SEG39C anchor stub retires in SEG27B.ASM
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T000048.ASM, D:\SKEL27\OBJ\T000048.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T000048.OBJ echo FAIL ASM-T000048 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0480DE.ASM, D:\SKEL27\OBJ\T0480DE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0480DE.OBJ echo FAIL ASM-T0480DE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0DE11A.ASM, D:\SKEL27\OBJ\T0DE11A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0DE11A.OBJ echo FAIL ASM-T0DE11A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T11A19D.ASM, D:\SKEL27\OBJ\T11A19D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T11A19D.OBJ echo FAIL ASM-T11A19D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T19D1D9.ASM, D:\SKEL27\OBJ\T19D1D9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T19D1D9.OBJ echo FAIL ASM-T19D1D9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T1D925C.ASM, D:\SKEL27\OBJ\T1D925C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T1D925C.OBJ echo FAIL ASM-T1D925C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T25C294.ASM, D:\SKEL27\OBJ\T25C294.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T25C294.OBJ echo FAIL ASM-T25C294 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T294307.ASM, D:\SKEL27\OBJ\T294307.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T294307.OBJ echo FAIL ASM-T294307 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T307360.ASM, D:\SKEL27\OBJ\T307360.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T307360.OBJ echo FAIL ASM-T307360 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T360454.ASM, D:\SKEL27\OBJ\T360454.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T360454.OBJ echo FAIL ASM-T360454 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T454576.ASM, D:\SKEL27\OBJ\T454576.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T454576.OBJ echo FAIL ASM-T454576 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T5765A8.ASM, D:\SKEL27\OBJ\T5765A8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T5765A8.OBJ echo FAIL ASM-T5765A8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T5A86CD.ASM, D:\SKEL27\OBJ\T5A86CD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T5A86CD.OBJ echo FAIL ASM-T5A86CD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T6CD703.ASM, D:\SKEL27\OBJ\T6CD703.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T6CD703.OBJ echo FAIL ASM-T6CD703 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T703790.ASM, D:\SKEL27\OBJ\T703790.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T703790.OBJ echo FAIL ASM-T703790 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T7907AC.ASM, D:\SKEL27\OBJ\T7907AC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T7907AC.OBJ echo FAIL ASM-T7907AC >> D:\SKEL27.LOG
rem ---- the ord-48 landing (ticket 004-ord48, org 20261023-1902): 11
rem ---- DB-verbatim cells = the whole 7,666-B SEG48C physical (gid
rem ---- 0x1178), RSP target-offset order between T7907AC and T50TRIO
rem ---- (BOTH RSPs); SEG48C's stub SEGDEF stays as the merge anchor
rem ---- (the SEG27AO law) - its cushion byte retired in SEG27B.ASM.
rem ---- The O48F3N/O48TW9N BCC cutover is WIRED as of 002-wire-compose
rem ---- (org 20261023-2124): S27CUT-A.RSP swaps O48_025C -> O48F3N and
rem ---- O48_0624 -> O48TW9N (link B keeps the DB cells - the pre-cutover
rem ---- evidence twin); the two BCC lines sit after this block's guards.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_0000.ASM, D:\SKEL27\OBJ\O48_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_0000.OBJ echo FAIL ASM-O48_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_025C.ASM, D:\SKEL27\OBJ\O48_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_025C.OBJ echo FAIL ASM-O48_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_0308.ASM, D:\SKEL27\OBJ\O48_0308.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_0308.OBJ echo FAIL ASM-O48_0308 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_0624.ASM, D:\SKEL27\OBJ\O48_0624.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_0624.OBJ echo FAIL ASM-O48_0624 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_080E.ASM, D:\SKEL27\OBJ\O48_080E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_080E.OBJ echo FAIL ASM-O48_080E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_09C2.ASM, D:\SKEL27\OBJ\O48_09C2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_09C2.OBJ echo FAIL ASM-O48_09C2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_0D7C.ASM, D:\SKEL27\OBJ\O48_0D7C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_0D7C.OBJ echo FAIL ASM-O48_0D7C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_10FF.ASM, D:\SKEL27\OBJ\O48_10FF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_10FF.OBJ echo FAIL ASM-O48_10FF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_156C.ASM, D:\SKEL27\OBJ\O48_156C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_156C.OBJ echo FAIL ASM-O48_156C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_1A2E.ASM, D:\SKEL27\OBJ\O48_1A2E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_1A2E.OBJ echo FAIL ASM-O48_1A2E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O48_1C38.ASM, D:\SKEL27\OBJ\O48_1C38.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48_1C38.OBJ echo FAIL ASM-O48_1C38 >> D:\SKEL27.LOG
rem ---- the O48 compiled FP cutover (002-o48-cutover, org 20261023-2028):
rem ---- -f-compiled fn3/fn9 renditions; S27CUT-A.RSP swaps O48_025C ->
rem ---- O48F3N and O48_0624 -> O48TW9N (B keeps the DB cells); gates:
rem ---- PREDICTION MATCH + segs=1 per OBJ before the link.
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S48F3.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48F3N.OBJ echo FAIL CC-O48F3N >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S48TW9.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O48TW9N.OBJ echo FAIL CC-O48TW9N >> D:\SKEL27.LOG
rem ---- the seg-53 band-ladder TRANCHE-1 (ticket 009-m16-ladder, 014
rem ---- sec.4; wired 20261027-1100): six BCC TUs via the S27T3 RSPs
rem ---- (tuples = CMPW7T3{Z,A,B,C,D,E} verbatim - A/B/C -2, D/E/Z -3;
rem ---- the S48F3 precedent needs one BCC line per tuple, since a BCC
rem ---- response file is ONE merged command line - the per-TU -2/-3
rem ---- tuples cannot share an invocation). The CUT OBJs must
rem ---- md5-match .vm/work/CMPWIN7/OBJ (boot #5 baselines; include
rem ---- path is the only known drift axis - the TUs carry no
rem ---- #include).
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27T3Z.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53T32Z.OBJ echo FAIL CC-O53T32Z >> D:\SKEL27.LOG
rem ---- the BCC stems RETIRE - the w3c ord-53 cutover (20261028, boot
rem ---- #15): O53T32A-K + the 34 T33x stems + the O53T25A pilot all
rem ---- leave the link (census: zero surviving demand, readout 078);
rem ---- SEG53C renders from the ten O53_* cells. The seat TU row below
rem ---- STAYS (O53T25CZ = the seg-57 seat, S27T3Z2.RSP).
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27T3Z2.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53T25CZ.OBJ echo FAIL CC-O53T25CZ >> D:\SKEL27.LOG
rem ---- wave-W1B landing (ticket 004-wave-w1b wiring manifest, wired by
rem ---- 002-w1-compose, org 20261023-2235): the 20 DB-verbatim SEG16C
rem ---- (7)/SEG46C (6)/SEG54C (7) cells (target-offset order; RSP slot:
rem ---- S27CUT-A.RSP immediately after O48_1C38.OBJ, LINK A ONLY - the
rem ---- link-A-only law holds for BOTH W1 waves, so S27CUT-B.RSP and
rem ---- EXT27A.ASM keep their pre-W1 evidence state). The SEG16C stub
rem ---- byte retires in SEG27A.ASM, SEG46C/SEG54C in SEG27B.ASM, and
rem ---- the @Op54_0eeb/@Op54_0f2e inert scaffold trios retire from
rem ---- EXT27AV.ASM/EXT27AM.ASM in the same round (O54_0EA8 mints the
rem ---- real offset-pinned publics; duplicate-public fatal otherwise).
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_0000.ASM, D:\SKEL27\OBJ\O16_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_0000.OBJ echo FAIL ASM-O16_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_012B.ASM, D:\SKEL27\OBJ\O16_012B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_012B.OBJ echo FAIL ASM-O16_012B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_0339.ASM, D:\SKEL27\OBJ\O16_0339.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_0339.OBJ echo FAIL ASM-O16_0339 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_0552.ASM, D:\SKEL27\OBJ\O16_0552.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_0552.OBJ echo FAIL ASM-O16_0552 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_0698.ASM, D:\SKEL27\OBJ\O16_0698.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_0698.OBJ echo FAIL ASM-O16_0698 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_081B.ASM, D:\SKEL27\OBJ\O16_081B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_081B.OBJ echo FAIL ASM-O16_081B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O16_0ACC.ASM, D:\SKEL27\OBJ\O16_0ACC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O16_0ACC.OBJ echo FAIL ASM-O16_0ACC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O46_0000.ASM, D:\SKEL27\OBJ\O46_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O46_0000.OBJ echo FAIL ASM-O46_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O46_019D.ASM, D:\SKEL27\OBJ\O46_019D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O46_019D.OBJ echo FAIL ASM-O46_019D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O46_03B0.ASM, D:\SKEL27\OBJ\O46_03B0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O46_03B0.OBJ echo FAIL ASM-O46_03B0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O46_05D4.ASM, D:\SKEL27\OBJ\O46_05D4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O46_05D4.OBJ echo FAIL ASM-O46_05D4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O46_088C.ASM, D:\SKEL27\OBJ\O46_088C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O46_088C.OBJ echo FAIL ASM-O46_088C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O46_0AD9.ASM, D:\SKEL27\OBJ\O46_0AD9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O46_0AD9.OBJ echo FAIL ASM-O46_0AD9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_0000.ASM, D:\SKEL27\OBJ\O54_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_0000.OBJ echo FAIL ASM-O54_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_019D.ASM, D:\SKEL27\OBJ\O54_019D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_019D.OBJ echo FAIL ASM-O54_019D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_04E6.ASM, D:\SKEL27\OBJ\O54_04E6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_04E6.OBJ echo FAIL ASM-O54_04E6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_074D.ASM, D:\SKEL27\OBJ\O54_074D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_074D.OBJ echo FAIL ASM-O54_074D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_0A20.ASM, D:\SKEL27\OBJ\O54_0A20.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_0A20.OBJ echo FAIL ASM-O54_0A20 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_0CCF.ASM, D:\SKEL27\OBJ\O54_0CCF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_0CCF.OBJ echo FAIL ASM-O54_0CCF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O54_0EA8.ASM, D:\SKEL27\OBJ\O54_0EA8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O54_0EA8.OBJ echo FAIL ASM-O54_0EA8 >> D:\SKEL27.LOG
rem ---- wave-W2A (w2a-manifest, ticket 004-wave-w2a, wired by
rem ---- 001-compose31, org 20261023-2328): ords 10/41, 22 DB-verbatim
rem ---- cells, target-offset order, ALL-PARKED (zero emitted fixups;
rem ---- the two O10_14DF mints land as real PUBLICs - EXT27AM's inert
rem ---- trio rows retire the same round)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_0000.ASM, D:\SKEL27\OBJ\O10_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_0000.OBJ echo FAIL ASM-O10_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_011A.ASM, D:\SKEL27\OBJ\O10_011A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_011A.OBJ echo FAIL ASM-O10_011A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_025C.ASM, D:\SKEL27\OBJ\O10_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_025C.OBJ echo FAIL ASM-O10_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_0486.ASM, D:\SKEL27\OBJ\O10_0486.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_0486.OBJ echo FAIL ASM-O10_0486 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_078B.ASM, D:\SKEL27\OBJ\O10_078B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_078B.OBJ echo FAIL ASM-O10_078B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_0967.ASM, D:\SKEL27\OBJ\O10_0967.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_0967.OBJ echo FAIL ASM-O10_0967 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_0B9C.ASM, D:\SKEL27\OBJ\O10_0B9C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_0B9C.OBJ echo FAIL ASM-O10_0B9C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_0E4F.ASM, D:\SKEL27\OBJ\O10_0E4F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_0E4F.OBJ echo FAIL ASM-O10_0E4F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_115F.ASM, D:\SKEL27\OBJ\O10_115F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_115F.OBJ echo FAIL ASM-O10_115F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_1294.ASM, D:\SKEL27\OBJ\O10_1294.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_1294.OBJ echo FAIL ASM-O10_1294 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O10_14DF.ASM, D:\SKEL27\OBJ\O10_14DF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O10_14DF.OBJ echo FAIL ASM-O10_14DF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0000.ASM, D:\SKEL27\OBJ\O41_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0000.OBJ echo FAIL ASM-O41_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0106.ASM, D:\SKEL27\OBJ\O41_0106.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0106.OBJ echo FAIL ASM-O41_0106 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_02E8.ASM, D:\SKEL27\OBJ\O41_02E8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_02E8.OBJ echo FAIL ASM-O41_02E8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0522.ASM, D:\SKEL27\OBJ\O41_0522.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0522.OBJ echo FAIL ASM-O41_0522 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_070E.ASM, D:\SKEL27\OBJ\O41_070E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_070E.OBJ echo FAIL ASM-O41_070E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0921.ASM, D:\SKEL27\OBJ\O41_0921.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0921.OBJ echo FAIL ASM-O41_0921 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0AB5.ASM, D:\SKEL27\OBJ\O41_0AB5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0AB5.OBJ echo FAIL ASM-O41_0AB5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0D0A.ASM, D:\SKEL27\OBJ\O41_0D0A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0D0A.OBJ echo FAIL ASM-O41_0D0A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_0FFC.ASM, D:\SKEL27\OBJ\O41_0FFC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_0FFC.OBJ echo FAIL ASM-O41_0FFC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_124F.ASM, D:\SKEL27\OBJ\O41_124F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_124F.OBJ echo FAIL ASM-O41_124F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O41_140F.ASM, D:\SKEL27\OBJ\O41_140F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O41_140F.OBJ echo FAIL ASM-O41_140F >> D:\SKEL27.LOG
rem ---- wave-W2B (w2b-manifest, ticket 003-wave-w2b, wired by
rem ---- 001-converge32, org 20261024-0025): ords 23/25, 23 DB-verbatim
rem ---- cells, target-offset order, ALL-PARKED (zero emitted fixups;
rem ---- the three mints land as real PUBLICs - the EXT27AM/EXT27A/
rem ---- EXT27AV scaffold trios retire the same round)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_0000.ASM, D:\SKEL27\OBJ\O23_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_0000.OBJ echo FAIL ASM-O23_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_025C.ASM, D:\SKEL27\OBJ\O23_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_025C.OBJ echo FAIL ASM-O23_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_0442.ASM, D:\SKEL27\OBJ\O23_0442.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_0442.OBJ echo FAIL ASM-O23_0442 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_0711.ASM, D:\SKEL27\OBJ\O23_0711.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_0711.OBJ echo FAIL ASM-O23_0711 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_0903.ASM, D:\SKEL27\OBJ\O23_0903.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_0903.OBJ echo FAIL ASM-O23_0903 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_0B6C.ASM, D:\SKEL27\OBJ\O23_0B6C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_0B6C.OBJ echo FAIL ASM-O23_0B6C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_0EB0.ASM, D:\SKEL27\OBJ\O23_0EB0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_0EB0.OBJ echo FAIL ASM-O23_0EB0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_129C.ASM, D:\SKEL27\OBJ\O23_129C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_129C.OBJ echo FAIL ASM-O23_129C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_15E7.ASM, D:\SKEL27\OBJ\O23_15E7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_15E7.OBJ echo FAIL ASM-O23_15E7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O23_1825.ASM, D:\SKEL27\OBJ\O23_1825.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O23_1825.OBJ echo FAIL ASM-O23_1825 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_0000.ASM, D:\SKEL27\OBJ\O25_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_0000.OBJ echo FAIL ASM-O25_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_025C.ASM, D:\SKEL27\OBJ\O25_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_025C.OBJ echo FAIL ASM-O25_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_03CB.ASM, D:\SKEL27\OBJ\O25_03CB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_03CB.OBJ echo FAIL ASM-O25_03CB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_04B7.ASM, D:\SKEL27\OBJ\O25_04B7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_04B7.OBJ echo FAIL ASM-O25_04B7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_0667.ASM, D:\SKEL27\OBJ\O25_0667.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_0667.OBJ echo FAIL ASM-O25_0667 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_09F3.ASM, D:\SKEL27\OBJ\O25_09F3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_09F3.OBJ echo FAIL ASM-O25_09F3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_0BC8.ASM, D:\SKEL27\OBJ\O25_0BC8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_0BC8.OBJ echo FAIL ASM-O25_0BC8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_0D11.ASM, D:\SKEL27\OBJ\O25_0D11.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_0D11.OBJ echo FAIL ASM-O25_0D11 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_0ED7.ASM, D:\SKEL27\OBJ\O25_0ED7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_0ED7.OBJ echo FAIL ASM-O25_0ED7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_0FF3.ASM, D:\SKEL27\OBJ\O25_0FF3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_0FF3.OBJ echo FAIL ASM-O25_0FF3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_1365.ASM, D:\SKEL27\OBJ\O25_1365.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_1365.OBJ echo FAIL ASM-O25_1365 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_1582.ASM, D:\SKEL27\OBJ\O25_1582.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_1582.OBJ echo FAIL ASM-O25_1582 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O25_1730.ASM, D:\SKEL27\OBJ\O25_1730.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O25_1730.OBJ echo FAIL ASM-O25_1730 >> D:\SKEL27.LOG
rem ---- wave-W2C (w2c-manifest, ticket 004-wave-w2c, wired by
rem ---- 001-converge32, org 20261024-0025): ords 9/45, 24 DB-verbatim
rem ---- cells, target-offset order, ALL-PARKED (zero emitted fixups,
rem ---- zero mints; ord 45 parks 25 KERNEL/USER import records verbatim)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0000.ASM, D:\SKEL27\OBJ\O9_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0000.OBJ echo FAIL ASM-O9_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0235.ASM, D:\SKEL27\OBJ\O9_0235.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0235.OBJ echo FAIL ASM-O9_0235 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_03FC.ASM, D:\SKEL27\OBJ\O9_03FC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_03FC.OBJ echo FAIL ASM-O9_03FC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_05BA.ASM, D:\SKEL27\OBJ\O9_05BA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_05BA.OBJ echo FAIL ASM-O9_05BA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0798.ASM, D:\SKEL27\OBJ\O9_0798.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0798.OBJ echo FAIL ASM-O9_0798 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0929.ASM, D:\SKEL27\OBJ\O9_0929.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0929.OBJ echo FAIL ASM-O9_0929 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0B32.ASM, D:\SKEL27\OBJ\O9_0B32.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0B32.OBJ echo FAIL ASM-O9_0B32 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0C86.ASM, D:\SKEL27\OBJ\O9_0C86.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0C86.OBJ echo FAIL ASM-O9_0C86 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0E17.ASM, D:\SKEL27\OBJ\O9_0E17.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0E17.OBJ echo FAIL ASM-O9_0E17 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_0F8F.ASM, D:\SKEL27\OBJ\O9_0F8F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_0F8F.OBJ echo FAIL ASM-O9_0F8F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_1218.ASM, D:\SKEL27\OBJ\O9_1218.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_1218.OBJ echo FAIL ASM-O9_1218 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O9_160B.ASM, D:\SKEL27\OBJ\O9_160B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O9_160B.OBJ echo FAIL ASM-O9_160B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_0000.ASM, D:\SKEL27\OBJ\O45_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_0000.OBJ echo FAIL ASM-O45_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_025C.ASM, D:\SKEL27\OBJ\O45_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_025C.OBJ echo FAIL ASM-O45_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_047C.ASM, D:\SKEL27\OBJ\O45_047C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_047C.OBJ echo FAIL ASM-O45_047C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_05E8.ASM, D:\SKEL27\OBJ\O45_05E8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_05E8.OBJ echo FAIL ASM-O45_05E8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_080F.ASM, D:\SKEL27\OBJ\O45_080F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_080F.OBJ echo FAIL ASM-O45_080F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_0961.ASM, D:\SKEL27\OBJ\O45_0961.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_0961.OBJ echo FAIL ASM-O45_0961 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_09A8.ASM, D:\SKEL27\OBJ\O45_09A8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_09A8.OBJ echo FAIL ASM-O45_09A8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_0AAC.ASM, D:\SKEL27\OBJ\O45_0AAC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_0AAC.OBJ echo FAIL ASM-O45_0AAC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_0D24.ASM, D:\SKEL27\OBJ\O45_0D24.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_0D24.OBJ echo FAIL ASM-O45_0D24 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_112E.ASM, D:\SKEL27\OBJ\O45_112E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_112E.OBJ echo FAIL ASM-O45_112E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_133D.ASM, D:\SKEL27\OBJ\O45_133D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_133D.OBJ echo FAIL ASM-O45_133D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O45_190B.ASM, D:\SKEL27\OBJ\O45_190B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O45_190B.OBJ echo FAIL ASM-O45_190B >> D:\SKEL27.LOG
rem ---- wave-W2D (w2d-manifest, ticket 002-wave-w2d, wired by
rem ---- 001-converge33, org 20261024-0109): ords 32/7/52, 39 DB-verbatim
rem ---- cells, target-offset order, ALL-PARKED (zero emitted fixups;
rem ---- the five ord-7 mints land as real PUBLICs - the EXT27AV @Op7_*
rem ---- scaffold trios retire the same round; SEG07C/SEG32C/SEG52C
rem ---- stub bytes retire in SEG27A/B.ASM)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_0000.ASM, D:\SKEL27\OBJ\O32_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_0000.OBJ echo FAIL ASM-O32_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_025C.ASM, D:\SKEL27\OBJ\O32_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_025C.OBJ echo FAIL ASM-O32_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_044D.ASM, D:\SKEL27\OBJ\O32_044D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_044D.OBJ echo FAIL ASM-O32_044D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_064A.ASM, D:\SKEL27\OBJ\O32_064A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_064A.OBJ echo FAIL ASM-O32_064A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_07D1.ASM, D:\SKEL27\OBJ\O32_07D1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_07D1.OBJ echo FAIL ASM-O32_07D1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_0978.ASM, D:\SKEL27\OBJ\O32_0978.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_0978.OBJ echo FAIL ASM-O32_0978 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_0B56.ASM, D:\SKEL27\OBJ\O32_0B56.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_0B56.OBJ echo FAIL ASM-O32_0B56 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_0D39.ASM, D:\SKEL27\OBJ\O32_0D39.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_0D39.OBJ echo FAIL ASM-O32_0D39 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_1249.ASM, D:\SKEL27\OBJ\O32_1249.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_1249.OBJ echo FAIL ASM-O32_1249 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_1497.ASM, D:\SKEL27\OBJ\O32_1497.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_1497.OBJ echo FAIL ASM-O32_1497 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_1736.ASM, D:\SKEL27\OBJ\O32_1736.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_1736.OBJ echo FAIL ASM-O32_1736 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_18C0.ASM, D:\SKEL27\OBJ\O32_18C0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_18C0.OBJ echo FAIL ASM-O32_18C0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O32_1A09.ASM, D:\SKEL27\OBJ\O32_1A09.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O32_1A09.OBJ echo FAIL ASM-O32_1A09 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0000.ASM, D:\SKEL27\OBJ\O7_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0000.OBJ echo FAIL ASM-O7_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_025C.ASM, D:\SKEL27\OBJ\O7_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_025C.OBJ echo FAIL ASM-O7_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_03AE.ASM, D:\SKEL27\OBJ\O7_03AE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_03AE.OBJ echo FAIL ASM-O7_03AE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0584.ASM, D:\SKEL27\OBJ\O7_0584.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0584.OBJ echo FAIL ASM-O7_0584 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_070C.ASM, D:\SKEL27\OBJ\O7_070C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_070C.OBJ echo FAIL ASM-O7_070C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0876.ASM, D:\SKEL27\OBJ\O7_0876.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0876.OBJ echo FAIL ASM-O7_0876 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0A23.ASM, D:\SKEL27\OBJ\O7_0A23.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0A23.OBJ echo FAIL ASM-O7_0A23 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0BE9.ASM, D:\SKEL27\OBJ\O7_0BE9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0BE9.OBJ echo FAIL ASM-O7_0BE9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0DA3.ASM, D:\SKEL27\OBJ\O7_0DA3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0DA3.OBJ echo FAIL ASM-O7_0DA3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_0F37.ASM, D:\SKEL27\OBJ\O7_0F37.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_0F37.OBJ echo FAIL ASM-O7_0F37 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_115E.ASM, D:\SKEL27\OBJ\O7_115E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_115E.OBJ echo FAIL ASM-O7_115E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_12DC.ASM, D:\SKEL27\OBJ\O7_12DC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_12DC.OBJ echo FAIL ASM-O7_12DC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O7_1406.ASM, D:\SKEL27\OBJ\O7_1406.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O7_1406.OBJ echo FAIL ASM-O7_1406 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_0000.ASM, D:\SKEL27\OBJ\O52_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_0000.OBJ echo FAIL ASM-O52_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_025C.ASM, D:\SKEL27\OBJ\O52_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_025C.OBJ echo FAIL ASM-O52_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_0466.ASM, D:\SKEL27\OBJ\O52_0466.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_0466.OBJ echo FAIL ASM-O52_0466 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_05F7.ASM, D:\SKEL27\OBJ\O52_05F7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_05F7.OBJ echo FAIL ASM-O52_05F7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_07DB.ASM, D:\SKEL27\OBJ\O52_07DB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_07DB.OBJ echo FAIL ASM-O52_07DB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_0857.ASM, D:\SKEL27\OBJ\O52_0857.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_0857.OBJ echo FAIL ASM-O52_0857 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_0B5A.ASM, D:\SKEL27\OBJ\O52_0B5A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_0B5A.OBJ echo FAIL ASM-O52_0B5A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_0D82.ASM, D:\SKEL27\OBJ\O52_0D82.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_0D82.OBJ echo FAIL ASM-O52_0D82 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_105E.ASM, D:\SKEL27\OBJ\O52_105E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_105E.OBJ echo FAIL ASM-O52_105E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_126E.ASM, D:\SKEL27\OBJ\O52_126E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_126E.OBJ echo FAIL ASM-O52_126E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_14B6.ASM, D:\SKEL27\OBJ\O52_14B6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_14B6.OBJ echo FAIL ASM-O52_14B6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_1662.ASM, D:\SKEL27\OBJ\O52_1662.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_1662.OBJ echo FAIL ASM-O52_1662 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O52_195B.ASM, D:\SKEL27\OBJ\O52_195B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O52_195B.OBJ echo FAIL ASM-O52_195B >> D:\SKEL27.LOG
rem ---- wave-W2E (w2e-manifest, ticket 003-wave-w2e, wired by
rem ---- 001-converge33, org 20261024-0109): ords 19/49/6, 38 DB-verbatim
rem ---- cells, target-offset order, ALL-PARKED (zero emitted fixups,
rem ---- zero mints; SEG19C/SEG49C/SEG06C stub bytes retire in
rem ---- SEG27A/B.ASM the same round)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_0000.ASM, D:\SKEL27\OBJ\O19_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_0000.OBJ echo FAIL ASM-O19_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_025C.ASM, D:\SKEL27\OBJ\O19_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_025C.OBJ echo FAIL ASM-O19_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_04FF.ASM, D:\SKEL27\OBJ\O19_04FF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_04FF.OBJ echo FAIL ASM-O19_04FF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_074F.ASM, D:\SKEL27\OBJ\O19_074F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_074F.OBJ echo FAIL ASM-O19_074F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_0928.ASM, D:\SKEL27\OBJ\O19_0928.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_0928.OBJ echo FAIL ASM-O19_0928 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_0B01.ASM, D:\SKEL27\OBJ\O19_0B01.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_0B01.OBJ echo FAIL ASM-O19_0B01 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_0C6E.ASM, D:\SKEL27\OBJ\O19_0C6E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_0C6E.OBJ echo FAIL ASM-O19_0C6E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_0E56.ASM, D:\SKEL27\OBJ\O19_0E56.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_0E56.OBJ echo FAIL ASM-O19_0E56 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_103C.ASM, D:\SKEL27\OBJ\O19_103C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_103C.OBJ echo FAIL ASM-O19_103C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_1219.ASM, D:\SKEL27\OBJ\O19_1219.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_1219.OBJ echo FAIL ASM-O19_1219 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_139A.ASM, D:\SKEL27\OBJ\O19_139A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_139A.OBJ echo FAIL ASM-O19_139A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_1603.ASM, D:\SKEL27\OBJ\O19_1603.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_1603.OBJ echo FAIL ASM-O19_1603 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O19_17F5.ASM, D:\SKEL27\OBJ\O19_17F5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O19_17F5.OBJ echo FAIL ASM-O19_17F5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_0000.ASM, D:\SKEL27\OBJ\O49_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_0000.OBJ echo FAIL ASM-O49_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_025C.ASM, D:\SKEL27\OBJ\O49_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_025C.OBJ echo FAIL ASM-O49_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_047B.ASM, D:\SKEL27\OBJ\O49_047B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_047B.OBJ echo FAIL ASM-O49_047B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_0608.ASM, D:\SKEL27\OBJ\O49_0608.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_0608.OBJ echo FAIL ASM-O49_0608 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_0786.ASM, D:\SKEL27\OBJ\O49_0786.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_0786.OBJ echo FAIL ASM-O49_0786 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_0957.ASM, D:\SKEL27\OBJ\O49_0957.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_0957.OBJ echo FAIL ASM-O49_0957 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_0A4D.ASM, D:\SKEL27\OBJ\O49_0A4D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_0A4D.OBJ echo FAIL ASM-O49_0A4D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_0F6C.ASM, D:\SKEL27\OBJ\O49_0F6C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_0F6C.OBJ echo FAIL ASM-O49_0F6C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_1094.ASM, D:\SKEL27\OBJ\O49_1094.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_1094.OBJ echo FAIL ASM-O49_1094 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_11E9.ASM, D:\SKEL27\OBJ\O49_11E9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_11E9.OBJ echo FAIL ASM-O49_11E9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_132A.ASM, D:\SKEL27\OBJ\O49_132A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_132A.OBJ echo FAIL ASM-O49_132A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_150A.ASM, D:\SKEL27\OBJ\O49_150A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_150A.OBJ echo FAIL ASM-O49_150A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O49_1919.ASM, D:\SKEL27\OBJ\O49_1919.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O49_1919.OBJ echo FAIL ASM-O49_1919 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_0000.ASM, D:\SKEL27\OBJ\O6_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_0000.OBJ echo FAIL ASM-O6_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_025C.ASM, D:\SKEL27\OBJ\O6_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_025C.OBJ echo FAIL ASM-O6_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_0498.ASM, D:\SKEL27\OBJ\O6_0498.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_0498.OBJ echo FAIL ASM-O6_0498 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_0726.ASM, D:\SKEL27\OBJ\O6_0726.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_0726.OBJ echo FAIL ASM-O6_0726 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_09CB.ASM, D:\SKEL27\OBJ\O6_09CB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_09CB.OBJ echo FAIL ASM-O6_09CB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_0B7C.ASM, D:\SKEL27\OBJ\O6_0B7C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_0B7C.OBJ echo FAIL ASM-O6_0B7C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_0DCB.ASM, D:\SKEL27\OBJ\O6_0DCB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_0DCB.OBJ echo FAIL ASM-O6_0DCB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_1005.ASM, D:\SKEL27\OBJ\O6_1005.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_1005.OBJ echo FAIL ASM-O6_1005 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_1207.ASM, D:\SKEL27\OBJ\O6_1207.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_1207.OBJ echo FAIL ASM-O6_1207 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_1477.ASM, D:\SKEL27\OBJ\O6_1477.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_1477.OBJ echo FAIL ASM-O6_1477 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_16A8.ASM, D:\SKEL27\OBJ\O6_16A8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_16A8.OBJ echo FAIL ASM-O6_16A8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O6_189F.ASM, D:\SKEL27\OBJ\O6_189F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O6_189F.OBJ echo FAIL ASM-O6_189F >> D:\SKEL27.LOG
rem ---- wave-W3A (w3a-manifest, ticket 002-wave-w3a, cells by 002-wave-w3a,
rem ---- wired by 001-converge33, org 20261024-0109): ords 34/38, 27 DB-
rem ---- verbatim cells, target-offset order, ALL-PARKED; the five ord-34
rem ---- mints land as real PUBLICs - the EXT27AV @Op34_* scaffold trios
rem ---- retire the same round; SEG34C/SEG38C stub bytes retire in
rem ---- SEG27B.ASM)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_0000.ASM, D:\SKEL27\OBJ\O34_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_0000.OBJ echo FAIL ASM-O34_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_025C.ASM, D:\SKEL27\OBJ\O34_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_025C.OBJ echo FAIL ASM-O34_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_0491.ASM, D:\SKEL27\OBJ\O34_0491.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_0491.OBJ echo FAIL ASM-O34_0491 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_0667.ASM, D:\SKEL27\OBJ\O34_0667.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_0667.OBJ echo FAIL ASM-O34_0667 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_08A3.ASM, D:\SKEL27\OBJ\O34_08A3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_08A3.OBJ echo FAIL ASM-O34_08A3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_0ACD.ASM, D:\SKEL27\OBJ\O34_0ACD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_0ACD.OBJ echo FAIL ASM-O34_0ACD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_0D00.ASM, D:\SKEL27\OBJ\O34_0D00.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_0D00.OBJ echo FAIL ASM-O34_0D00 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_0F3C.ASM, D:\SKEL27\OBJ\O34_0F3C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_0F3C.OBJ echo FAIL ASM-O34_0F3C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_10E3.ASM, D:\SKEL27\OBJ\O34_10E3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_10E3.OBJ echo FAIL ASM-O34_10E3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_12CC.ASM, D:\SKEL27\OBJ\O34_12CC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_12CC.OBJ echo FAIL ASM-O34_12CC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_14FA.ASM, D:\SKEL27\OBJ\O34_14FA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_14FA.OBJ echo FAIL ASM-O34_14FA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_1725.ASM, D:\SKEL27\OBJ\O34_1725.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_1725.OBJ echo FAIL ASM-O34_1725 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_1907.ASM, D:\SKEL27\OBJ\O34_1907.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_1907.OBJ echo FAIL ASM-O34_1907 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O34_1BEB.ASM, D:\SKEL27\OBJ\O34_1BEB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O34_1BEB.OBJ echo FAIL ASM-O34_1BEB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_0000.ASM, D:\SKEL27\OBJ\O38_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_0000.OBJ echo FAIL ASM-O38_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_0235.ASM, D:\SKEL27\OBJ\O38_0235.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_0235.OBJ echo FAIL ASM-O38_0235 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_0466.ASM, D:\SKEL27\OBJ\O38_0466.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_0466.OBJ echo FAIL ASM-O38_0466 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_068F.ASM, D:\SKEL27\OBJ\O38_068F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_068F.OBJ echo FAIL ASM-O38_068F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_088F.ASM, D:\SKEL27\OBJ\O38_088F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_088F.OBJ echo FAIL ASM-O38_088F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_0AC5.ASM, D:\SKEL27\OBJ\O38_0AC5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_0AC5.OBJ echo FAIL ASM-O38_0AC5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_0CC1.ASM, D:\SKEL27\OBJ\O38_0CC1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_0CC1.OBJ echo FAIL ASM-O38_0CC1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_0EFC.ASM, D:\SKEL27\OBJ\O38_0EFC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_0EFC.OBJ echo FAIL ASM-O38_0EFC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_114D.ASM, D:\SKEL27\OBJ\O38_114D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_114D.OBJ echo FAIL ASM-O38_114D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_1345.ASM, D:\SKEL27\OBJ\O38_1345.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_1345.OBJ echo FAIL ASM-O38_1345 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_1552.ASM, D:\SKEL27\OBJ\O38_1552.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_1552.OBJ echo FAIL ASM-O38_1552 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_1786.ASM, D:\SKEL27\OBJ\O38_1786.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_1786.OBJ echo FAIL ASM-O38_1786 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O38_1901.ASM, D:\SKEL27\OBJ\O38_1901.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O38_1901.OBJ echo FAIL ASM-O38_1901 >> D:\SKEL27.LOG
rem ---- wave-W3B (w3b-manifest sec.1, wired 006-wirefix, org
rem ---- 20261024-0401): ords 33/20/21, 44 DB-verbatim cells
rem ---- (15+15+14), target-offset order per segment, taken-set order
rem ---- 33 -> 20 -> 21 (cost ranks 24/25/26); all link A ONLY
rem ---- (S27CUT-A.RSP group after the W3A rows). ALL-PARKED, zero mints
rem ---- (sec.3); SEG33C's SEG27B stub byte and SEG20C/SEG21C's SEG27A
rem ---- stub bytes retire the same round.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_0000.ASM, D:\SKEL27\OBJ\O33_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_0000.OBJ echo FAIL ASM-O33_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_028E.ASM, D:\SKEL27\OBJ\O33_028E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_028E.OBJ echo FAIL ASM-O33_028E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_049D.ASM, D:\SKEL27\OBJ\O33_049D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_049D.OBJ echo FAIL ASM-O33_049D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_06DA.ASM, D:\SKEL27\OBJ\O33_06DA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_06DA.OBJ echo FAIL ASM-O33_06DA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_086B.ASM, D:\SKEL27\OBJ\O33_086B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_086B.OBJ echo FAIL ASM-O33_086B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_0AC5.ASM, D:\SKEL27\OBJ\O33_0AC5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_0AC5.OBJ echo FAIL ASM-O33_0AC5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_0C48.ASM, D:\SKEL27\OBJ\O33_0C48.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_0C48.OBJ echo FAIL ASM-O33_0C48 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_0E39.ASM, D:\SKEL27\OBJ\O33_0E39.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_0E39.OBJ echo FAIL ASM-O33_0E39 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_1094.ASM, D:\SKEL27\OBJ\O33_1094.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_1094.OBJ echo FAIL ASM-O33_1094 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_1225.ASM, D:\SKEL27\OBJ\O33_1225.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_1225.OBJ echo FAIL ASM-O33_1225 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_1424.ASM, D:\SKEL27\OBJ\O33_1424.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_1424.OBJ echo FAIL ASM-O33_1424 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_15BF.ASM, D:\SKEL27\OBJ\O33_15BF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_15BF.OBJ echo FAIL ASM-O33_15BF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_1736.ASM, D:\SKEL27\OBJ\O33_1736.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_1736.OBJ echo FAIL ASM-O33_1736 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_1912.ASM, D:\SKEL27\OBJ\O33_1912.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_1912.OBJ echo FAIL ASM-O33_1912 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O33_1B5D.ASM, D:\SKEL27\OBJ\O33_1B5D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O33_1B5D.OBJ echo FAIL ASM-O33_1B5D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_0000.ASM, D:\SKEL27\OBJ\O20_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_0000.OBJ echo FAIL ASM-O20_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_025C.ASM, D:\SKEL27\OBJ\O20_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_025C.OBJ echo FAIL ASM-O20_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_04F4.ASM, D:\SKEL27\OBJ\O20_04F4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_04F4.OBJ echo FAIL ASM-O20_04F4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_06D4.ASM, D:\SKEL27\OBJ\O20_06D4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_06D4.OBJ echo FAIL ASM-O20_06D4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_0830.ASM, D:\SKEL27\OBJ\O20_0830.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_0830.OBJ echo FAIL ASM-O20_0830 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_0A2B.ASM, D:\SKEL27\OBJ\O20_0A2B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_0A2B.OBJ echo FAIL ASM-O20_0A2B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_0D44.ASM, D:\SKEL27\OBJ\O20_0D44.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_0D44.OBJ echo FAIL ASM-O20_0D44 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_0F2B.ASM, D:\SKEL27\OBJ\O20_0F2B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_0F2B.OBJ echo FAIL ASM-O20_0F2B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_1170.ASM, D:\SKEL27\OBJ\O20_1170.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_1170.OBJ echo FAIL ASM-O20_1170 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_12C9.ASM, D:\SKEL27\OBJ\O20_12C9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_12C9.OBJ echo FAIL ASM-O20_12C9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_1445.ASM, D:\SKEL27\OBJ\O20_1445.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_1445.OBJ echo FAIL ASM-O20_1445 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_158F.ASM, D:\SKEL27\OBJ\O20_158F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_158F.OBJ echo FAIL ASM-O20_158F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_1804.ASM, D:\SKEL27\OBJ\O20_1804.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_1804.OBJ echo FAIL ASM-O20_1804 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_1B12.ASM, D:\SKEL27\OBJ\O20_1B12.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_1B12.OBJ echo FAIL ASM-O20_1B12 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O20_1C13.ASM, D:\SKEL27\OBJ\O20_1C13.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O20_1C13.OBJ echo FAIL ASM-O20_1C13 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_0000.ASM, D:\SKEL27\OBJ\O21_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_0000.OBJ echo FAIL ASM-O21_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_025C.ASM, D:\SKEL27\OBJ\O21_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_025C.OBJ echo FAIL ASM-O21_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_04F4.ASM, D:\SKEL27\OBJ\O21_04F4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_04F4.OBJ echo FAIL ASM-O21_04F4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_0748.ASM, D:\SKEL27\OBJ\O21_0748.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_0748.OBJ echo FAIL ASM-O21_0748 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_08CA.ASM, D:\SKEL27\OBJ\O21_08CA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_08CA.OBJ echo FAIL ASM-O21_08CA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_0A64.ASM, D:\SKEL27\OBJ\O21_0A64.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_0A64.OBJ echo FAIL ASM-O21_0A64 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_0C88.ASM, D:\SKEL27\OBJ\O21_0C88.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_0C88.OBJ echo FAIL ASM-O21_0C88 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_0E19.ASM, D:\SKEL27\OBJ\O21_0E19.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_0E19.OBJ echo FAIL ASM-O21_0E19 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_0FB2.ASM, D:\SKEL27\OBJ\O21_0FB2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_0FB2.OBJ echo FAIL ASM-O21_0FB2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_1204.ASM, D:\SKEL27\OBJ\O21_1204.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_1204.OBJ echo FAIL ASM-O21_1204 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_1479.ASM, D:\SKEL27\OBJ\O21_1479.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_1479.OBJ echo FAIL ASM-O21_1479 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_1670.ASM, D:\SKEL27\OBJ\O21_1670.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_1670.OBJ echo FAIL ASM-O21_1670 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_1801.ASM, D:\SKEL27\OBJ\O21_1801.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_1801.OBJ echo FAIL ASM-O21_1801 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O21_1A03.ASM, D:\SKEL27\OBJ\O21_1A03.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O21_1A03.OBJ echo FAIL ASM-O21_1A03 >> D:\SKEL27.LOG
rem ---- wave-W3C (w3c-manifest sec.1, wired 001-atomic35, org
rem ---- 20261024-0252): ords 13/53/18, 36 DB-verbatim cells
rem ---- (13+10+13), target-offset order per segment, taken-set order
rem ---- 13 -> 53 -> 18 (cost ranks 29/30/32); all link A ONLY
rem ---- (S27CUT-A.RSP group after the W3A rows). SEG13C/SEG18C/SEG53C
rem ---- cushion bytes retire in SEG27A/SEG27B the same round; SEG53C's
rem ---- ten-contributor parking lot vacates (sec.2 SS1).
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_0000.ASM, D:\SKEL27\OBJ\O13_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_0000.OBJ echo FAIL ASM-O13_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_023E.ASM, D:\SKEL27\OBJ\O13_023E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_023E.OBJ echo FAIL ASM-O13_023E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_046C.ASM, D:\SKEL27\OBJ\O13_046C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_046C.OBJ echo FAIL ASM-O13_046C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_06AA.ASM, D:\SKEL27\OBJ\O13_06AA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_06AA.OBJ echo FAIL ASM-O13_06AA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_0940.ASM, D:\SKEL27\OBJ\O13_0940.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_0940.OBJ echo FAIL ASM-O13_0940 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_0B87.ASM, D:\SKEL27\OBJ\O13_0B87.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_0B87.OBJ echo FAIL ASM-O13_0B87 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_0DD0.ASM, D:\SKEL27\OBJ\O13_0DD0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_0DD0.OBJ echo FAIL ASM-O13_0DD0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_1015.ASM, D:\SKEL27\OBJ\O13_1015.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_1015.OBJ echo FAIL ASM-O13_1015 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_1259.ASM, D:\SKEL27\OBJ\O13_1259.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_1259.OBJ echo FAIL ASM-O13_1259 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_1483.ASM, D:\SKEL27\OBJ\O13_1483.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_1483.OBJ echo FAIL ASM-O13_1483 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_16BE.ASM, D:\SKEL27\OBJ\O13_16BE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_16BE.OBJ echo FAIL ASM-O13_16BE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_18F8.ASM, D:\SKEL27\OBJ\O13_18F8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_18F8.OBJ echo FAIL ASM-O13_18F8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O13_1B3B.ASM, D:\SKEL27\OBJ\O13_1B3B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O13_1B3B.OBJ echo FAIL ASM-O13_1B3B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_0000.ASM, D:\SKEL27\OBJ\O53_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_0000.OBJ echo FAIL ASM-O53_0000 >> D:\SKEL27.LOG
rem ---- BCC pilot (readout 003, org 20261029-0900): the SEG53C 0x25c band
rem ---- TU replaces the O53_025C TASM cell SAME-SLOT. The BCC product is
rem ---- post-processed in the RUNCUT host window (ext53fix.py: corridor
rem ---- $qnv EXTDEF renames + switch-table --adj + push-si --rot) into
rem ---- O53B025F.OBJ, the link artifact.
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B025C.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B025C.OBJ echo FAIL CC-O53B025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B0CB2.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B0CB2.OBJ echo FAIL CC-O53B0CB2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B0000.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B0000.OBJ echo FAIL CC-O53B0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B04DF.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B04D4.OBJ echo FAIL CC-O53B04DF >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B06FB.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B06FB.OBJ echo FAIL CC-O53B06FB >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B0A00.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B0A00.OBJ echo FAIL CC-O53B0A00 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B10A5.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B10A5.OBJ echo FAIL CC-O53B10A5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B13C0.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B13C0.OBJ echo FAIL CC-O53B13C0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B1732.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B1732.OBJ echo FAIL CC-O53B1732 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\O53B19B9.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53B19B9.OBJ echo FAIL CC-O53B19B9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_0A00.ASM, D:\SKEL27\OBJ\O53_0A00.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_0A00.OBJ echo FAIL ASM-O53_0A00 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_0CB2.ASM, D:\SKEL27\OBJ\O53_0CB2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_0CB2.OBJ echo FAIL ASM-O53_0CB2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_10A5.ASM, D:\SKEL27\OBJ\O53_10A5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_10A5.OBJ echo FAIL ASM-O53_10A5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_13C0.ASM, D:\SKEL27\OBJ\O53_13C0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_13C0.OBJ echo FAIL ASM-O53_13C0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_1732.ASM, D:\SKEL27\OBJ\O53_1732.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_1732.OBJ echo FAIL ASM-O53_1732 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O53_19B9.ASM, D:\SKEL27\OBJ\O53_19B9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O53_19B9.OBJ echo FAIL ASM-O53_19B9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_0000.ASM, D:\SKEL27\OBJ\O18_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_0000.OBJ echo FAIL ASM-O18_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_028E.ASM, D:\SKEL27\OBJ\O18_028E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_028E.OBJ echo FAIL ASM-O18_028E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_04C2.ASM, D:\SKEL27\OBJ\O18_04C2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_04C2.OBJ echo FAIL ASM-O18_04C2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_070C.ASM, D:\SKEL27\OBJ\O18_070C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_070C.OBJ echo FAIL ASM-O18_070C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_0957.ASM, D:\SKEL27\OBJ\O18_0957.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_0957.OBJ echo FAIL ASM-O18_0957 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_0CC5.ASM, D:\SKEL27\OBJ\O18_0CC5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_0CC5.OBJ echo FAIL ASM-O18_0CC5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_0F01.ASM, D:\SKEL27\OBJ\O18_0F01.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_0F01.OBJ echo FAIL ASM-O18_0F01 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_1162.ASM, D:\SKEL27\OBJ\O18_1162.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_1162.OBJ echo FAIL ASM-O18_1162 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_138F.ASM, D:\SKEL27\OBJ\O18_138F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_138F.OBJ echo FAIL ASM-O18_138F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_1721.ASM, D:\SKEL27\OBJ\O18_1721.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_1721.OBJ echo FAIL ASM-O18_1721 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_1948.ASM, D:\SKEL27\OBJ\O18_1948.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_1948.OBJ echo FAIL ASM-O18_1948 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_1BDE.ASM, D:\SKEL27\OBJ\O18_1BDE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_1BDE.OBJ echo FAIL ASM-O18_1BDE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O18_1E06.ASM, D:\SKEL27\OBJ\O18_1E06.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O18_1E06.OBJ echo FAIL ASM-O18_1E06 >> D:\SKEL27.LOG
rem ---- wave-W3D landing (w3d-manifest sec.1, wired 001-wire36, org
rem ---- 20261024-0401): the 41 DB-verbatim SEG30C/SEG14C/SEG47C cells (ords
rem ---- 30/14/47, 7,351 + 7,953 + 8,698 B; ALL-PARKED form; the ONE mint
rem ---- @Op14_02d3$qnv lands in O14_0219 and EXT27AV's trio retires
rem ---- name-matched; SEG14C/SEG30C/SEG47C stub bytes retire in
rem ---- SEG27A/SEG27B)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_0000.ASM, D:\SKEL27\OBJ\O30_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_0000.OBJ echo FAIL ASM-O30_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_025C.ASM, D:\SKEL27\OBJ\O30_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_025C.OBJ echo FAIL ASM-O30_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_0527.ASM, D:\SKEL27\OBJ\O30_0527.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_0527.OBJ echo FAIL ASM-O30_0527 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_0739.ASM, D:\SKEL27\OBJ\O30_0739.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_0739.OBJ echo FAIL ASM-O30_0739 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_09C2.ASM, D:\SKEL27\OBJ\O30_09C2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_09C2.OBJ echo FAIL ASM-O30_09C2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_0C3A.ASM, D:\SKEL27\OBJ\O30_0C3A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_0C3A.OBJ echo FAIL ASM-O30_0C3A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_0EDA.ASM, D:\SKEL27\OBJ\O30_0EDA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_0EDA.OBJ echo FAIL ASM-O30_0EDA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_10EB.ASM, D:\SKEL27\OBJ\O30_10EB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_10EB.OBJ echo FAIL ASM-O30_10EB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_136F.ASM, D:\SKEL27\OBJ\O30_136F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_136F.OBJ echo FAIL ASM-O30_136F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_1629.ASM, D:\SKEL27\OBJ\O30_1629.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_1629.OBJ echo FAIL ASM-O30_1629 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_18BA.ASM, D:\SKEL27\OBJ\O30_18BA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_18BA.OBJ echo FAIL ASM-O30_18BA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O30_1A4B.ASM, D:\SKEL27\OBJ\O30_1A4B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O30_1A4B.OBJ echo FAIL ASM-O30_1A4B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_0000.ASM, D:\SKEL27\OBJ\O14_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_0000.OBJ echo FAIL ASM-O14_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_0219.ASM, D:\SKEL27\OBJ\O14_0219.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_0219.OBJ echo FAIL ASM-O14_0219 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_0402.ASM, D:\SKEL27\OBJ\O14_0402.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_0402.OBJ echo FAIL ASM-O14_0402 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_05E7.ASM, D:\SKEL27\OBJ\O14_05E7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_05E7.OBJ echo FAIL ASM-O14_05E7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_07D7.ASM, D:\SKEL27\OBJ\O14_07D7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_07D7.OBJ echo FAIL ASM-O14_07D7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_09C2.ASM, D:\SKEL27\OBJ\O14_09C2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_09C2.OBJ echo FAIL ASM-O14_09C2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_0BC7.ASM, D:\SKEL27\OBJ\O14_0BC7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_0BC7.OBJ echo FAIL ASM-O14_0BC7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_0DFC.ASM, D:\SKEL27\OBJ\O14_0DFC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_0DFC.OBJ echo FAIL ASM-O14_0DFC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_10B1.ASM, D:\SKEL27\OBJ\O14_10B1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_10B1.OBJ echo FAIL ASM-O14_10B1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_1462.ASM, D:\SKEL27\OBJ\O14_1462.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_1462.OBJ echo FAIL ASM-O14_1462 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_1697.ASM, D:\SKEL27\OBJ\O14_1697.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_1697.OBJ echo FAIL ASM-O14_1697 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_1887.ASM, D:\SKEL27\OBJ\O14_1887.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_1887.OBJ echo FAIL ASM-O14_1887 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_1A67.ASM, D:\SKEL27\OBJ\O14_1A67.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_1A67.OBJ echo FAIL ASM-O14_1A67 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_1C48.ASM, D:\SKEL27\OBJ\O14_1C48.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_1C48.OBJ echo FAIL ASM-O14_1C48 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O14_1E5D.ASM, D:\SKEL27\OBJ\O14_1E5D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O14_1E5D.OBJ echo FAIL ASM-O14_1E5D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_0000.ASM, D:\SKEL27\OBJ\O47_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_0000.OBJ echo FAIL ASM-O47_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_025C.ASM, D:\SKEL27\OBJ\O47_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_025C.OBJ echo FAIL ASM-O47_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_04F9.ASM, D:\SKEL27\OBJ\O47_04F9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_04F9.OBJ echo FAIL ASM-O47_04F9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_082C.ASM, D:\SKEL27\OBJ\O47_082C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_082C.OBJ echo FAIL ASM-O47_082C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_0A60.ASM, D:\SKEL27\OBJ\O47_0A60.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_0A60.OBJ echo FAIL ASM-O47_0A60 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_0D16.ASM, D:\SKEL27\OBJ\O47_0D16.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_0D16.OBJ echo FAIL ASM-O47_0D16 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_0F0B.ASM, D:\SKEL27\OBJ\O47_0F0B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_0F0B.OBJ echo FAIL ASM-O47_0F0B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_10EE.ASM, D:\SKEL27\OBJ\O47_10EE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_10EE.OBJ echo FAIL ASM-O47_10EE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_12E0.ASM, D:\SKEL27\OBJ\O47_12E0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_12E0.OBJ echo FAIL ASM-O47_12E0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_14CA.ASM, D:\SKEL27\OBJ\O47_14CA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_14CA.OBJ echo FAIL ASM-O47_14CA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_1838.ASM, D:\SKEL27\OBJ\O47_1838.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_1838.OBJ echo FAIL ASM-O47_1838 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_1AA7.ASM, D:\SKEL27\OBJ\O47_1AA7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_1AA7.OBJ echo FAIL ASM-O47_1AA7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_1C97.ASM, D:\SKEL27\OBJ\O47_1C97.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_1C97.OBJ echo FAIL ASM-O47_1C97 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O47_1E55.ASM, D:\SKEL27\OBJ\O47_1E55.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O47_1E55.OBJ echo FAIL ASM-O47_1E55 >> D:\SKEL27.LOG
rem ---- wave-W3E landing (w3e-manifest sec.1, wired 001-wire36, org
rem ---- 20261024-0401): the 59 DB-verbatim SEG51C/SEG37C/SEG12C/SEG15C cells
rem ---- (ords 51/37/12/15, 8,014 + 8,463 + 8,139 + 8,028 B; ALL-PARKED form
rem ---- plus the NINE ord-51 offset-pinned mints; the EXT27AV x7 + EXT27AM x2
rem ---- scaffold trios retire name-matched the same round; SEG51C/SEG37C/
rem ---- SEG12C/SEG15C stub bytes retire in SEG27B/SEG27A)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_0000.ASM, D:\SKEL27\OBJ\O51_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_0000.OBJ echo FAIL ASM-O51_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_0266.ASM, D:\SKEL27\OBJ\O51_0266.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_0266.OBJ echo FAIL ASM-O51_0266 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_04CA.ASM, D:\SKEL27\OBJ\O51_04CA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_04CA.OBJ echo FAIL ASM-O51_04CA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_0746.ASM, D:\SKEL27\OBJ\O51_0746.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_0746.OBJ echo FAIL ASM-O51_0746 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_096C.ASM, D:\SKEL27\OBJ\O51_096C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_096C.OBJ echo FAIL ASM-O51_096C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_0C03.ASM, D:\SKEL27\OBJ\O51_0C03.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_0C03.OBJ echo FAIL ASM-O51_0C03 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_0E70.ASM, D:\SKEL27\OBJ\O51_0E70.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_0E70.OBJ echo FAIL ASM-O51_0E70 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_10C2.ASM, D:\SKEL27\OBJ\O51_10C2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_10C2.OBJ echo FAIL ASM-O51_10C2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_1360.ASM, D:\SKEL27\OBJ\O51_1360.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_1360.OBJ echo FAIL ASM-O51_1360 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_15DA.ASM, D:\SKEL27\OBJ\O51_15DA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_15DA.OBJ echo FAIL ASM-O51_15DA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_1821.ASM, D:\SKEL27\OBJ\O51_1821.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_1821.OBJ echo FAIL ASM-O51_1821 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_1A8A.ASM, D:\SKEL27\OBJ\O51_1A8A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_1A8A.OBJ echo FAIL ASM-O51_1A8A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_1C14.ASM, D:\SKEL27\OBJ\O51_1C14.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_1C14.OBJ echo FAIL ASM-O51_1C14 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O51_1DE1.ASM, D:\SKEL27\OBJ\O51_1DE1.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O51_1DE1.OBJ echo FAIL ASM-O51_1DE1 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_0000.ASM, D:\SKEL27\OBJ\O37_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_0000.OBJ echo FAIL ASM-O37_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_025C.ASM, D:\SKEL27\OBJ\O37_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_025C.OBJ echo FAIL ASM-O37_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_0425.ASM, D:\SKEL27\OBJ\O37_0425.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_0425.OBJ echo FAIL ASM-O37_0425 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_06C5.ASM, D:\SKEL27\OBJ\O37_06C5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_06C5.OBJ echo FAIL ASM-O37_06C5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_098C.ASM, D:\SKEL27\OBJ\O37_098C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_098C.OBJ echo FAIL ASM-O37_098C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_0BEC.ASM, D:\SKEL27\OBJ\O37_0BEC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_0BEC.OBJ echo FAIL ASM-O37_0BEC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_0E42.ASM, D:\SKEL27\OBJ\O37_0E42.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_0E42.OBJ echo FAIL ASM-O37_0E42 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_10BD.ASM, D:\SKEL27\OBJ\O37_10BD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_10BD.OBJ echo FAIL ASM-O37_10BD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_131D.ASM, D:\SKEL27\OBJ\O37_131D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_131D.OBJ echo FAIL ASM-O37_131D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_152A.ASM, D:\SKEL27\OBJ\O37_152A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_152A.OBJ echo FAIL ASM-O37_152A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_1780.ASM, D:\SKEL27\OBJ\O37_1780.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_1780.OBJ echo FAIL ASM-O37_1780 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_19C6.ASM, D:\SKEL27\OBJ\O37_19C6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_19C6.OBJ echo FAIL ASM-O37_19C6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_1C56.ASM, D:\SKEL27\OBJ\O37_1C56.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_1C56.OBJ echo FAIL ASM-O37_1C56 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_1CCC.ASM, D:\SKEL27\OBJ\O37_1CCC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_1CCC.OBJ echo FAIL ASM-O37_1CCC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O37_1E0F.ASM, D:\SKEL27\OBJ\O37_1E0F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O37_1E0F.OBJ echo FAIL ASM-O37_1E0F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_0000.ASM, D:\SKEL27\OBJ\O12_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_0000.OBJ echo FAIL ASM-O12_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_025C.ASM, D:\SKEL27\OBJ\O12_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_025C.OBJ echo FAIL ASM-O12_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_054D.ASM, D:\SKEL27\OBJ\O12_054D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_054D.OBJ echo FAIL ASM-O12_054D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_07A4.ASM, D:\SKEL27\OBJ\O12_07A4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_07A4.OBJ echo FAIL ASM-O12_07A4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_0A2E.ASM, D:\SKEL27\OBJ\O12_0A2E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_0A2E.OBJ echo FAIL ASM-O12_0A2E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_0CBF.ASM, D:\SKEL27\OBJ\O12_0CBF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_0CBF.OBJ echo FAIL ASM-O12_0CBF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_0F45.ASM, D:\SKEL27\OBJ\O12_0F45.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_0F45.OBJ echo FAIL ASM-O12_0F45 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1199.ASM, D:\SKEL27\OBJ\O12_1199.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1199.OBJ echo FAIL ASM-O12_1199 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_13B0.ASM, D:\SKEL27\OBJ\O12_13B0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_13B0.OBJ echo FAIL ASM-O12_13B0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1616.ASM, D:\SKEL27\OBJ\O12_1616.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1616.OBJ echo FAIL ASM-O12_1616 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1834.ASM, D:\SKEL27\OBJ\O12_1834.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1834.OBJ echo FAIL ASM-O12_1834 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1A8E.ASM, D:\SKEL27\OBJ\O12_1A8E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1A8E.OBJ echo FAIL ASM-O12_1A8E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1D01.ASM, D:\SKEL27\OBJ\O12_1D01.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1D01.OBJ echo FAIL ASM-O12_1D01 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1DAB.ASM, D:\SKEL27\OBJ\O12_1DAB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1DAB.OBJ echo FAIL ASM-O12_1DAB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O12_1EF3.ASM, D:\SKEL27\OBJ\O12_1EF3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O12_1EF3.OBJ echo FAIL ASM-O12_1EF3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_0000.ASM, D:\SKEL27\OBJ\O15_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_0000.OBJ echo FAIL ASM-O15_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_0235.ASM, D:\SKEL27\OBJ\O15_0235.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_0235.OBJ echo FAIL ASM-O15_0235 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_0499.ASM, D:\SKEL27\OBJ\O15_0499.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_0499.OBJ echo FAIL ASM-O15_0499 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_06FD.ASM, D:\SKEL27\OBJ\O15_06FD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_06FD.OBJ echo FAIL ASM-O15_06FD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_0959.ASM, D:\SKEL27\OBJ\O15_0959.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_0959.OBJ echo FAIL ASM-O15_0959 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_0C1E.ASM, D:\SKEL27\OBJ\O15_0C1E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_0C1E.OBJ echo FAIL ASM-O15_0C1E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_0E25.ASM, D:\SKEL27\OBJ\O15_0E25.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_0E25.OBJ echo FAIL ASM-O15_0E25 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_1073.ASM, D:\SKEL27\OBJ\O15_1073.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_1073.OBJ echo FAIL ASM-O15_1073 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_11C2.ASM, D:\SKEL27\OBJ\O15_11C2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_11C2.OBJ echo FAIL ASM-O15_11C2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_14FE.ASM, D:\SKEL27\OBJ\O15_14FE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_14FE.OBJ echo FAIL ASM-O15_14FE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_1760.ASM, D:\SKEL27\OBJ\O15_1760.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_1760.OBJ echo FAIL ASM-O15_1760 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_19E9.ASM, D:\SKEL27\OBJ\O15_19E9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_19E9.OBJ echo FAIL ASM-O15_19E9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_1C1E.ASM, D:\SKEL27\OBJ\O15_1C1E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_1C1E.OBJ echo FAIL ASM-O15_1C1E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_1C90.ASM, D:\SKEL27\OBJ\O15_1C90.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_1C90.OBJ echo FAIL ASM-O15_1C90 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O15_1E33.ASM, D:\SKEL27\OBJ\O15_1E33.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O15_1E33.OBJ echo FAIL ASM-O15_1E33 >> D:\SKEL27.LOG
rem ---- wave-W4 landing (w4a/w4b manifests sec.1, wired 001-wirew4, org
rem ---- 20261024-0705): the 57 DB-verbatim SEG17C/SEG11C/SEG08C/SEG04C
rem ---- cells (ords 17/11/8/4, 10,040 + 10,840 + 9,192 + 11,791 B;
rem ---- uniform cost-rank order 39 < 41 < 42 < 44; ALL-PARKED form
rem ---- plus the FOUR flags-law DD conversions, one per ord; the
rem ---- SEG17C/SEG11C/SEG08C/SEG04C stub bytes retire in SEG27A)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_0000.ASM, D:\SKEL27\OBJ\O17_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_0000.OBJ echo FAIL ASM-O17_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_025C.ASM, D:\SKEL27\OBJ\O17_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_025C.OBJ echo FAIL ASM-O17_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_05B7.ASM, D:\SKEL27\OBJ\O17_05B7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_05B7.OBJ echo FAIL ASM-O17_05B7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_085A.ASM, D:\SKEL27\OBJ\O17_085A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_085A.OBJ echo FAIL ASM-O17_085A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_0C51.ASM, D:\SKEL27\OBJ\O17_0C51.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_0C51.OBJ echo FAIL ASM-O17_0C51 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_0ECC.ASM, D:\SKEL27\OBJ\O17_0ECC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_0ECC.OBJ echo FAIL ASM-O17_0ECC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_111F.ASM, D:\SKEL27\OBJ\O17_111F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_111F.OBJ echo FAIL ASM-O17_111F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_145A.ASM, D:\SKEL27\OBJ\O17_145A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_145A.OBJ echo FAIL ASM-O17_145A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_23D6.ASM, D:\SKEL27\OBJ\O17_23D6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_23D6.OBJ echo FAIL ASM-O17_23D6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_25A8.ASM, D:\SKEL27\OBJ\O17_25A8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_25A8.OBJ echo FAIL ASM-O17_25A8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O17_2633.ASM, D:\SKEL27\OBJ\O17_2633.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O17_2633.OBJ echo FAIL ASM-O17_2633 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_0000.ASM, D:\SKEL27\OBJ\O11_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_0000.OBJ echo FAIL ASM-O11_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_025C.ASM, D:\SKEL27\OBJ\O11_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_025C.OBJ echo FAIL ASM-O11_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_05C5.ASM, D:\SKEL27\OBJ\O11_05C5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_05C5.OBJ echo FAIL ASM-O11_05C5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_0817.ASM, D:\SKEL27\OBJ\O11_0817.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_0817.OBJ echo FAIL ASM-O11_0817 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_0BCA.ASM, D:\SKEL27\OBJ\O11_0BCA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_0BCA.OBJ echo FAIL ASM-O11_0BCA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_0F68.ASM, D:\SKEL27\OBJ\O11_0F68.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_0F68.OBJ echo FAIL ASM-O11_0F68 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_121B.ASM, D:\SKEL27\OBJ\O11_121B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_121B.OBJ echo FAIL ASM-O11_121B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_15C0.ASM, D:\SKEL27\OBJ\O11_15C0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_15C0.OBJ echo FAIL ASM-O11_15C0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_19D6.ASM, D:\SKEL27\OBJ\O11_19D6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_19D6.OBJ echo FAIL ASM-O11_19D6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_1EA4.ASM, D:\SKEL27\OBJ\O11_1EA4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_1EA4.OBJ echo FAIL ASM-O11_1EA4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_2248.ASM, D:\SKEL27\OBJ\O11_2248.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_2248.OBJ echo FAIL ASM-O11_2248 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_249C.ASM, D:\SKEL27\OBJ\O11_249C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_249C.OBJ echo FAIL ASM-O11_249C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_2748.ASM, D:\SKEL27\OBJ\O11_2748.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_2748.OBJ echo FAIL ASM-O11_2748 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_2855.ASM, D:\SKEL27\OBJ\O11_2855.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_2855.OBJ echo FAIL ASM-O11_2855 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O11_2933.ASM, D:\SKEL27\OBJ\O11_2933.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O11_2933.OBJ echo FAIL ASM-O11_2933 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_0000.ASM, D:\SKEL27\OBJ\O8_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_0000.OBJ echo FAIL ASM-O8_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_025C.ASM, D:\SKEL27\OBJ\O8_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_025C.OBJ echo FAIL ASM-O8_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_030D.ASM, D:\SKEL27\OBJ\O8_030D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_030D.OBJ echo FAIL ASM-O8_030D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_0691.ASM, D:\SKEL27\OBJ\O8_0691.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_0691.OBJ echo FAIL ASM-O8_0691 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_0F7C.ASM, D:\SKEL27\OBJ\O8_0F7C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_0F7C.OBJ echo FAIL ASM-O8_0F7C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_1278.ASM, D:\SKEL27\OBJ\O8_1278.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_1278.OBJ echo FAIL ASM-O8_1278 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_1550.ASM, D:\SKEL27\OBJ\O8_1550.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_1550.OBJ echo FAIL ASM-O8_1550 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_1610.ASM, D:\SKEL27\OBJ\O8_1610.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_1610.OBJ echo FAIL ASM-O8_1610 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_190F.ASM, D:\SKEL27\OBJ\O8_190F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_190F.OBJ echo FAIL ASM-O8_190F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_1A20.ASM, D:\SKEL27\OBJ\O8_1A20.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_1A20.OBJ echo FAIL ASM-O8_1A20 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_1C0E.ASM, D:\SKEL27\OBJ\O8_1C0E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_1C0E.OBJ echo FAIL ASM-O8_1C0E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O8_2327.ASM, D:\SKEL27\OBJ\O8_2327.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O8_2327.OBJ echo FAIL ASM-O8_2327 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_0000.ASM, D:\SKEL27\OBJ\O4_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_0000.OBJ echo FAIL ASM-O4_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_025C.ASM, D:\SKEL27\OBJ\O4_025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_025C.OBJ echo FAIL ASM-O4_025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_0403.ASM, D:\SKEL27\OBJ\O4_0403.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_0403.OBJ echo FAIL ASM-O4_0403 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_0AA3.ASM, D:\SKEL27\OBJ\O4_0AA3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_0AA3.OBJ echo FAIL ASM-O4_0AA3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_0DAA.ASM, D:\SKEL27\OBJ\O4_0DAA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_0DAA.OBJ echo FAIL ASM-O4_0DAA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_0F2B.ASM, D:\SKEL27\OBJ\O4_0F2B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_0F2B.OBJ echo FAIL ASM-O4_0F2B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_1274.ASM, D:\SKEL27\OBJ\O4_1274.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_1274.OBJ echo FAIL ASM-O4_1274 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_1427.ASM, D:\SKEL27\OBJ\O4_1427.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_1427.OBJ echo FAIL ASM-O4_1427 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_16B2.ASM, D:\SKEL27\OBJ\O4_16B2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_16B2.OBJ echo FAIL ASM-O4_16B2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_187E.ASM, D:\SKEL27\OBJ\O4_187E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_187E.OBJ echo FAIL ASM-O4_187E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_1A29.ASM, D:\SKEL27\OBJ\O4_1A29.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_1A29.OBJ echo FAIL ASM-O4_1A29 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_1C8C.ASM, D:\SKEL27\OBJ\O4_1C8C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_1C8C.OBJ echo FAIL ASM-O4_1C8C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_1EB6.ASM, D:\SKEL27\OBJ\O4_1EB6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_1EB6.OBJ echo FAIL ASM-O4_1EB6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_212D.ASM, D:\SKEL27\OBJ\O4_212D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_212D.OBJ echo FAIL ASM-O4_212D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_2296.ASM, D:\SKEL27\OBJ\O4_2296.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_2296.OBJ echo FAIL ASM-O4_2296 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_2502.ASM, D:\SKEL27\OBJ\O4_2502.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_2502.OBJ echo FAIL ASM-O4_2502 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_2583.ASM, D:\SKEL27\OBJ\O4_2583.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_2583.OBJ echo FAIL ASM-O4_2583 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_26DB.ASM, D:\SKEL27\OBJ\O4_26DB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_26DB.OBJ echo FAIL ASM-O4_26DB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O4_28B9.ASM, D:\SKEL27\OBJ\O4_28B9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O4_28B9.OBJ echo FAIL ASM-O4_28B9 >> D:\SKEL27.LOG
rem ---- wave-W4C landing (w4c-manifest sec.1, wired 001-wirew4c, org
rem ---- 20261024-0800): the 19 DB-verbatim SEG29C/SEG50C cells (ords
rem ---- 29/50, 6,892 + 9,128 B; uniform cost-rank order 24 < 38; the
rem ---- band slots INSIDE the wave-W4 band, before the landed W4A
rem ---- group, per the wire ticket; ALL-PARKED form plus the TWO
rem ---- flags-law DD conversions, one per ord; the SEG29C stub byte
rem ---- retires in SEG27B; the SEG50C pre-wave contributors
rem ---- T50TRIO+PQ0E6E+T4421D4 retire from the link-A RSP (the
rem ---- sole-contributor law; link B keeps all three rows);
rem ---- EXT27AV's two @Op29_ inert trios retire name-matched)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_0000.ASM, D:\SKEL27\OBJ\O29_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_0000.OBJ echo FAIL ASM-O29_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_027E.ASM, D:\SKEL27\OBJ\O29_027E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_027E.OBJ echo FAIL ASM-O29_027E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_06E3.ASM, D:\SKEL27\OBJ\O29_06E3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_06E3.OBJ echo FAIL ASM-O29_06E3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_0A51.ASM, D:\SKEL27\OBJ\O29_0A51.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_0A51.OBJ echo FAIL ASM-O29_0A51 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_0DC5.ASM, D:\SKEL27\OBJ\O29_0DC5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_0DC5.OBJ echo FAIL ASM-O29_0DC5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_10EC.ASM, D:\SKEL27\OBJ\O29_10EC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_10EC.OBJ echo FAIL ASM-O29_10EC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_14F2.ASM, D:\SKEL27\OBJ\O29_14F2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_14F2.OBJ echo FAIL ASM-O29_14F2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_198E.ASM, D:\SKEL27\OBJ\O29_198E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_198E.OBJ echo FAIL ASM-O29_198E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O29_1A6D.ASM, D:\SKEL27\OBJ\O29_1A6D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O29_1A6D.OBJ echo FAIL ASM-O29_1A6D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_0000.ASM, D:\SKEL27\OBJ\O50_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_0000.OBJ echo FAIL ASM-O50_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_0334.ASM, D:\SKEL27\OBJ\O50_0334.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_0334.OBJ echo FAIL ASM-O50_0334 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_079E.ASM, D:\SKEL27\OBJ\O50_079E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_079E.OBJ echo FAIL ASM-O50_079E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_0C38.ASM, D:\SKEL27\OBJ\O50_0C38.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_0C38.OBJ echo FAIL ASM-O50_0C38 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_108C.ASM, D:\SKEL27\OBJ\O50_108C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_108C.OBJ echo FAIL ASM-O50_108C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_14C8.ASM, D:\SKEL27\OBJ\O50_14C8.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_14C8.OBJ echo FAIL ASM-O50_14C8 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_1941.ASM, D:\SKEL27\OBJ\O50_1941.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_1941.OBJ echo FAIL ASM-O50_1941 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_1D87.ASM, D:\SKEL27\OBJ\O50_1D87.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_1D87.OBJ echo FAIL ASM-O50_1D87 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_21D4.ASM, D:\SKEL27\OBJ\O50_21D4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_21D4.OBJ echo FAIL ASM-O50_21D4 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O50_2277.ASM, D:\SKEL27\OBJ\O50_2277.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O50_2277.OBJ echo FAIL ASM-O50_2277 >> D:\SKEL27.LOG
rem ---- wave-W4D landing (w4d-manifest sec.1, wired 001-wirew4d, org
rem ---- 20261024-0900): the 28 DB-verbatim SEG40C/SEG42C cells (ords
rem ---- 40/42, 9,975 + 16,078 B; uniform cost-rank order 43 < 45; the
rem ---- band slots INSIDE the wave-W4 band by rank: O40 after O8
rem ---- (42 < 43), O42 after O4 (44 < 45); ALL-PARKED form plus the
rem ---- TWO flags-law DD conversions, one per ord; the SEG40C/SEG42C
rem ---- stub bytes retire in SEG27B; the @Op42_3b4b$qnvt1ul inert
rem ---- trio retires name-matched in EXT27AM - LINK-A ONLY (B never
rem ---- references EXT27AM; link B untouched)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_0000.ASM, D:\SKEL27\OBJ\O40_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_0000.OBJ echo FAIL ASM-O40_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_033A.ASM, D:\SKEL27\OBJ\O40_033A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_033A.OBJ echo FAIL ASM-O40_033A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_07BF.ASM, D:\SKEL27\OBJ\O40_07BF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_07BF.OBJ echo FAIL ASM-O40_07BF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_0BBB.ASM, D:\SKEL27\OBJ\O40_0BBB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_0BBB.OBJ echo FAIL ASM-O40_0BBB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_0DDB.ASM, D:\SKEL27\OBJ\O40_0DDB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_0DDB.OBJ echo FAIL ASM-O40_0DDB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_111D.ASM, D:\SKEL27\OBJ\O40_111D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_111D.OBJ echo FAIL ASM-O40_111D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_1542.ASM, D:\SKEL27\OBJ\O40_1542.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_1542.OBJ echo FAIL ASM-O40_1542 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_1B6C.ASM, D:\SKEL27\OBJ\O40_1B6C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_1B6C.OBJ echo FAIL ASM-O40_1B6C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_1F09.ASM, D:\SKEL27\OBJ\O40_1F09.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_1F09.OBJ echo FAIL ASM-O40_1F09 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_235A.ASM, D:\SKEL27\OBJ\O40_235A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_235A.OBJ echo FAIL ASM-O40_235A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O40_260D.ASM, D:\SKEL27\OBJ\O40_260D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O40_260D.OBJ echo FAIL ASM-O40_260D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_0000.ASM, D:\SKEL27\OBJ\O42_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_0000.OBJ echo FAIL ASM-O42_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_03F6.ASM, D:\SKEL27\OBJ\O42_03F6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_03F6.OBJ echo FAIL ASM-O42_03F6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_0D8B.ASM, D:\SKEL27\OBJ\O42_0D8B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_0D8B.OBJ echo FAIL ASM-O42_0D8B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_11BD.ASM, D:\SKEL27\OBJ\O42_11BD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_11BD.OBJ echo FAIL ASM-O42_11BD >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_15AB.ASM, D:\SKEL27\OBJ\O42_15AB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_15AB.OBJ echo FAIL ASM-O42_15AB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_196E.ASM, D:\SKEL27\OBJ\O42_196E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_196E.OBJ echo FAIL ASM-O42_196E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_1DB5.ASM, D:\SKEL27\OBJ\O42_1DB5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_1DB5.OBJ echo FAIL ASM-O42_1DB5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_2087.ASM, D:\SKEL27\OBJ\O42_2087.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_2087.OBJ echo FAIL ASM-O42_2087 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_24CB.ASM, D:\SKEL27\OBJ\O42_24CB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_24CB.OBJ echo FAIL ASM-O42_24CB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_2815.ASM, D:\SKEL27\OBJ\O42_2815.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_2815.OBJ echo FAIL ASM-O42_2815 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_2BA3.ASM, D:\SKEL27\OBJ\O42_2BA3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_2BA3.OBJ echo FAIL ASM-O42_2BA3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_2FAF.ASM, D:\SKEL27\OBJ\O42_2FAF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_2FAF.OBJ echo FAIL ASM-O42_2FAF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_33A6.ASM, D:\SKEL27\OBJ\O42_33A6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_33A6.OBJ echo FAIL ASM-O42_33A6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_357E.ASM, D:\SKEL27\OBJ\O42_357E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_357E.OBJ echo FAIL ASM-O42_357E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_391E.ASM, D:\SKEL27\OBJ\O42_391E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_391E.OBJ echo FAIL ASM-O42_391E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_3BE5.ASM, D:\SKEL27\OBJ\O42_3BE5.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_3BE5.OBJ echo FAIL ASM-O42_3BE5 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O42_3DF9.ASM, D:\SKEL27\OBJ\O42_3DF9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O42_3DF9.OBJ echo FAIL ASM-O42_3DF9 >> D:\SKEL27.LOG
rem ---- wave-W4E landing (w4e-manifest sec.1, wired 001-wirew4d round-2,
rem ---- org 20261024-0900): the 25 DB-verbatim SEG35C/SEG44C cells (ords
rem ---- 35/44, 8,886 + 17,498 B; uniform cost-rank order 40 < 46; the
rem ---- band completes by rank: O35 after O17 (39 < 40), before O11
rem ---- (40 < 41); O44 closes the band after O42 (45 < 46); ALL-PARKED
rem ---- form plus the TWO flags-law DD conversions, one per ord; the
rem ---- SEG35C/SEG44C stub bytes retire in SEG27B; the @Op44_2c2b$qnv
rem ---- inert trio retires name-matched in EXT27AV (LINK-A provider;
rem ---- EXT27A's LINK-B-ONLY twin STAYS, the W3A law))
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_0000.ASM, D:\SKEL27\OBJ\O35_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_0000.OBJ echo FAIL ASM-O35_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_0360.ASM, D:\SKEL27\OBJ\O35_0360.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_0360.OBJ echo FAIL ASM-O35_0360 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_0850.ASM, D:\SKEL27\OBJ\O35_0850.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_0850.OBJ echo FAIL ASM-O35_0850 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_0BEB.ASM, D:\SKEL27\OBJ\O35_0BEB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_0BEB.OBJ echo FAIL ASM-O35_0BEB >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_0F79.ASM, D:\SKEL27\OBJ\O35_0F79.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_0F79.OBJ echo FAIL ASM-O35_0F79 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_135F.ASM, D:\SKEL27\OBJ\O35_135F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_135F.OBJ echo FAIL ASM-O35_135F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_174A.ASM, D:\SKEL27\OBJ\O35_174A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_174A.OBJ echo FAIL ASM-O35_174A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_1B17.ASM, D:\SKEL27\OBJ\O35_1B17.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_1B17.OBJ echo FAIL ASM-O35_1B17 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_20C0.ASM, D:\SKEL27\OBJ\O35_20C0.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_20C0.OBJ echo FAIL ASM-O35_20C0 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O35_215F.ASM, D:\SKEL27\OBJ\O35_215F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O35_215F.OBJ echo FAIL ASM-O35_215F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_0000.ASM, D:\SKEL27\OBJ\O44_0000.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_0000.OBJ echo FAIL ASM-O44_0000 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_03AC.ASM, D:\SKEL27\OBJ\O44_03AC.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_03AC.OBJ echo FAIL ASM-O44_03AC >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_0B6A.ASM, D:\SKEL27\OBJ\O44_0B6A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_0B6A.OBJ echo FAIL ASM-O44_0B6A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_0F4A.ASM, D:\SKEL27\OBJ\O44_0F4A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_0F4A.OBJ echo FAIL ASM-O44_0F4A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_1417.ASM, D:\SKEL27\OBJ\O44_1417.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_1417.OBJ echo FAIL ASM-O44_1417 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_1C24.ASM, D:\SKEL27\OBJ\O44_1C24.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_1C24.OBJ echo FAIL ASM-O44_1C24 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_2004.ASM, D:\SKEL27\OBJ\O44_2004.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_2004.OBJ echo FAIL ASM-O44_2004 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_2401.ASM, D:\SKEL27\OBJ\O44_2401.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_2401.OBJ echo FAIL ASM-O44_2401 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_2619.ASM, D:\SKEL27\OBJ\O44_2619.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_2619.OBJ echo FAIL ASM-O44_2619 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_2A1C.ASM, D:\SKEL27\OBJ\O44_2A1C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_2A1C.OBJ echo FAIL ASM-O44_2A1C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_2DFF.ASM, D:\SKEL27\OBJ\O44_2DFF.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_2DFF.OBJ echo FAIL ASM-O44_2DFF >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_30EA.ASM, D:\SKEL27\OBJ\O44_30EA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_30EA.OBJ echo FAIL ASM-O44_30EA >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_3444.ASM, D:\SKEL27\OBJ\O44_3444.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_3444.OBJ echo FAIL ASM-O44_3444 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_39BE.ASM, D:\SKEL27\OBJ\O44_39BE.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_39BE.OBJ echo FAIL ASM-O44_39BE >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\O44_39FB.ASM, D:\SKEL27\OBJ\O44_39FB.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\O44_39FB.OBJ echo FAIL ASM-O44_39FB >> D:\SKEL27.LOG
rem ---- the ord-55 megawire (ticket 006, org 20261022-1903): the TRUE
rem ---- TRIPLE, 10 DB-verbatim cells = 15,716/15,716 B, RSP all-ten-
rem ---- contiguous in target order, T3C2FD64 (the tail) LAST - the e8
rem ---- cross-cell displacements are valid ONLY all-ten-contiguous
rem ---- (doc sec 5.6 law: no subset wiring + boot); five BYTE SEGDEFs
rem ---- carry the odd starts (363/5ad/efd/acd/c2f); SEG55C anchor stub
rem ---- retires in SEG27B.ASM
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T000006A.ASM, D:\SKEL27\OBJ\T000006A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T000006A.OBJ echo FAIL ASM-T000006A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55B.ASM, D:\SKEL27\OBJ\T55B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55B.OBJ echo FAIL ASM-T55B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55C.ASM, D:\SKEL27\OBJ\T55C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55C.OBJ echo FAIL ASM-T55C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55D.ASM, D:\SKEL27\OBJ\T55D.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55D.OBJ echo FAIL ASM-T55D >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55E.ASM, D:\SKEL27\OBJ\T55E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55E.OBJ echo FAIL ASM-T55E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55F.ASM, D:\SKEL27\OBJ\T55F.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55F.OBJ echo FAIL ASM-T55F >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55G.ASM, D:\SKEL27\OBJ\T55G.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55G.OBJ echo FAIL ASM-T55G >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55H.ASM, D:\SKEL27\OBJ\T55H.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55H.OBJ echo FAIL ASM-T55H >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55I.ASM, D:\SKEL27\OBJ\T55I.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55I.OBJ echo FAIL ASM-T55I >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T3C2FD64.ASM, D:\SKEL27\OBJ\T3C2FD64.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T3C2FD64.OBJ echo FAIL ASM-T3C2FD64 >> D:\SKEL27.LOG
rem ---- the batch-3 wiring (p2-mass3 2026-10-23, ticket 002-task-wire-m16):
rem ---- ord-24 hub = 5 DB-verbatim cells [0x0000,0x0f6b) 3,947 EXACT
rem ---- (BYTE SEGDEFs at odd starts 575/d13); SEG24C cushion byte
rem ---- retires in SEG27A.ASM; the 8 hub PUBLICs land in the cells
rem ---- (lane 001). ord-31 = 5 cells [0x0000,0x0eb3) 3,763 EXACT
rem ---- (BYTE SEGDEFs at odd starts 3b7/5f9/995 per the T03B75F9/
rem ---- T05F9995 flips); SEG31C cushion byte retires in SEG27B.ASM.
rem ---- ord-28 head = 4 cells [0x0000,0x07ba) 1,978 target-true,
rem ---- linked BEFORE FD07BA (the render keeps its mid-segment
rem ---- census slot [0x07ba,...) standing); the SEG28C tail-four
rem ---- (TB9BCC6..TF9613C4) stay PARKED on the 993-B FD07BA
rem ---- re-author (g2-queue sec.1) - SEG28PAD stays (+2)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T000025C.ASM, D:\SKEL27\OBJ\T000025C.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T000025C.OBJ echo FAIL ASM-T000025C >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T025C575.ASM, D:\SKEL27\OBJ\T025C575.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T025C575.OBJ echo FAIL ASM-T025C575 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0575878.ASM, D:\SKEL27\OBJ\T0575878.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0575878.OBJ echo FAIL ASM-T0575878 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0878D13.ASM, D:\SKEL27\OBJ\T0878D13.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0878D13.OBJ echo FAIL ASM-T0878D13 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0D13F6B.ASM, D:\SKEL27\OBJ\T0D13F6B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0D13F6B.OBJ echo FAIL ASM-T0D13F6B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T000011A.ASM, D:\SKEL27\OBJ\T000011A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T000011A.OBJ echo FAIL ASM-T000011A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T011A3B7.ASM, D:\SKEL27\OBJ\T011A3B7.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T011A3B7.OBJ echo FAIL ASM-T011A3B7 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T03B75F9.ASM, D:\SKEL27\OBJ\T03B75F9.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T03B75F9.OBJ echo FAIL ASM-T03B75F9 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T05F9995.ASM, D:\SKEL27\OBJ\T05F9995.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T05F9995.OBJ echo FAIL ASM-T05F9995 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T0995EB3.ASM, D:\SKEL27\OBJ\T0995EB3.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T0995EB3.OBJ echo FAIL ASM-T0995EB3 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T00002E2.ASM, D:\SKEL27\OBJ\T00002E2.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T00002E2.OBJ echo FAIL ASM-T00002E2 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T02E2396.ASM, D:\SKEL27\OBJ\T02E2396.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T02E2396.OBJ echo FAIL ASM-T02E2396 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T39655E.ASM, D:\SKEL27\OBJ\T39655E.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T39655E.OBJ echo FAIL ASM-T39655E >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T55E7BA.ASM, D:\SKEL27\OBJ\T55E7BA.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T55E7BA.OBJ echo FAIL ASM-T55E7BA >> D:\SKEL27.LOG
rem ---- the ord-28 band+tail (ticket 002-task-wire28, org 20261023-0906):
rem ---- T7BAB9B = the [0x07ba,0x0b9b) band cell 993 B (WORD SEGDEF;
rem ---- retires FD07BA+SEG28PAD from the link) + tail-four TB9BCC6 299 B
rem ---- (BYTE SEGDEF, odd start 0xb9b) + TCC6D82 188 B + TD82F96 532 B +
rem ---- TF9613C4 1070 B = [0x0b9b,0x13c4) 2,089 B; chain closes
rem ---- 1,978+993+2,089 = 5,060 EXACT
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\T7BAB9B.ASM, D:\SKEL27\OBJ\T7BAB9B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\T7BAB9B.OBJ echo FAIL ASM-T7BAB9B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TB9BCC6.ASM, D:\SKEL27\OBJ\TB9BCC6.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TB9BCC6.OBJ echo FAIL ASM-TB9BCC6 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TCC6D82.ASM, D:\SKEL27\OBJ\TCC6D82.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TCC6D82.OBJ echo FAIL ASM-TCC6D82 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TD82F96.ASM, D:\SKEL27\OBJ\TD82F96.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TD82F96.OBJ echo FAIL ASM-TD82F96 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TF9613C4.ASM, D:\SKEL27\OBJ\TF9613C4.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TF9613C4.OBJ echo FAIL ASM-TF9613C4 >> D:\SKEL27.LOG
rem (ASM-SEG28PAD retired — the T7BAB9B band-cell cutover (ticket
rem 002-task-wire28, org 20261023-0906): the band ends exactly 0xb9b; no
rem pad slot remains in ord-28 — the SEG26PAD ruling precedent)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG27B.ASM, D:\SKEL27\OBJ\SEG27B.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG27B.OBJ echo FAIL ASM-SEG27B >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\PCM27.ASM, D:\SKEL27\OBJ\PCM27.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\PCM27.OBJ echo FAIL ASM-PCM27 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\G27FT.ASM, D:\SKEL27\OBJ\G27FT.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\G27FT.OBJ echo FAIL ASM-G27FT >> D:\SKEL27.LOG
rem (ZUM27 retired — MEIFUSE folds the table, g1-shaves 2026-10-22)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\DT27.ASM, D:\SKEL27\OBJ\DT27.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\DT27.OBJ echo FAIL ASM-DT27 >> D:\SKEL27.LOG
rem ---- cutover links: A = 25 pre-band physicals (gate artifact); ----
rem ---- B = 24 (the pre-band = 1-physical law evidence) ----
if not exist D:\SKEL27\S27LINK.GO echo S27-COMPILED >> D:\SKEL27.LOG
if not exist D:\SKEL27\S27LINK.GO goto done
:link
C:\BORLAND\BIN\TLNK71.EXE @D:\SKEL27\S27CUT-A.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\MAIN16.DLL echo FAIL LNK-A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TLNK71.EXE @D:\SKEL27\S27CUT-B.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\M16B.DLL echo FAIL LNK-B >> D:\SKEL27.LOG
echo S27-DONE >> D:\SKEL27.LOG
:done
exit
