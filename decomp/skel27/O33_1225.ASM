; O33_1225.ASM - MAIN16.DLL ord-33 cell [0x1225,0x1424) (511 B of 7496; seg 33 gid 0x1100, the 4-fn chain [0x1225..0x140b) (1225/12a8/136b/13c4) + run [0x140b,0x1424)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x5, st2+add x2, st3 x13, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1225 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op33_136b$qnv@0x136b, @Op33_13c4$qnv@0x13c4


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op33_1d38$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op51_0000$qnv:FAR
        EXTRN   @Op51_0058$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_136b$qnv, @Op33_13c4$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x1225 | st2@ (57,0x22bc) park @0x1226
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1232 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1237 | st5@ (33,0x120f) park @0x123b; st2@ (33,0x104c) park @0x1238
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x123d st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x1242
        DB 0eeh, 050h                                                                        ; 0x1250
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1252 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x1257
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1265
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x1273
        DB 0eeh, 050h                                                                        ; 0x1281
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1283 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1288
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1296
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x12a4 | st2@ (57,0x22bc) park @0x12a9
        DB 033h, 0c0h                                                                        ; 0x12b2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12b4 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 014h                              ; 0x12b9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x12c2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 085h; 0x12c7
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                          ; 0x12d5
        CALL   FAR PTR @Op51_0000$qnv                                                        ; 0x12dc st3@ (51,0x0) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h                                                ; 0x12e1
        MOV    WORD PTR ES:[BX+2], SEG @Op33_1d38$qnv                                        ; 0x12e7 st2@ (33,0x1d38) EMITTED
        DB 026h, 0c7h                                                                        ; 0x12ed
        DB 007h, 040h, 01dh, 066h, 083h, 07eh, 00eh, 000h, 07ch, 018h, 0c4h, 05eh, 00ah, 066h; 0x12ef
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 012h, 072h, 00ah, 066h, 08bh, 046h, 012h; 0x12fd
        DB 066h, 03bh, 046h, 00eh, 07dh, 00eh, 01eh, 068h, 0bch, 022h                        ; 0x130b
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1315 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 03ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h; 0x131a
        DB 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h; 0x1328
        DB 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 012h, 066h, 026h, 089h, 047h, 010h, 0c4h; 0x1336
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h; 0x1344
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 066h, 036h, 0ffh, 006h, 010h; 0x1352
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x1360
@Op33_136b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x136b | st2@ (57,0x22bc) park @0x136c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1377 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x137c
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h                                                ; 0x138a
        MOV    WORD PTR ES:[BX+2], SEG @Op33_1d38$qnv                                        ; 0x1390 st2@ (33,0x1d38) EMITTED
        DB 026h, 0c7h                                                                        ; 0x1396
        DB 007h, 040h, 01dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1398
        CALL   FAR PTR @Op51_0058$qnv                                                        ; 0x13a3 st3@ (51,0x58) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x13a8
        DB 006h                                                                              ; 0x13b6
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x13b7 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x13bc
@Op33_13c4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x13c4 | st2@ (57,0x22bc) park @0x13c5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13d1 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 003h, 046h, 00ah, 066h, 089h; 0x13d6
        DB 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 03bh, 046h, 0fah; 0x13e4
        DB 077h, 017h, 01eh, 068h, 0e1h, 022h                                                ; 0x13f2
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x13f8 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x13fd
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h; 0x140b
        DB 008h, 003h, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                  ; 0x1419

SEG33C  ENDS
        END
