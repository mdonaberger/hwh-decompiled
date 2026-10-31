@echo off
echo CMPWIN5-START > D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\CMPW5E1.RSP echo NO-STAGE >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\CMPW5E1.RSP goto done
if not exist D:\CMPWIN5\OBJ md D:\CMPWIN5\OBJ >nul
if not exist D:\CMPWIN5\PROBE md D:\CMPWIN5\PROBE >nul
del D:\CMPWIN5\OBJ\*.OBJ >nul
del D:\CMPWIN5\PROBE\*.OBJ >nul
rem ==== CMPWIN5 (2026-10-22): the 8 COLLAPSED re-renders (skeleton-
rem ==== comment root) + the ord37 six (static-decl root), per
rem ==== collapse-rerenders 2026-10-22. EH(-Vf) vs app(-Vs) class split
rem ==== mirrors CMPWIN4; -w-par everywhere; <=23 units/RSP; NO -WS;
rem ==== NO LINK (compile-only). The M3 probe cell rides the SAME boot
rem ==== (eh-td-decision sec.6-M3): TASM assembles M3PROBE.ASM in-gate
rem ==== (the DT27 /ml /t precedent); the FIXUPP census runs host-side.
rem ---- CMPW5E1.RSP: EH(-Vf) (9 TUs)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN5\CMPW5E1.RSP >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\OK1417.OBJ echo FAIL CC-OK1417 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\OH02EA.OBJ echo FAIL CC-OH02EA >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\PM0280.OBJ echo FAIL CC-PM0280 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\PQ0E6E.OBJ echo FAIL CC-PQ0E6E >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\OO2F79.OBJ echo FAIL CC-OO2F79 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\OM22E2.OBJ echo FAIL CC-OM22E2 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\NX133D.OBJ echo FAIL CC-NX133D >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\OP39BE.OBJ echo FAIL CC-OP39BE >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\LE0280.OBJ echo FAIL CC-LE0280 >> D:\CMPWIN5.LOG
rem ---- CMPW5A1.RSP: app(-Vs) (5 TUs)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN5\CMPW5A1.RSP >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\LF06C5.OBJ echo FAIL CC-LF06C5 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\LG0A16.OBJ echo FAIL CC-LG0A16 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\LJ0D84.OBJ echo FAIL CC-LJ0D84 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\LK1120.OBJ echo FAIL CC-LK1120 >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\OBJ\LP1E0F.OBJ echo FAIL CC-LP1E0F >> D:\CMPWIN5.LOG
rem ---- the M3 probe cell (TASM, the DT27 /ml /t precedent)
C:\BORLAND\BIN\TASM.EXE /ml /t D:\CMPWIN5\M3PROBE.ASM, D:\CMPWIN5\PROBE\M3PROBE.OBJ >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\PROBE\M3PROBE.OBJ echo FAIL ASM-M3PROBE >> D:\CMPWIN5.LOG
rem ---- M3 boot-2 cells: the probe definer stub + the throwaway probe
rem ---- NE (probe-only, NOT the band link; closes the additive-flag
rem ---- question at NE level). Soft cells - no FAIL vocabulary; the
rem ---- outcome reads from the M3PROBE-NE markers / TLINK lines.
C:\BORLAND\BIN\TASM.EXE /ml /t D:\CMPWIN5\M3PDEF.ASM, D:\CMPWIN5\PROBE\M3PDEF.OBJ >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\PROBE\M3PDEF.OBJ echo FAIL ASM-M3PDEF >> D:\CMPWIN5.LOG
C:\BORLAND\BIN\TLNK71.EXE /Twd /c D:\CMPWIN5\PROBE\M3PROBE.OBJ+D:\CMPWIN5\PROBE\M3PDEF.OBJ, D:\CMPWIN5\PROBE\M3PROBE.DLL >> D:\CMPWIN5.LOG
if exist D:\CMPWIN5\PROBE\M3PROBE.DLL echo M3PROBE-NE-OK >> D:\CMPWIN5.LOG
if not exist D:\CMPWIN5\PROBE\M3PROBE.DLL echo M3PROBE-NE-SKIP >> D:\CMPWIN5.LOG
echo CMPWIN5-DONE >> D:\CMPWIN5.LOG
:done
exit
