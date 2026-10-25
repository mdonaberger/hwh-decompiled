; O10_1294.ASM - MAIN16.DLL ord-10 cell [0x1294,0x14df) (587 B of 5666; seg 10 gid 0x1048, fns [0x1294,0x12cd)/[0x12cd,0x1336)/[0x1350,0x13f7)/[0x13f7,0x1458)/[0x1458,0x14df) + run [0x1336,0x1350)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x5, st3 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1294 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op10_12cd$qnv@0x12cd


        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        PUBLIC  @Op10_12cd$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h      ; 0x1294 | st2@ (57,0x05ea) park @0x1295
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12a1 st3@ (1,0x4106) EMITTED
        DB 08ah, 046h, 006h, 088h, 046h, 0fdh, 08ah, 046h, 006h, 050h, 00eh, 0e8h, 0aeh, 0ffh; 0x12a6
        DB 083h, 0c4h, 002h, 00ah, 0c0h, 074h, 008h, 08ah, 046h, 006h, 004h, 0e0h, 088h, 046h; 0x12b4
        DB 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                 ; 0x12c2
@Op10_12cd$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x12cd | st2@ (57,0x05ea) park @0x12ce
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x12d0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12d9 st3@ (1,0x4106) EMITTED
        DB 0ebh, 049h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 02dh, 0c9h, 000h, 08bh; 0x12de
        DB 0d8h, 083h, 0fbh, 00ch, 077h, 034h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 036h, 013h, 0c4h; 0x12ec
        DB 05eh, 006h, 026h, 0c6h, 007h, 022h, 0ebh, 024h, 0c4h, 05eh, 006h, 026h, 0c6h, 007h; 0x12fa
        DB 022h, 0ebh, 01bh, 0c4h, 05eh, 006h, 026h, 0c6h, 007h, 027h, 0ebh, 012h, 0c4h, 05eh; 0x1308
        DB 006h, 026h, 0c6h, 007h, 020h, 0ebh, 009h, 0c4h, 05eh, 006h, 026h, 0c6h, 007h, 02eh; 0x1316
        DB 0ebh, 000h, 0ffh, 046h, 006h, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 075h, 0aeh; 0x1324
        DB 01fh, 05dh, 04dh, 0cbh, 01dh, 013h, 014h, 013h, 026h, 013h, 026h, 013h, 026h, 013h; 0x1332
        DB 026h, 013h, 026h, 013h, 026h, 013h, 026h, 013h, 0f9h, 012h, 002h, 013h, 026h, 013h; 0x1340
        DB 00bh, 013h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h; 0x134e | st2@ (57,0x05ea) park @0x1351
        DB 000h                                                                              ; 0x135c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x135d st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                    ; 0x1362
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x136a st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 033h, 0f6h, 0ebh, 02eh, 066h, 00fh, 0bfh, 0c6h, 066h; 0x136f
        DB 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0c4h, 05eh, 00ch, 026h, 0c4h, 01fh, 026h; 0x137d
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 08bh; 0x138b
        DB 0dfh, 003h, 0deh, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h, 088h, 007h, 046h, 066h; 0x1399
        DB 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ch, 026h, 0c4h, 05fh, 008h; 0x13a7
        DB 003h, 05eh, 0fah, 026h, 080h, 03fh, 000h, 074h, 00eh, 0c4h, 05eh, 00ch, 066h, 026h; 0x13b5
        DB 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h; 0x13c3
        DB 033h, 0c0h, 00ah, 0c0h, 075h, 009h, 08bh, 0c6h, 003h, 0c7h, 03bh, 046h, 00ah, 07ch; 0x13d1
        DB 098h, 08bh, 0dfh, 003h, 0deh, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h, 0c6h, 007h; 0x13df
        DB 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x13ed | st2@ (57,0x05ea) park @0x13f8
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x13fb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1403 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                    ; 0x1408
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1410 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 033h, 0f6h, 0ebh, 016h, 0c4h, 05eh, 00ch, 003h, 0deh; 0x1415
        DB 026h, 08ah, 007h, 08bh, 0dfh, 003h, 0deh, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h; 0x1423
        DB 088h, 007h, 046h, 0c4h, 05eh, 00ch, 003h, 0deh, 026h, 080h, 03fh, 000h, 074h, 005h; 0x1431
        DB 03bh, 076h, 00ah, 07ch, 0dah, 08bh, 0dfh, 003h, 0deh, 08eh, 046h, 008h, 003h, 05eh; 0x143f
        DB 006h, 026h, 0c6h, 007h, 000h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x144d | st2@ (57,0x05ea) park @0x1459
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                        ; 0x145b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1465 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah                                    ; 0x146a
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1472 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x1477
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1483 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 033h, 0f6h, 0ebh, 01ch, 08bh, 0c7h, 02bh, 0c6h, 0c4h; 0x1488
        DB 05eh, 006h, 003h, 0d8h, 026h, 08ah, 007h, 08bh, 0d7h, 003h, 056h, 0fch, 02bh, 0d6h; 0x1496
        DB 0c4h, 05eh, 006h, 003h, 0dah, 026h, 088h, 007h, 046h, 08bh, 0c7h, 02bh, 046h, 00eh; 0x14a4
        DB 03bh, 0c6h, 07dh, 0dbh, 033h, 0f6h, 0ebh, 017h, 0c4h, 05eh, 00ah, 003h, 0deh, 026h; 0x14b2
        DB 08ah, 007h, 08bh, 05eh, 00eh, 003h, 0deh, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h; 0x14c0
        DB 088h, 007h, 046h, 03bh, 076h, 0fch, 07ch, 0e4h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh; 0x14ce
        DB 05dh, 04dh, 0cbh                                                                  ; 0x14dc

SEG10C  ENDS
        END
