; O45_025C.ASM - MAIN16.DLL ord-45 cell [0x025c,0x047c) (544 B of 6788; seg 45 gid 0x1160, the 5-fn chain [0x025c..0x047c) (025c/02ca/0324/0389/03d1)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x5, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op45_02ca$qnv@0x02ca


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_02ca$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x025c | st2@ (57,0x2c3a) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0269 st3@ (1,0x4106) EMITTED
        DB 056h, 033h, 0f6h, 0ebh, 029h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah, 066h; 0x026e
        DB 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h      ; 0x027c
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0289 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 046h; 0x028e | st3@ (33,0x055d) park @0x0294
        DB 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch, 072h, 0c9h; 0x029c
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 048h, 000h, 000h, 000h, 000h, 0c4h, 05eh; 0x02aa
        DB 006h, 066h, 026h, 0c7h, 047h, 04ch, 000h, 000h, 000h, 000h, 05eh, 08dh, 066h, 0feh; 0x02b8
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x02c6
@Op45_02ca$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x02ca | st2@ (57,0x2c3a) park @0x02cb
        DB 033h, 0c0h                                                                        ; 0x02d4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02d6 st3@ (1,0x4106) EMITTED
        DB 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x02db
        DB 071h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 001h; 0x02e9
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bbh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h; 0x02f7
        DB 087h, 092h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 001h, 0ffh; 0x0305
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh; 0x0313 | st3@ (44,0x2daa) park @0x0319
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h; 0x0321 | st2@ (57,0x2c3a) park @0x0325
        DB 0c0h                                                                              ; 0x032f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0330 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 066h, 03bh, 046h, 00eh, 074h, 03bh, 0c4h; 0x0335
        DB 05eh, 00ah, 026h, 080h, 07fh, 009h, 000h, 075h, 031h, 0c4h, 05eh, 00ah, 066h, 08bh; 0x0343
        DB 046h, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 012h, 066h; 0x0351
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 008h, 001h, 066h, 0ffh; 0x035f
        DB 076h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 002h, 001h, 083h; 0x036d
        DB 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 009h, 001h, 01fh, 05dh, 04dh, 0cbh; 0x037b
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0389 | st2@ (57,0x2c3a) park @0x038a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0395 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 009h, 000h, 075h, 029h, 0c4h, 05eh, 00ah, 066h; 0x039a
        DB 026h, 083h, 03fh, 000h, 074h, 01fh, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h; 0x03a8
        DB 000h, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h; 0x03b6
        DB 000h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 008h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x03c4
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h            ; 0x03d2 | st2@ (57,0x2c3a) park @0x03d2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03de st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh; 0x03e3
        DB 008h, 000h, 074h, 06eh, 057h, 056h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 004h; 0x03f1
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh; 0x03ff
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 0c4h, 05eh, 00ah, 066h; 0x040d | st3@ (44,0x10a0) park @0x0410
        DB 026h, 083h, 03fh, 000h, 075h, 014h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h; 0x041b
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 04ah, 000h, 083h, 0c4h, 008h, 066h, 00fh; 0x0429
        DB 0bfh, 0c7h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h; 0x0437
        DB 008h, 000h, 0ffh, 076h, 008h, 050h                                                ; 0x0445
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x044b st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x0450
        DB 0d6h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 008h, 000h, 0c4h; 0x045e
        DB 05eh, 00ah, 026h, 0c6h, 047h, 009h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x046c
        DB 04dh, 0cbh                                                                        ; 0x047a

SEG45C  ENDS
        END
