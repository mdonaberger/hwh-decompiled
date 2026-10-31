@echo off
echo LOADER-START > D:\LOADER.LOG
rem DOS 8.3 WALL: every VM-pipeline name <=8.3 (recovery-window law) -
rem the 9-char LOADSHELL spelling is invisible to the guest (boot-1
rem finding: IF NOT EXIST D:\LOADSHELL\... never sees the staged RSP).
if not exist D:\LDSHELL\LDSHELL.RSP echo NO-STAGE >> D:\LOADER.LOG
if not exist D:\LDSHELL\LDSHELL.RSP goto done
if not exist D:\LDSHELL\OBJ md D:\LDSHELL\OBJ >nul
if not exist D:\LDSHELL\MAP md D:\LDSHELL\MAP >nul
del D:\LDSHELL\OBJ\*.OBJ >nul
del D:\LDSHELL\MAP\*.MAP >nul
del D:\LDSHELL\*.EXE >nul
rem ---- loader-shell compile (SKELW.C proven tuple: -ml -W -c) ----
C:\BORLAND\BIN\BCC.EXE -ml -W -c -IC:\BORLAND\INCLUDE -oD:\LDSHELL\OBJ\LDSHELL.OBJ D:\LDSHELL\LDSHELL.C >> D:\LOADER.LOG
if not exist D:\LDSHELL\OBJ\LDSHELL.OBJ echo FAIL CC >> D:\LOADER.LOG
rem ---- link: C0WL + IMPORT (LoadLibrary/GetProcAddress/FreeLibrary) ----
C:\BORLAND\BIN\TLNK71.EXE @D:\LDSHELL\LDSHELL.RSP >> D:\LOADER.LOG
if not exist D:\LDSHELL\LDSHELL.EXE echo FAIL LNK >> D:\LOADER.LOG
echo LOADER-DONE >> D:\LOADER.LOG
:done
exit
