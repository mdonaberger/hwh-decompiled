@echo off
echo PROBE-START > D:\PROBE.LOG
if not exist D:\PROBE\SRC\PROBEFP.C echo NO-STAGE >> D:\PROBE.LOG
if not exist D:\PROBE\SRC\PROBEFP.C goto done
if not exist D:\PROBE\OBJ md D:\PROBE\OBJ >nul
del D:\PROBE\OBJ\*.OBJ >nul
del D:\PROBE\*.DLL D:\PROBE\*.MAP >nul
rem ==== 002-s1-fpprobe: WIN87EM alg=3 FP-patch isolation probe ====
rem ---- FP TU: BCC /Twd flavor (FILES.RSP family + explicit -f) ----
C:\BORLAND\BIN\BCC.EXE @D:\PROBE\PROBE.RSP >> D:\PROBE.LOG
if not exist D:\PROBE\OBJ\PROBEFP.OBJ echo FAIL CC-PROBEFP >> D:\PROBE.LOG
rem ---- TASM shape park (SHPTEXT; startup = C:\BORLAND\LIB\C0DL.OBJ) ----
C:\BORLAND\BIN\TASM.EXE /ml /t D:\PROBE\PROBESTB.ASM, D:\PROBE\OBJ\PROBESTB.OBJ >> D:\PROBE.LOG
if not exist D:\PROBE\OBJ\PROBESTB.OBJ echo FAIL ASM-PROBESTB >> D:\PROBE.LOG
rem ---- link /Twd + IMPORT.LIB + CWL.LIB + MATHWL.LIB + C0DL startup ----
rem ---- (002-r1: FIDRQQ/FIERQQ/FIWRQQ = CWL fpinit, F_FTOL@ = MATHWL) ----
C:\BORLAND\BIN\TLNK71.EXE @D:\PROBE\PROBELNK.RSP >> D:\PROBE.LOG
if not exist D:\PROBE\PROBE.DLL echo FAIL LNK-PROBE >> D:\PROBE.LOG
echo PROBE-DONE >> D:\PROBE.LOG
:done
exit
