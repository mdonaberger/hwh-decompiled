@echo off
echo CMPWIN7-START > D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\CMPW7T3Z.RSP echo NO-STAGE >> D:\CMPWIN7.LOG
if not exist D:\CMPWIN7\CMPW7T3Z.RSP goto done
if not exist D:\CMPWIN7\OBJ md D:\CMPWIN7\OBJ >nul
del D:\CMPWIN7\OBJ\*.OBJ >nul
rem ==== CMPWIN7 (2026-10-27): the ord-53 band-ladder TRANCHE 1
rem ==== (ticket 009-m16-ladder, lane BccLadder): the 1732-cell
rem ==== vendor module family at the shared Times seat 0x3cfc.
rem ==== SIX rows in one boot (the TU48 A/B pattern, scaled): the
rem ==== seat owner (Z: Times 8B DGROUP _DATA), three code TUs
rem ==== (A/B/C: fn1/fn2/fn3+fn4, -zCSEG53C -zR_DATA, 0-len _DATA
rem ==== anchors), two data TUs (D/E: run1/run2, -zRSEG53C).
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
echo CMPWIN7-DONE >> D:\CMPWIN7.LOG
:done
exit
