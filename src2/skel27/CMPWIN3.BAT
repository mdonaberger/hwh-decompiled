@echo off
echo CMPWIN3-START > D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\CMPW3F.RSP echo NO-STAGE >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\CMPW3F.RSP goto done
if not exist D:\CMPWIN3\OBJ md D:\CMPWIN3\OBJ >nul
del D:\CMPWIN3\OBJ\*.OBJ >nul
rem ==== CMPWIN3 (band-span 2026-10-21): the ords 26/28 landing probes
rem ==== (FD07BA trim / EC1354 landing tuples) + the additive-store
rem ==== conversions (GB07E5, PSC1594, GE160C, PSD1706 on the band
rem ==== tuple) + the TT025C determinism must-hold. ONE BOOT, MANY
rem ==== CELLS - never a band boot per cell.
rem ---- landing tuples (the S27FD/S27EC cells verbatim, CMPWIN3 paths)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN3\CMPW3F.RSP >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\FD07BA.OBJ echo FAIL CC-FD07BA >> D:\CMPWIN3.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN3\CMPW3E.RSP >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\EC1354.OBJ echo FAIL CC-EC1354 >> D:\CMPWIN3.LOG
rem ---- additive conversions (band tuple, separate -o cells)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN3\CMPW3B.RSP >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\GB07E5.OBJ echo FAIL CC-GB07E5 >> D:\CMPWIN3.LOG
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN3\CMPW3P.RSP >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\PSC1594.OBJ echo FAIL CC-PSC1594 >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\GE160C.OBJ echo FAIL CC-GE160C >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\PSD1706.OBJ echo FAIL CC-PSD1706 >> D:\CMPWIN3.LOG
rem ---- determinism must-hold
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN3\CMPW3T.RSP >> D:\CMPWIN3.LOG
if not exist D:\CMPWIN3\OBJ\TT025C.OBJ echo FAIL CC-TT025C >> D:\CMPWIN3.LOG
echo CMPWIN3-DONE >> D:\CMPWIN3.LOG
:done
exit
