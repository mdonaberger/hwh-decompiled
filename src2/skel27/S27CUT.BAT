@echo off
echo S27-START > D:\SKEL27.LOG
if not exist D:\SKEL27\S27CA.RSP echo NO-STAGE >> D:\SKEL27.LOG
if not exist D:\SKEL27\S27CA.RSP goto done
if not exist D:\SKEL27\OBJ md D:\SKEL27\OBJ >nul
del D:\SKEL27\OBJ\*.OBJ >nul
del D:\SKEL27\*.DLL D:\SKEL27\*.MAP >nul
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
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27STB.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\EXT27.OBJ echo FAIL CC-EXT27 >> D:\SKEL27.LOG
rem ---- band-span landings (band-span 2026-10-21): EC1354 = the ord-26
rem ---- module (census gid 0x10c8, slice 976 B), FD07BA = the ord-28
rem ---- module (gid 0x10d8, slice 988 B); own segments via -zCSEG26C /
rem ---- -zCSEG28C, the CMPWIN2 cells are the span evidence (968/1000)
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27EC.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\EC1354.OBJ echo FAIL CC-EC1354 >> D:\SKEL27.LOG
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27FD.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\FD07BA.OBJ echo FAIL CC-FD07BA >> D:\SKEL27.LOG
rem ---- the ord-50 farm landing (pq0e6e-farm 2026-10-22): the CMPWIN5
rem ---- literal-arms render (5,011 _TEXT, 68 EXTDEFs) lands its OWN
rem ---- physical SEG50C via -zCSEG50C (the S27EC/S27FD own-segment
rem ---- idiom); the 67 cross-segment callees resolve from the EXT27.CPP
rem ---- ord-50 stub block; NOT a band row (ord 27 arithmetic untouched)
C:\BORLAND\BIN\BCC.EXE @D:\SKEL27\S27PQ.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\PQ0E6E.OBJ echo FAIL CC-PQ0E6E >> D:\SKEL27.LOG
rem ---- DLL entry stub (phase-C SKELD shape) ----
C:\BORLAND\BIN\BCC.EXE -ml -WD -c -IC:\BORLAND\INCLUDE -zC_TEXT -oD:\SKEL27\OBJ\SKELD16.OBJ D:\SKEL27\SKELD27.C >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SKELD16.OBJ echo FAIL CC-SKELD16 >> D:\SKEL27.LOG
rem ==== the RTL 8.0 C0D (rtl8-adopt 2026-10-21): MAIN16.DLL's _DATA renders
rem ==== 'Copyright 1995' + the KERNEL/FREELIBRARY string trio (DGROUP
rem ==== 0x47/0x4e, iso re-read) = BCRTL8's C0D.ASM verbatim; stock C0DL.OBJ
rem ==== is the 6.5 drop ('Copyright 1994', no trio). cwd=D:\SKEL27\INC so
rem ==== RULES.ASI resolves to the staged RTL8 COMMON16 set (the twin law,
rem ==== DGDGATE.BAT); __LockDLL still resolves from the SKELD27.C stub.
cd D:\SKEL27\INC
C:\BORLAND\BIN\TASM.EXE /D__LARGE__ /D__WINDOWS__ D:\SKEL27\C0DG.ASM, D:\SKEL27\OBJ\C0D.OBJ >> D:\SKEL27.LOG
cd D:\
if not exist D:\SKEL27\OBJ\C0D.OBJ echo FAIL TASM-C0D >> D:\SKEL27.LOG
rem ---- TASM scaffold: cushions + the two seam/tail stubs + data ----
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\EXT27A.ASM, D:\SKEL27\OBJ\EXT27A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\EXT27A.OBJ echo FAIL ASM-EXT27A >> D:\SKEL27.LOG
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
rem ---- M4 chkstk swap (g1-chain 2026-10-22): the RTL8 H_CHKSTK.ASM real
rem ---- body (HCHK27G.ASM, the C0DG twin law) — cwd=D:\SKEL27\INC so
rem ---- RULES.ASI resolves to the staged RTL8 COMMON16 set
cd D:\SKEL27\INC
C:\BORLAND\BIN\TASM.EXE /ml /t /D__LARGE__ /D__WINDOWS__ D:\SKEL27\HCHK27G.ASM, D:\SKEL27\OBJ\H_CHKSTK.OBJ >> D:\SKEL27.LOG
cd D:\
if not exist D:\SKEL27\OBJ\H_CHKSTK.OBJ echo FAIL ASM-HCHK27G >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG27A.ASM, D:\SKEL27\OBJ\SEG27A.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG27A.OBJ echo FAIL ASM-SEG27A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG27AO.ASM, D:\SKEL27\OBJ\SEG27AO.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG27AO.OBJ echo FAIL ASM-SEG27AO >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG26PAD.ASM, D:\SKEL27\OBJ\SEG26PAD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG26PAD.OBJ echo FAIL ASM-SEG26PAD >> D:\SKEL27.LOG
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
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TUEB26.ASM, D:\SKEL27\OBJ\TUEB26.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TUEB26.OBJ echo FAIL ASM-TUEB26 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\TU1137.ASM, D:\SKEL27\OBJ\TU1137.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\TU1137.OBJ echo FAIL ASM-TU1137 >> D:\SKEL27.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\SKEL27\SEG28PAD.ASM, D:\SKEL27\OBJ\SEG28PAD.OBJ >> D:\SKEL27.LOG
if not exist D:\SKEL27\OBJ\SEG28PAD.OBJ echo FAIL ASM-SEG28PAD >> D:\SKEL27.LOG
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
C:\BORLAND\BIN\TLNK71.EXE @D:\SKEL27\S27CUT-A.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\MAIN16.DLL echo FAIL LNK-A >> D:\SKEL27.LOG
C:\BORLAND\BIN\TLNK71.EXE @D:\SKEL27\S27CUT-B.RSP >> D:\SKEL27.LOG
if not exist D:\SKEL27\M16B.DLL echo FAIL LNK-B >> D:\SKEL27.LOG
echo S27-DONE >> D:\SKEL27.LOG
:done
exit
