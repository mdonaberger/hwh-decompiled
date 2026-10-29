@echo off
echo CMPWIN6-START > D:\CMPWIN6.LOG
if not exist D:\CMPWIN6\CMPW6T25.RSP echo NO-STAGE >> D:\CMPWIN6.LOG
if not exist D:\CMPWIN6\CMPW6T25.RSP goto done
if not exist D:\CMPWIN6\OBJ md D:\CMPWIN6\OBJ >nul
del D:\CMPWIN6\OBJ\*.OBJ >nul
rem ==== CMPWIN6 (2026-10-27): the ord-53 band-ladder PILOT.  Boot-3
rem ==== measured: vt stores = the vendor form under the C v2 far-const
rem ==== assignment; fn3 = 288 B exact; the -33 B delta = fn1's test
rem ==== shape (re-cmp instead of or ax,dx), fn2's branch polarity,
rem ==== and fn4's arms FOLDED under both -O and -O- (the vendor's ten
rem ==== unmerged arms need inline asm - the ioerror.cas precedent).
rem ==== FOUR rows in one boot (the TU48 A/B pattern): main -O control,
rem ==== -O- with the v3 shape fixes, -O- no-Vs (the pop-cx vs
rem ==== add-sp cleanup isolate), and the fn4 inline-asm variant.
rem ---- CMPW6T25.RSP: main -O control
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN6\CMPW6T25.RSP >> D:\CMPWIN6.LOG
if not exist D:\CMPWIN6\OBJ\O53T25C.OBJ echo FAIL CC-O53T25C >> D:\CMPWIN6.LOG
rem ---- CMPW6TO.RSP: -O-, v3 shape fixes
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN6\CMPW6TO.RSP >> D:\CMPWIN6.LOG
if not exist D:\CMPWIN6\OBJ\O53T25CO.OBJ echo FAIL CC-O53T25CO >> D:\CMPWIN6.LOG
rem ---- CMPW6TA.RSP: -O-, the fn4 inline-asm source + the fn1 asm-alloc
rem ---- block (boot-4 measured: the only fn1 deltas = pop-cx cleanup +
rem ---- jne/jmp tail-branch; the block = byte-exact by construction)
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN6\CMPW6TA.RSP >> D:\CMPWIN6.LOG
if not exist D:\CMPWIN6\OBJ\O53T25A.OBJ echo FAIL CC-O53T25A >> D:\CMPWIN6.LOG
rem ---- CMPW6TC.RSP: BOOT-13 isolate row - -O-, no -Vs, the corridor-
rem ---- ported O53T25C source (readout 033).  Lattice: CB vs A LEDATA
rem ---- = transcription check (same flags, same code text), CO vs CB
rem ---- = the -Vs delta, C vs CO = the -O delta.
C:\BORLAND\BIN\BCC.EXE @D:\CMPWIN6\CMPW6TC.RSP >> D:\CMPWIN6.LOG
if not exist D:\CMPWIN6\OBJ\O53T25CB.OBJ echo FAIL CC-O53T25CB >> D:\CMPWIN6.LOG
echo CMPWIN6-DONE >> D:\CMPWIN6.LOG
:done
exit
