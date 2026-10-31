@echo off
echo RECPRB-START > D:\RECPRB.LOG
if not exist D:\RECPRB\SRC\RECPRBC.C echo NO-STAGE >> D:\RECPRB.LOG
if not exist D:\RECPRB\SRC\RECPRBC.C goto done
if not exist D:\RECPRB\OBJ md D:\RECPRB\OBJ >nul
del D:\RECPRB\OBJ\*.OBJ >nul
del D:\RECPRB\*.DLL D:\RECPRB\*.MAP >nul
rem ==== 004-record-probe: OMF emission-form isolation probe ====
rem ---- TASM form cells (RECPRBP is sacrificial: compiled here, ----
rem ---- linked only in pass 2)                                  ----
C:\BORLAND\BIN\TASM.EXE /ml /t D:\RECPRB\RECPRBA.ASM, D:\RECPRB\OBJ\RECPRBA.OBJ >> D:\RECPRB.LOG
if not exist D:\RECPRB\OBJ\RECPRBA.OBJ echo FAIL ASM-RECPRBA >> D:\RECPRB.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\RECPRB\RECPRBB.ASM, D:\RECPRB\OBJ\RECPRBB.OBJ >> D:\RECPRB.LOG
if not exist D:\RECPRB\OBJ\RECPRBB.OBJ echo FAIL ASM-RECPRBB >> D:\RECPRB.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\RECPRB\RECPRBD.ASM, D:\RECPRB\OBJ\RECPRBD.OBJ >> D:\RECPRB.LOG
if not exist D:\RECPRB\OBJ\RECPRBD.OBJ echo FAIL ASM-RECPRBD >> D:\RECPRB.LOG
C:\BORLAND\BIN\TASM.EXE /ml /t D:\RECPRB\RECPRBP.ASM, D:\RECPRB\OBJ\RECPRBP.OBJ >> D:\RECPRB.LOG
if not exist D:\RECPRB\OBJ\RECPRBP.OBJ echo FAIL ASM-RECPRBP >> D:\RECPRB.LOG
rem ---- BCC A/B cell ----
C:\BORLAND\BIN\BCC.EXE @D:\RECPRB\RECPRB.RSP >> D:\RECPRB.LOG
if not exist D:\RECPRB\OBJ\RECPRBC.OBJ echo FAIL CC-RECPRBC >> D:\RECPRB.LOG
rem ---- pass 1: the measurement link (no RECPRBP) ----
C:\BORLAND\BIN\TLNK71.EXE @D:\RECPRB\RECLNK.RSP >> D:\RECPRB.LOG
if not exist D:\RECPRB\RECPRB.DLL echo FAIL LNK-RECPRB >> D:\RECPRB.LOG
rem ---- pass 2: the sacrificial PTR32 link.  EXPECTED to fail per the ----
rem ---- M3 law (DD OFFSET farExt renders FIXUPP32 0x9D).  Either way  ----
rem ---- pass 1's outputs are already on disk.                         ----
C:\BORLAND\BIN\TLNK71.EXE @D:\RECPRB\RECLNK2.RSP >> D:\RECPRB.LOG
if not exist D:\RECPRB\RECPRB2.DLL echo EXPECTED-FAIL LNK2-PTR32 >> D:\RECPRB.LOG
echo RECPRB-DONE >> D:\RECPRB.LOG
:done
exit
