; O32_1249.ASM - MAIN16.DLL ord-32 cell [0x1249,0x1497) (590 B of 7124; seg 32 gid 0x10f8, run [0x1249,0x126d) + the 554-B fn [0x126d,0x1497)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x2, st3 x10, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1249 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op32_18c0$qnv:FAR

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        DD     FAR PTR @Op32_18c0$qnv                                                       ; 0x1249 st3@ (32,0x18c0) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x124d
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x125b
        DB 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1269 | st2@ (57,0x2200) park @0x126e; st5@ (32,0x1249) park @0x126b
        DB 0b8h, 04ah, 000h                                                                 ; 0x1277 | st2@ (32,0x0000) park @0x1280
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x127a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x127f | st2@ (32,0x0000) park @0x1280; st5@ (32,0x1257) park @0x1283
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1285 st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 0ebh, 038h, 066h, 08bh, 046h, 0d0h; 0x128a
        DB 066h, 089h, 046h, 0cch, 066h, 0ffh, 076h, 0cch, 08bh, 046h, 006h, 005h, 027h, 000h; 0x1298
        DB 0ffh, 076h, 008h, 050h                                                            ; 0x12a6
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x12aa st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0c4h, 05eh, 0d4h, 066h, 026h; 0x12af
        DB 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 07ch, 002h, 0ebh, 012h, 066h, 0ffh, 046h; 0x12bd
        DB 0d0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02bh, 066h, 03bh, 046h, 0d0h, 077h; 0x12cb
        DB 0bah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02bh, 066h, 03bh, 046h, 0d0h, 077h; 0x12d9
        DB 01bh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 023h, 066h, 089h, 046h, 0d8h, 0c4h; 0x12e7
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 001h, 047h, 023h, 0e9h, 07fh, 001h; 0x12f5
        DB 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 075h, 076h; 0x1303
        DB 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0c8h, 066h, 0ffh, 076h, 0c8h, 08bh, 046h; 0x1311
        DB 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                                    ; 0x131f
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x1327 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h; 0x132c
        DB 0d8h, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h; 0x133a
        DB 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                        ; 0x1348
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x1352 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1357
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x1365
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x1373
        DB 000h, 0ebh, 000h, 0e9h, 0fbh, 000h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 004h; 0x1381
        DB 066h, 03bh, 046h, 00ah, 00fh, 08eh, 0ebh, 000h, 066h, 08bh, 046h, 0d0h, 066h, 089h; 0x138f
        DB 046h, 0c4h, 066h, 0ffh, 076h, 0c4h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h; 0x139d
        DB 008h, 050h                                                                        ; 0x13ab
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x13ad st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h; 0x13b2
        DB 0d8h, 0c4h, 05eh, 0d4h, 066h, 08bh, 046h, 00ah, 066h, 026h, 001h, 047h, 008h, 0c4h; 0x13c0
        DB 05eh, 0d4h, 066h, 08bh, 046h, 00ah, 066h, 026h, 029h, 047h, 004h, 066h, 0c7h, 046h; 0x13ce
        DB 0d0h, 000h, 000h, 000h, 000h, 0ebh, 063h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h; 0x13dc
        DB 0c0h, 066h, 0ffh, 076h, 0c0h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h; 0x13ea
        DB 050h                                                                              ; 0x13f8
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x13f9 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh; 0x13fe
        DB 0d4h, 066h, 026h, 03bh, 047h, 004h, 07eh, 02eh, 066h, 08bh, 046h, 0d0h, 066h, 089h; 0x140c
        DB 046h, 0bch, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0b8h, 066h, 0ffh, 076h, 0bch; 0x141a
        DB 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h; 0x1428
        DB 008h, 050h                                                                        ; 0x1436
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x1438 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 012h, 066h, 0ffh, 046h, 0d0h, 0c4h, 05eh, 006h, 066h, 026h; 0x143d
        DB 08bh, 047h, 02bh, 066h, 03bh, 046h, 0d0h, 077h, 08fh, 0c4h, 05eh, 006h, 066h, 026h; 0x144b
        DB 08bh, 047h, 02bh, 066h, 03bh, 046h, 0d0h, 077h, 020h, 066h, 08bh, 046h, 0d4h, 066h; 0x1459
        DB 089h, 046h, 0b4h, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 08bh, 046h, 006h, 005h, 027h; 0x1467
        DB 000h, 0ffh, 076h, 008h, 050h                                                      ; 0x1475
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x147a st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h; 0x147f
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x148d

SEG32C  ENDS
        END
