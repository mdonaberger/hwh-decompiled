@echo off
echo CMPWIN2-START > D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\CMPW2E.RSP echo NO-STAGE >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\CMPW2E.RSP goto done
if not exist D:\CMPWIN2\OBJ md D:\CMPWIN2\OBJ >nul
del D:\CMPWIN2\OBJ\*.OBJ >nul
rem ==== CMPWIN2 (rtl8-adopt 2026-10-21): the five varargs/EH re-renders
rem ==== (window E-tuple, the session-4 rows are the A-side), the two
rem ==== must-hold determinism rows (TT025C app / MC3A0 WS), the GA0048
rem ==== -Vs re-price (BAND tuple -zCSEG27, no -w-par), and the staged
rem ==== probe rows V1/V2/V3/E2/V5/V5B (varargs-fix sec.4) as separate
rem ==== -o cells. ONE BOOT, MANY CELLS - never a band boot per cell.
rem ---- the five re-renders (-Vf, window E-tuple) ----
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2E.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\FD07BA.OBJ echo FAIL CC-FD07BA >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EB0B10.OBJ echo FAIL CC-EB0B10 >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EC1354.OBJ echo FAIL CC-EC1354 >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\ED1814.OBJ echo FAIL CC-ED1814 >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EG1CA2.OBJ echo FAIL CC-EG1CA2 >> D:\CMPWIN2.LOG
rem ---- must-hold determinism rows ----
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2T.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\TT025C.OBJ echo FAIL CC-TT025C >> D:\CMPWIN2.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2W.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\MC3A0.OBJ echo FAIL CC-MC3A0 >> D:\CMPWIN2.LOG
rem ---- GA0048 -Vs re-price (band tuple: -zCSEG27, no -w-par) ----
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2G.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\GA0048VS.OBJ echo FAIL CC-GA0048VS >> D:\CMPWIN2.LOG
rem ---- probe rows (each its own -o cell; A-sides are the five above) ----
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2V1.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EB0B1V1.OBJ echo FAIL CC-EB0B1V1 >> D:\CMPWIN2.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2V2.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EG1CAV2.OBJ echo FAIL CC-EG1CAV2 >> D:\CMPWIN2.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2V3.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EB0B1V3.OBJ echo FAIL CC-EB0B1V3 >> D:\CMPWIN2.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2E2.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\EC135E2.OBJ echo FAIL CC-EC135E2 >> D:\CMPWIN2.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2V5.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\FD07BV5.OBJ echo FAIL CC-FD07BV5 >> D:\CMPWIN2.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN2\CMPW2V5B.RSP >> D:\CMPWIN2.LOG
if not exist D:\CMPWIN2\OBJ\ED181V5.OBJ echo FAIL CC-ED181V5 >> D:\CMPWIN2.LOG
echo CMPWIN2-DONE >> D:\CMPWIN2.LOG
:done
exit
