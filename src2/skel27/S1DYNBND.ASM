; S1DYNBIND.ASM - MAIN16.DLL ord-1 cell [0x1052,0x14b6) (1,124 B of
; 24,581; seg-1 spine manifest lane 5 "s1-dynbind-initet", ticket 001,
; org run 20261023-1136). DB-verbatim from the target image (the
; T00E8A2D law: 0FFh literal form; law comments on every non-obvious
; row). 13 fn heads; the tail fn at 0x13c1 straddles into lane 6 at the
; 0x14b6 seam (it splits the les at 0x14b5 mid-instruction - no fixup
; there; lane 6's cell opens with the operand bytes fc 8b 46 06).
;
; CONTENT: the Borland EHINST Global*-binder (GetModuleHandle("KERNEL")
; + GetProcAddress x5 for GlobalAlloc/GlobalFree/GlobalLock/
; GlobalUnlock/GlobalHandle, results to DGROUP 0x50a2..0x50b4, failure
; strings "Failure to find GlobalAlloc... in EHINST" @0x3fc1/0x3fea),
; the five BIND wrappers, the EH block allocators, the C++ EH-reg
; builder (0x120a) and the EntryTable family (0x127d/0x1344) + the
; ioctl/isatty head (0x13c1 straddle). Zero publics (internal CRT; the
; in-seg callers ride rel16 self-resolution).
;
; FIXUPS (target lane 5 = 10 records):
;   6x st3 import KEPT as real CALL FAR PTR rows - the C0DG boot-proven
;      IMPORT.LIB path (extrn GETMODULEHANDLE/GETPROCADDRESS:FAR).
;      NE record soffs 0x1060/0x1078/0x108b/0x109e/0x10b1/0x10c4 (the
;      9a opcodes sit one byte earlier, 0x105f/0x1077/... - the soff
;      names the operand). TLINK writes ff ff 00 00 = target image
;      bytes; record parity comes free, zero G2 debt.
;   4x G2 RECORD DEBTS (image-verbatim literals; the records file on
;      the G2 ledger - the EH-reg builder patches two seg55 far
;      pointers through imm16 sites):
;        DEBT st2-add (55,0x0060) @0x1228   DEBT st5 (55,0x0060) @0x122e
;        DEBT st2-add (55,0x01b9) @0x1237   DEBT st5 (55,0x01b9) @0x123d
;      st5 span-4 quirk (fixdiff convention): the record's span overlaps
;      2 following bytes; the loader patches the low half only.
;
; LAWS: L8 (TLINK's lcall rewrite keys on the 9a/ea opcode - the
; 0e e8 / 90 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, and their rel16 self-resolves at every link);
; L9 (image parity: no frame-0 conversions attempted - literals + G2
; debts); R5 n/a (no pre-bound 9a table slots in this range).
;
; DGROUP anchors (raw literals; DGROUP is raw-0-equal, no fixups): the
; string park DG3F76T territory (landed): 0x3f7e "KERNEL", 0x3f85
; "GlobalAlloc", 0x3f91 "GlobalFree", 0x3f9c "GlobalLock", 0x3fa7
; "GlobalUnlock", 0x3fb4 "GlobalHandle"; block heads 0x3f76/0x3f78/
; 0x3f5a/0x3f5c.
;
; WIRING (CEO applies; lane 001 manifest): WORD SEGDEF (0x1052 even -
; the TLINK pad law: no pad, chain arrives even). _TEXT append order =
; after the last lane-4 cell, before lane 6 (S1STR2). Interim position
; in today's scaffold chain: immediately after EXT27.OBJ in
; S27CUT-A.RSP (extends the chain; every downstream near call
; re-resolves; the cell stays inert until its real callers land).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x1052,0x14b6).  Compile: TASM /ml /t (see S27CUT.BAT lane line).
; MINTS 092-mintall16 (fn=1, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op1_11d7$qnv@0x185 (iso-true 0001:11d7)

        .286

        EXTRN   GETMODULEHANDLE:FAR
        EXTRN   GETPROCADDRESS:FAR

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT
        PUBLIC  @Op1_11d7$qnv

F1052_EHBIND:
        DB 45h,55h,8bh,0ech,83h,0ech,02h,56h,57h,1eh,68h,7eh,3fh ; 0x1052
        CALL    FAR PTR GETMODULEHANDLE
; 0x105f 9a +st3 import KERNEL!47=GETMODULEHANDLE EMITTED (IMPORT.LIB; linker operand = target image)
        DB 89h,46h,0feh,83h,7eh,0feh,00h,75h,03h,0e9h,94h,00h,0ffh,76h,0feh,1eh ; 0x1064
        DB 68h,85h,3fh                                      ; 0x1074
        CALL    FAR PTR GETPROCADDRESS
; 0x1077 9a +st3 import KERNEL!50=GETPROCADDRESS EMITTED (IMPORT.LIB; linker operand = target image)
        DB 89h,16h,0a4h,50h,0a3h,0a2h,50h,0ffh,76h,0feh,1eh,68h,91h,3fh ; 0x107c
        CALL    FAR PTR GETPROCADDRESS
; 0x108a 9a +st3 import KERNEL!50=GETPROCADDRESS EMITTED (IMPORT.LIB; linker operand = target image)
        DB 89h,16h,0a8h,50h,0a3h,0a6h,50h,0ffh,76h,0feh,1eh,68h,9ch,3fh ; 0x108f
        CALL    FAR PTR GETPROCADDRESS
; 0x109d 9a +st3 import KERNEL!50=GETPROCADDRESS EMITTED (IMPORT.LIB; linker operand = target image)
        DB 89h,16h,0ach,50h,0a3h,0aah,50h,0ffh,76h,0feh,1eh,68h,0a7h,3fh ; 0x10a2
        CALL    FAR PTR GETPROCADDRESS
; 0x10b0 9a +st3 import KERNEL!50=GETPROCADDRESS EMITTED (IMPORT.LIB; linker operand = target image)
        DB 89h,16h,0b0h,50h,0a3h,0aeh,50h,0ffh,76h,0feh,1eh,68h,0b4h,3fh ; 0x10b5
        CALL    FAR PTR GETPROCADDRESS
; 0x10c3 9a +st3 import KERNEL!50=GETPROCADDRESS EMITTED (IMPORT.LIB; linker operand = target image)
        DB 89h,16h,0b4h,50h,0a3h,0b2h,50h,0a1h,0a2h,50h,0bh,06h,0a4h,50h,74h,24h ; 0x10c8
        DB 0a1h,0a6h,50h,0bh,06h,0a8h,50h,74h,1bh,0a1h,0aah,50h,0bh,06h,0ach,50h ; 0x10d8
        DB 74h,12h,0a1h,0aeh,50h,0bh,06h,0b0h,50h,74h,09h,0a1h,0b2h,50h,0bh,06h ; 0x10e8
        DB 0b4h,50h,75h,16h,6ah,0ffh,1eh,68h,0c1h,3fh,0ebh,06h,6ah,0ffh,1eh,68h ; 0x10f8
        DB 0eah,3fh,90h,0eh,0e8h,21h,3fh,83h,0c4h,06h,5fh,5eh,0c9h,4dh,0cbh ; 0x1108
F1117_BIND1:
        DB 45h,55h,8bh,0ech,56h,57h,0a1h,0a2h,50h,0bh,06h,0a4h,50h,75h,04h,0eh ; 0x1117
        DB 0e8h,28h,0ffh,0ffh,76h,06h,0ffh,76h,0ah,0ffh,76h,08h,0ffh,1eh,0a2h,50h ; 0x1127
        DB 5fh,5eh,5dh,4dh,0cbh                             ; 0x1137
F113C_BIND2:
        DB 45h,55h,8bh,0ech,56h,57h,0a1h,0a6h,50h,0bh,06h,0a8h,50h,75h,04h,0eh ; 0x113c
        DB 0e8h,03h,0ffh,0ffh,76h,06h,0ffh,1eh,0a6h,50h,5fh,5eh,5dh,4dh,0cbh ; 0x114c
F115B_BIND3:
        DB 45h,55h,8bh,0ech,56h,57h,0a1h,0aah,50h,0bh,06h,0ach,50h,75h,04h,0eh ; 0x115b
        DB 0e8h,0e4h,0feh,0ffh,76h,06h,0ffh,1eh,0aah,50h,5fh,5eh,5dh,4dh,0cbh ; 0x116b
F117A_BIND4:
        DB 45h,55h,8bh,0ech,56h,57h,0a1h,0aeh,50h,0bh,06h,0b0h,50h,75h,04h,0eh ; 0x117a
        DB 0e8h,0c5h,0feh,0ffh,76h,06h,0ffh,1eh,0aeh,50h,5fh,5eh,5dh,4dh,0cbh ; 0x118a
F1199_BIND5:
        DB 45h,55h,8bh,0ech,56h,57h,0a1h,0b2h,50h,0bh,06h,0b4h,50h,75h,04h,0eh ; 0x1199
        DB 0e8h,0a6h,0feh,0ffh,76h,06h,0ffh,1eh,0b2h,50h,5fh,5eh,5dh,4dh,0cbh ; 0x11a9
F11B8_EHALLOC:
        DB 45h,55h,8bh,0ech,56h,57h,6ah,00h,0ffh,76h,06h,6ah,42h,0eh,0e8h,4eh ; 0x11b8
        DB 0ffh,83h,0c4h,06h,50h,0eh,0e8h,8ah,0ffh,59h,5fh,5eh,5dh,4dh,0cbh ; 0x11c8
F11D7_EHINST:
@Op1_11d7$qnv:
        DB 45h,55h,8bh,0ech,83h,0ech,04h,56h,57h,0a1h,76h,3fh,6bh,0c0h,06h,6ah ; 0x11d7
        DB 00h,50h,68h,42h,20h,0eh,0e8h,27h,0ffh,83h,0c4h,06h,50h,0eh,0e8h,63h ; 0x11e7
        DB 0ffh,59h,89h,56h,0feh,89h,46h,0fch,8bh,56h,0feh,8bh,46h,0fch,5fh,5eh ; 0x11f7
        DB 0c9h,4dh,0cbh                                    ; 0x1207
F120A_EHREG:
        DB 45h,55h,8bh,0ech,83h,0ech,04h,56h,57h,68h,28h,01h,0eh,0e8h,9eh,0ffh ; 0x120a
        DB 59h,89h,56h,0feh,89h,46h,0fch,0c4h,5eh,0fch,26h,0c7h,47h,0ch,00h,00h ; 0x121a  [DEBT st2-add (55,0x0060) G2]
        DB 26h,0c7h,47h,0ah,0ffh,0ffh,0c4h,5eh,0fch,26h,0c7h,47h,10h,00h,00h,26h
; 0x122a  [DEBT st5 (55,0x0060) G2; next row carries DEBT st2-add (55,0x01b9)]
        DB 0c7h,47h,0eh,0ffh,0ffh,8bh,56h,0feh,8bh,46h,0fch,5fh,5eh,0c9h,4dh,0cbh ; 0x123a  [DEBT st5 (55,0x01b9) G2]
F124A_ETQ:
        DB 45h,55h,8bh,0ech,83h,0ech,02h,56h,57h,0ffh,76h,08h,0eh,0e8h,3fh,0ffh ; 0x124a
        DB 59h,89h,46h,0feh,83h,7eh,0feh,00h,74h,14h,0ffh,76h,0feh,0eh,0e8h,0fh ; 0x125a
        DB 0ffh,59h,0bh,0c0h,74h,08h,0ffh,76h,0feh,0eh,0e8h,0c5h,0feh,59h,5fh,5eh ; 0x126a
        DB 0c9h,4dh,0cbh                                    ; 0x127a
F127D_ETINIT:
        DB 56h,57h,8ch,16h,78h,3fh,6ah,18h,0eh,0e8h,2fh,0ffh,59h,89h,16h,7ch ; 0x127d
        DB 3fh,0a3h,7ah,3fh,0c4h,1eh,7ah,3fh,26h,0c7h,47h,16h,0edh,0feh,36h,81h ; 0x128d
        DB 3eh,1ah,00h,0edh,0feh,75h,2bh,0c4h,1eh,7ah,3fh,26h,8ch,57h,02h,26h ; 0x129d
        DB 0c7h,07h,10h,00h,0c4h,1eh,7ah,3fh,26h,8ch,57h,0ah,26h,0c7h,47h,08h ; 0x12ad
        DB 16h,00h,0c4h,1eh,7ah,3fh,26h,8ch,57h,06h,26h,0c7h,47h,04h,14h,00h ; 0x12bd
        DB 0ebh,6bh,8bh,16h,7ch,3fh,0a1h,7ah,3fh,05h,0ch,00h,0c4h,1eh,7ah,3fh ; 0x12cd
        DB 26h,89h,57h,02h,26h,89h,07h,8bh,16h,7ch,3fh,0a1h,7ah,3fh,05h,10h ; 0x12dd
        DB 00h,0c4h,1eh,7ah,3fh,26h,89h,57h,06h,26h,89h,47h,04h,8bh,16h,7ch ; 0x12ed
        DB 3fh,0a1h,7ah,3fh,05h,12h,00h,0c4h,1eh,7ah,3fh,26h,89h,57h,0ah,26h ; 0x12fd
        DB 89h,47h,08h,0c4h,1eh,7ah,3fh,26h,0c7h,47h,0eh,00h,00h,26h,0c7h,47h ; 0x130d
        DB 0ch,00h,00h,0c4h,1eh,7ah,3fh,26h,0c7h,47h,10h,0ffh,0ffh,0eh,0e8h,0dch ; 0x131d
        DB 0feh,0c4h,1eh,7ah,3fh,26h,89h,57h,14h,26h,89h,47h,12h,8bh,16h,7ch ; 0x132d
        DB 3fh,0a1h,7ah,3fh,5fh,5eh,0cbh                    ; 0x133d
F1344_ETEXPAND:
        DB 45h,55h,8bh,0ech,83h,0ech,06h,56h,57h,0a1h,76h,3fh,89h,46h,0feh,8bh ; 0x1344
        DB 16h,5ch,3fh,0a1h,5ah,3fh,89h,56h,0fch,89h,46h,0fah,8bh,46h,06h,01h ; 0x1354
        DB 06h,76h,3fh,0eh,0e8h,6ch,0feh,89h,16h,5ch,3fh,0a3h,5ah,3fh,0a1h,5ah ; 0x1364
        DB 3fh,0bh,06h,5ch,3fh,75h,06h,33h,0d2h,33h,0c0h,0ebh,3bh,8bh,46h,0feh ; 0x1374
        DB 6bh,0c0h,06h,50h,0ffh,76h,0fch,0ffh,76h,0fah,0ffh,36h,5ch,3fh,0ffh,36h ; 0x1384
        DB 5ah,3fh,90h,0eh,0e8h,79h,0f9h,83h,0c4h,0ah,0ffh,76h,0fch,0ffh,76h,0fah ; 0x1394
        DB 0eh,0e8h,0a2h,0feh,83h,0c4h,04h,8bh,46h,0feh,6bh,0c0h,06h,8bh,16h,5ch ; 0x13a4
        DB 3fh,50h,0a1h,5ah,3fh,5bh,03h,0c3h,5fh,5eh,0c9h,4dh,0cbh ; 0x13b4
F13C1_IOCTL:
        DB 45h,55h,8bh,0ech,83h,0ech,0eh,56h,57h,0c7h,46h,0fah,00h,00h,0c7h,46h ; 0x13c1
        DB 0f8h,00h,00h,8bh,16h,5ch,3fh,0a1h,5ah,3fh,89h,56h,0feh,89h,46h,0fch ; 0x13d1
        DB 0ebh,2fh,0c4h,5eh,0fch,26h,8bh,07h,3bh,46h,06h,75h,03h,0e9h,0cdh,00h ; 0x13e1
        DB 8bh,46h,0f8h,0bh,46h,0fah,75h,15h,0c4h,5eh,0fch,26h,83h,3fh,00h,75h ; 0x13f1
        DB 0ch,8bh,56h,0feh,8bh,46h,0fch,89h,56h,0fah,89h,46h,0f8h,83h,46h,0fch ; 0x1401
        DB 06h,0a1h,76h,3fh,6bh,0c0h,06h,8bh,16h,5ah,3fh,03h,0d0h,3bh,56h,0fch ; 0x1411
        DB 77h,0c0h,8bh,46h,0f8h,0bh,46h,0fah,74h,1dh,0c4h,5eh,0f8h,8bh,46h,06h ; 0x1421
        DB 26h,89h,07h,0c4h,5eh,0f8h,8bh,56h,0ah,8bh,46h,08h,26h,89h,57h,04h ; 0x1431
        DB 26h,89h,47h,02h,0e9h,87h,00h,8bh,16h,5ch,3fh,0a1h,5ah,3fh,89h,56h ; 0x1441
        DB 0feh,89h,46h,0fch,0ebh,3ch,0c4h,5eh,0fch,26h,8bh,07h,3bh,46h,06h,75h ; 0x1451
        DB 2dh,0c4h,5eh,0fch,26h,8bh,57h,04h,26h,8bh,47h,02h,89h,56h,0f6h,89h ; 0x1461
        DB 46h,0f4h,8bh,46h,0f6h,89h,46h,0f2h,75h,12h,25h,00h,08h,75h,0dh,0c4h ; 0x1471
        DB 5eh,0f4h,26h,81h,7fh,16h,0edh,0feh,75h,2ah,0ebh,02h,0ebh,26h,83h,46h ; 0x1481
        DB 0fch,06h,0a1h,76h,3fh,6bh,0c0h,06h,8bh,16h,5ah,3fh,03h,0d0h,3bh,56h ; 0x1491
        DB 0fch,77h,0b3h,6ah,0ah,0eh,0e8h,9ah,0feh,59h,89h,56h,0feh,89h,46h,0fch ; 0x14a1
        DB 0bh,0c2h,74h,1fh,0c4h                            ; 0x14b1
_TEXT   ENDS
        END
