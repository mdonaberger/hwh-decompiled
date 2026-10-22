@echo off
echo BC5M1-START > D:\BC5M1.LOG
if not exist E:\BCC.EXE echo NO-BC5 >> D:\BC5M1.LOG
if not exist D:\BC5M1\SRC\GA0048.CPP echo NO-STAGE >> D:\BC5M1.LOG
if not exist E:\BCC.EXE goto done
if not exist D:\BC5M1\SRC\GA0048.CPP goto done
del D:\BC5M1\OBJ\*.OBJ >nul
rem ==== M1 (eh-td-decision 2026-10-21 section 6, cell M1): BC 5.02
rem ==== codegen form-match. BCC.EXE from plain DOS (32rtm/DPMI).
rem ==== M1-A: GA0048 under the app-band tuple (-Vs arms EH).
E:\BCC.EXE @D:\BC5M1\BC5M1A.RSP >> D:\BC5M1.LOG
if not exist D:\BC5M1\OBJ\GA0048.OBJ echo FAIL CC-GA0048 >> D:\BC5M1.LOG
rem ==== M1-B: GA04C4 (+#include MNE075A.CPP payload staged beside it,
rem ==== the L1 include law). Format-arming T4 rides this TU.
E:\BCC.EXE @D:\BC5M1\BC5M1B.RSP >> D:\BC5M1.LOG
if not exist D:\BC5M1\OBJ\GA04C4.OBJ echo FAIL CC-GA04C4 >> D:\BC5M1.LOG
echo BC5M1-DONE >> D:\BC5M1.LOG
:done
exit
