@echo off
echo CMPWIN7-START > D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\CMPW7T3Z.RSP echo NO-STAGE >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\CMPW7T3Z.RSP goto done
if not exist D:\CMPWIN7\OBJ md D:\CMPWIN7\OBJ >nul
del D:\CMPWIN7\OBJ\*.OBJ >nul
rem ==== CMPWIN7 (2026-10-27): the ord-53 band-ladder TRANCHE 1+2
rem ==== (ticket 009-m16-ladder, lane BccLadder): the 1732-cell
rem ==== vendor module family at the shared Times seat 0x3cfc plus
rem ==== the 19B9-cell family (same seat, same tuple classes).
rem ==== ELEVEN rows in one boot (the TU48 A/B pattern, scaled): the
rem ==== seat owner (Z: Times 8B DGROUP _DATA), six code TUs
rem ==== (A/B/C: the 1732 fns; F/G/H: the 19B9 fns f4'/f5+f6/f7,
rem ==== -zCSEG53C -zR_DATA, 0-len _DATA anchors), four data TUs
rem ==== (D/E: run1/run2; I/J/K: run3/run4/tail, -zRSEG53C).
rem ==== Tuple law: the pilot's app tuple with -O- (the vendor
rem ==== unmerged-arms law) and -u- (the sTimes3CFC PUBDEF spell).
rem ==== The open species rows (the fd-0x46 pair + the 2-B loc5
rem ==== slots) are gate-measured at o53_ladder_gate.py - the pair
rem ==== dw-form and the 4-B slot form are this boot's A-side.
rem ---- CMPW7T3Z.RSP: the seat owner
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3Z.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32Z.OBJ echo FAIL CC-O53T32Z >> D:\CMPWIN7.LOG
rem ---- CMPW7T3A.RSP: fn1 code TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3A.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32A.OBJ echo FAIL CC-O53T32A >> D:\CMPWIN7.LOG
rem ---- CMPW7T3B.RSP: fn2 code TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3B.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32B.OBJ echo FAIL CC-O53T32B >> D:\CMPWIN7.LOG
rem ---- CMPW7T3C.RSP: fn3+fn4 code TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3C.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32C.OBJ echo FAIL CC-O53T32C >> D:\CMPWIN7.LOG
rem ---- CMPW7T3D.RSP: run1 data TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3D.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32D.OBJ echo FAIL CC-O53T32D >> D:\CMPWIN7.LOG
rem ---- CMPW7T3E.RSP: run2 data TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3E.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32E.OBJ echo FAIL CC-O53T32E >> D:\CMPWIN7.LOG
rem ---- CMPW7T3F.RSP: 19B9 f4' code TU (the dtor)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3F.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32F.OBJ echo FAIL CC-O53T32F >> D:\CMPWIN7.LOG
rem ---- CMPW7T3I.RSP: 19B9 run3 data TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3I.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32I.OBJ echo FAIL CC-O53T32I >> D:\CMPWIN7.LOG
rem ---- CMPW7T3G.RSP: 19B9 f5+f6 code TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3G.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32G.OBJ echo FAIL CC-O53T32G >> D:\CMPWIN7.LOG
rem ---- CMPW7T3J.RSP: 19B9 run4 data TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3J.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32J.OBJ echo FAIL CC-O53T32J >> D:\CMPWIN7.LOG
rem ---- CMPW7T3H.RSP: 19B9 f7 code TU
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3H.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32H.OBJ echo FAIL CC-O53T32H >> D:\CMPWIN7.LOG
rem ---- CMPW7T3K.RSP: 19B9 tail data TU (the fn table)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN7\CMPW7T3K.RSP >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\OBJ\O53T32K.OBJ echo FAIL CC-O53T32K >> D:\CMPWIN7.LOG
echo CMPWIN7-DONE >> D:\CMPWIN7.LOG
:done
exit
