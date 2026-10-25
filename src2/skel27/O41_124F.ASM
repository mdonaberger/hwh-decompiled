; O41_124F.ASM - MAIN16.DLL ord-41 cell [0x124f,0x140f) (448 B of 5595; seg 41 gid 0x1140, fns [0x124f..0x140f) - replica band 4 tail (8 fns)).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x8, st2+add x2, st3 x18; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x124f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR

SEG41C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x124f | st2@ (57,0x2958) park @0x1250
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x125b st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x1260
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x126a st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x126f | st2@ (57,0x2958) park @0x1277
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x127d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1283 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x1288
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x1296
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x129a st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x129f | st2@ (57,0x2958) park @0x12aa
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                              ; 0x12ad
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12b6 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x12bb
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x12c9
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x12cd st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x12d2 | st2@ (57,0x2958) park @0x12dd
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x12e0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12e8 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x12ed
        DB 076h, 006h                                                                        ; 0x12fb
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x12fd st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1302 | st2@ (57,0x2958) park @0x130a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1310
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1315 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x131a
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1323 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x1328
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x1336
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x133b st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1340 | st2@ (40,0x2683) park @0x134a
        DB 007h, 08bh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x134e
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x135c | st2@ (57,0x2958) park @0x1362
        DB 0d8h, 033h, 0c0h                                                                  ; 0x136a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x136d st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x1372
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x137b st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x1380
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x138e
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x1397 st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x139c | st2@ (40,0x2683) park @0x13a6
        DB 007h, 08bh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x13aa
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x13b8 | st2@ (57,0x2958) park @0x13be
        DB 0d8h, 033h, 0c0h                                                                  ; 0x13c6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13c9 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x13ce
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x13da st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x13df | st2@ (57,0x2958) park @0x13e7
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x13ed
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13f2 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x13f7
        CALL   FAR PTR @Op5_090e$qnv                                                        ; 0x1403 st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1408

SEG41C  ENDS
        END
