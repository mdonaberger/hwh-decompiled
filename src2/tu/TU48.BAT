@echo off
echo TU48-START > D:\TU48.LOG
if not exist D:\TU48\SRC\TU48P.C echo NO-STAGE >> D:\TU48.LOG
if not exist D:\TU48\SRC\TU48P.C goto done
if not exist D:\TU48\OBJ md D:\TU48\OBJ >nul
del D:\TU48\OBJ\*.OBJ >nul
del D:\TU48\*.DLL D:\TU48\*.MAP >nul
rem ==== 003-tuscope: the ord-48 +18 in-frame-temp probe (one source, ====
rem ---- four flag rows; renames via -DTUV* keep the publics distinct ----
rem ---- so all four OBJs link side by side in ONE pass-1 link)       ----
C:\BORLAND\BIN\BCC.EXE @D:\TU48\TU48P.RSP >> D:\TU48.LOG
if not exist D:\TU48\OBJ\TU48P.OBJ echo FAIL CC-TU48P >> D:\TU48.LOG
C:\BORLAND\BIN\BCC.EXE @D:\TU48\TU48Z.RSP >> D:\TU48.LOG
if not exist D:\TU48\OBJ\TU48Z.OBJ echo FAIL CC-TU48Z >> D:\TU48.LOG
C:\BORLAND\BIN\BCC.EXE @D:\TU48\TU48O.RSP >> D:\TU48.LOG
if not exist D:\TU48\OBJ\TU48O.OBJ echo FAIL CC-TU48O >> D:\TU48.LOG
C:\BORLAND\BIN\BCC.EXE @D:\TU48\TU48G.RSP >> D:\TU48.LOG
if not exist D:\TU48\OBJ\TU48G.OBJ echo FAIL CC-TU48G >> D:\TU48.LOG
rem ---- the measurement link (pass-1 style; single link, C0DL +      ----
rem ---- CWL/MATHWL resolve F_CHKSTK@/F_FTOL@/the FI*RQQ family)      ----
C:\BORLAND\BIN\TLNK71.EXE @D:\TU48\TU48LNK.RSP >> D:\TU48.LOG
if not exist D:\TU48\TU48.DLL echo FAIL LNK-TU48 >> D:\TU48.LOG
echo TU48-DONE >> D:\TU48.LOG
:done
exit
