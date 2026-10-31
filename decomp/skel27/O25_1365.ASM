; O25_1365.ASM - MAIN16.DLL ord-25 cell [0x1365,0x1582) (541 B of 6788; seg 25 gid 0x10c0, fns [0x136d,0x13fe)/[0x1422,0x14c8)/[0x1510,0x1582) + runs [0x1365,0x136d) + [0x13fe,0x1422) + [0x14c8,0x1510)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x5, st3 x12, st5 x6.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1365 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op25_136d$qnv@0x136d, @Op25_1422$qnv@0x1422, @Op25_1510$qnv@0x1510


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op25_183f$qnv:FAR
        EXTRN   @Op34_12cc$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_136d$qnv, @Op25_1422$qnv, @Op25_1510$qnv

        DB 034h, 010h, 07dh, 010h, 0c6h, 010h, 00fh, 011h                                   ; 0x1365
@Op25_136d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x136d | st2@ (57,0x1d6a) park @0x136e
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x1373
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1379 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 000h, 075h, 024h, 0ffh, 076h, 008h, 0ffh; 0x137e
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 026h, 0ffh, 077h, 016h, 0c4h; 0x138c
        DB 05eh, 006h, 026h, 0c4h, 05fh, 016h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h; 0x139a
        DB 0c4h, 008h, 0ebh, 04eh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 002h, 075h, 044h; 0x13a8
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 026h; 0x13b6
        DB 0ffh, 077h, 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 016h, 026h, 0c4h, 01fh, 026h; 0x13c4
        DB 0ffh, 05fh, 00ch, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh; 0x13d2
        DB 006h, 026h, 0ffh, 077h, 018h, 026h, 0ffh, 077h, 016h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x13e0
        DB 05fh, 016h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 008h, 01fh, 05dh; 0x13ee
        DB 04dh, 0cbh                                                                       ; 0x13fc
        DD     FAR PTR @Op25_183f$qnv                                                       ; 0x13fe st3@ (25,0x183f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1402
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1410
        DB 000h, 000h, 0ffh, 0ffh                                                           ; 0x141e
@Op25_1422$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x1422 | st2@ (57,0x1d6a) park @0x1423; st5@ (25,0x13fe) park @0x1420
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h                              ; 0x1426
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x142f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1434 | st2@ (25,0x0000) park @0x1435; st5@ (25,0x140c) park @0x1438
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x143a st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 016h, 000h, 074h, 070h, 0c4h, 05eh, 006h; 0x143f
        DB 026h, 0c4h, 05fh, 016h, 026h, 080h, 07fh, 014h, 000h, 074h, 062h, 0c4h, 05eh, 006h; 0x144d
        DB 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 016h; 0x145b
        DB 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh; 0x1469
        DB 076h, 0fch, 0ffh, 076h, 0fah                                                      ; 0x1477
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x147c st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1481
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x148f
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x149d
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h; 0x14ab
        DB 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x14b9
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x14c7 | st3@ (4,0x2908) park @0x14c8
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x14d5 | st3@ (4,0x294a) park @0x14d6
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x14e3 | st3@ (4,0x294a) park @0x14e4
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x14f1 | st5@ (25,0x14c8) park @0x14fe
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x14ff | st5@ (25,0x14d6) park @0x1506
        DB 000h, 0ffh, 0ffh                                                                 ; 0x150d
@Op25_1510$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h                 ; 0x1510 | st2@ (57,0x1d6a) park @0x1511; st5@ (25,0x14e4) park @0x150e
        DB 036h, 000h                                                                        ; 0x151b | st2@ (25,0x0000) park @0x1523; st5@ (25,0x14f2) park @0x1526
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x151d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1522 | st2@ (25,0x0000) park @0x1523; st5@ (25,0x14f2) park @0x1526
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1528 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 066h, 068h, 080h, 000h, 000h, 000h, 016h, 08dh, 046h; 0x152d
        DB 0eeh, 050h                                                                       ; 0x153b
        CALL   FAR PTR @Op34_12cc$qnv                                                       ; 0x153d st3@ (34,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 00ah; 0x1542
        DB 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 012h, 0c4h, 05eh, 00ah; 0x1550
        DB 066h, 026h, 0ffh, 077h, 01ah, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 01eh, 01eh; 0x155e
        DB 068h, 08bh, 01dh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch                             ; 0x156c
        CALL   FAR PTR _sprintf                                                              ; 0x1575 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 014h, 089h, 046h, 0cah, 083h, 07eh                                    ; 0x157a

SEG25C  ENDS
        END
