@echo off
echo S2B-START > D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\S2BD.ASM echo NO-STAGE >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\S2BD.ASM goto done
if not exist D:\S2BPROBE\OBJ md D:\S2BPROBE\OBJ >nul
del D:\S2BPROBE\OBJ\*.OBJ >nul
del D:\S2BPROBE\*.DLL D:\S2BPROBE\*.MAP >nul
rem ==== 004-s2bprobe: the 37 DW SEG rows' EMITTABLE-vs-TU-ONLY probe ====
rem ---- six isolated TASM cells: one construct per file (+ the     ----
rem ---- control alone) so a TASM rejection of one spelling cannot  ----
rem ---- kill the others' data or the run-validity control          ----
C:\BORLAND\BIN\TASM.EXE /ml /t D:\S2BPROBE\S2BD.ASM, D:\S2BPROBE\OBJ\S2BD.OBJ >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\OBJ\S2BD.OBJ echo FAIL ASM-S2BD >> D:\S2BPROBE.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\S2BPROBE\S2BG.ASM, D:\S2BPROBE\OBJ\S2BG.OBJ >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\OBJ\S2BG.OBJ echo FAIL ASM-S2BG >> D:\S2BPROBE.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\S2BPROBE\S2BM.ASM, D:\S2BPROBE\OBJ\S2BM.OBJ >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\OBJ\S2BM.OBJ echo FAIL ASM-S2BM >> D:\S2BPROBE.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\S2BPROBE\S2BS.ASM, D:\S2BPROBE\OBJ\S2BS.OBJ >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\OBJ\S2BS.OBJ echo FAIL ASM-S2BS >> D:\S2BPROBE.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\S2BPROBE\S2BH.ASM, D:\S2BPROBE\OBJ\S2BH.OBJ >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\OBJ\S2BH.OBJ echo FAIL ASM-S2BH >> D:\S2BPROBE.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\S2BPROBE\S2BP.ASM, D:\S2BPROBE\OBJ\S2BP.OBJ >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\OBJ\S2BP.OBJ echo FAIL ASM-S2BP >> D:\S2BPROBE.LOG
rem ---- the measurement link (pass-1 style; single link, no      ----
rem ---- sacrificial pass - construct #12 lives in RECPRBP, not   ----
rem ---- here, so no fatal is expected)                           ----
C:\BORLAND\BIN\TLNK71.EXE @D:\S2BPROBE\S2BLNK.RSP >> D:\S2BPROBE.LOG
if not exist D:\S2BPROBE\S2B.DLL echo FAIL LNK-S2B >> D:\S2BPROBE.LOG
echo S2B-DONE >> D:\S2BPROBE.LOG
:done
exit
