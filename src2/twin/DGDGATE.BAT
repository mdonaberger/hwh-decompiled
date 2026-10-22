@echo off
echo DGTWIN-START > D:\TWIN.LOG
if not exist D:\TWIN\DGCMP.RSP echo NO-STAGE >> D:\TWIN.LOG
if not exist D:\TWIN\DGCMP.RSP goto done
if not exist D:\TWIN\OBJ md D:\TWIN\OBJ >nul
del D:\TWIN\OBJ\*.OBJ >nul
del D:\TWIN\*.EXE D:\TWIN\*.MAP >nul
rem ==== the ord-43 first twin link (dgroup-s1-boot 2026-10-21) ====
rem ==== 5 TUs, EXE app tuple, one cell (100-diagnostic law: 5 files) ====
C:\BORLAND\BIN\BCC.EXE @D:\TWIN\DGCMP.RSP >> D:\TWIN.LOG
if not exist D:\TWIN\OBJ\DGDDE.OBJ echo FAIL CC-DGDDE >> D:\TWIN.LOG
if not exist D:\TWIN\OBJ\DGDDS.OBJ echo FAIL CC-DGDDS >> D:\TWIN.LOG
if not exist D:\TWIN\OBJ\DGDDT.OBJ echo FAIL CC-DGDDT >> D:\TWIN.LOG
if not exist D:\TWIN\OBJ\DGREC.OBJ echo FAIL CC-DGREC >> D:\TWIN.LOG
if not exist D:\TWIN\OBJ\DGMAIN.OBJ echo FAIL CC-DGMAIN >> D:\TWIN.LOG
rem ==== the RTL 8.0 C0W (BCRTL8 source; the target's C0W _DATA renders
rem ==== Copyright 1995 + the 66-B CodeGuard block - stock C0WL.OBJ is the
rem ==== 6.5 drop and runs 66 B short, the boot-1/2 -0x42 root cause).
rem ==== cwd=D:\TWIN\INC so RULES.ASI resolves to the RTL8 COMMON16 set.
cd D:\TWIN\INC
C:\BORLAND\BIN\TASM.EXE /D__LARGE__ /D__WINDOWS__ D:\TWIN\SRC\C0WG.ASM, D:\TWIN\OBJ\C0W.OBJ >> D:\TWIN.LOG
cd D:\
if not exist D:\TWIN\OBJ\C0W.OBJ echo FAIL TASM-C0W >> D:\TWIN.LOG
rem ==== HH16-shaped skeleton link (S1 matrix OBJ order: C0WL, DGMAIN,
rem ==== DGDDE, DGDDS, DGDDT, DGREC; full staged DEF prices the DEF cell) ====
C:\BORLAND\BIN\TLNK71.EXE @D:\TWIN\DGH16.RSP >> D:\TWIN.LOG
if not exist D:\TWIN\DGH16.EXE echo FAIL LNK-H16 >> D:\TWIN.LOG
rem ==== UNLOCK-shaped skeleton link (C0WL, DGMAIN, DGREC; whole-TU
rem ==== absence of the DGD* set) ====
C:\BORLAND\BIN\TLNK71.EXE @D:\TWIN\DGUNL.RSP >> D:\TWIN.LOG
if not exist D:\TWIN\DGUNL.EXE echo FAIL LNK-UNL >> D:\TWIN.LOG
rem ==== DEF-cell fallbacks: P19S-verbatim two-line DEF (proven PC2 form);
rem ==== only needed if the full DEFs die with `Fatal: .def (n): Syntax
rem ==== error` — run anyway, the cells are cheap ====
C:\BORLAND\BIN\TLNK71.EXE @D:\TWIN\DGH16B.RSP >> D:\TWIN.LOG
if not exist D:\TWIN\DGH16B.EXE echo FAIL LNK-H16B >> D:\TWIN.LOG
C:\BORLAND\BIN\TLNK71.EXE @D:\TWIN\DGUNLB.RSP >> D:\TWIN.LOG
if not exist D:\TWIN\DGUNLB.EXE echo FAIL LNK-UNLB >> D:\TWIN.LOG
echo DGTWIN-DONE >> D:\TWIN.LOG
echo done > D:\TWIN\DGDONE.FLG
:done
exit
