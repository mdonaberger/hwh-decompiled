; O6_1207.ASM - MAIN16.DLL ord-6 cell [0x1207,0x1477) (624 B of 7219; seg 6 gid 0x1028, fn [0x1207,0x1229) + run [0x1229,0x1280) + fns [0x1280,0x132c)/[0x132c,0x1477)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x4, st2+add x4, st3 x15, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1207 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op6_132c$qnv@0x132c


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op25_0dd0$qnv:FAR
        EXTRN   @Op25_0e7f$qnv:FAR
        EXTRN   @Op25_136d$qnv:FAR
        EXTRN   @Op32_07d1$qnv:FAR
        EXTRN   @Op32_0d7b$qnv:FAR
        EXTRN   @Op54_0d9c$qnv:FAR

SEG06C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_132c$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h      ; 0x1207 | st2@ (57,0x02b4) park @0x1208
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1214 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1219 | st5@ (6,0x11f9) park @0x121d; st2@ (6,0x0000) park @0x121a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x121f st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0cah, 006h, 000h, 06ah, 003h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh; 0x1224
        DB 077h, 008h, 026h, 0ffh, 077h, 006h, 016h, 08dh, 046h, 0dch, 050h                 ; 0x1232
        CALL   FAR PTR @Op25_0dd0$qnv                                                       ; 0x123d st3@ (25,0xdd0) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 083h, 07eh, 0f2h, 000h, 074h, 00ah, 0c4h, 05eh, 0f2h, 026h; 0x1242
        DB 0c6h, 047h, 014h, 001h, 0ebh, 000h, 016h, 08dh, 046h, 0dch, 050h                 ; 0x1250
        CALL   FAR PTR @Op25_136d$qnv                                                       ; 0x125b st3@ (25,0x136d) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 002h, 016h, 08dh, 046h, 0dch, 050h                       ; 0x1260
        CALL   FAR PTR @Op25_0e7f$qnv                                                       ; 0x126a st3@ (25,0xe7f) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0beh, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x126f
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h; 0x127d | st2@ (57,0x02b4) park @0x1281
        DB 00ch, 000h                                                                       ; 0x128b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x128d st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 006h, 000h, 075h, 00ch, 01eh, 068h, 069h; 0x1292
        DB 003h                                                                              ; 0x12a0
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x12a1 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 004h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch; 0x12a6
        DB 026h, 0ffh, 077h, 00ah                                                           ; 0x12b4
        CALL   FAR PTR @Op32_07d1$qnv                                                       ; 0x12b8 st3@ (32,0x7d1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h; 0x12bd
        DB 083h, 07fh, 016h, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 016h, 026h; 0x12cb
        DB 0c6h, 047h, 014h, 001h, 0ebh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah           ; 0x12d9
        CALL   FAR PTR @Op25_136d$qnv                                                       ; 0x12e5 st3@ (25,0x136d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01eh, 066h, 089h, 046h; 0x12ea
        DB 0f6h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 08bh, 046h, 0f6h, 066h, 026h; 0x12f8
        DB 089h, 047h, 019h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01ah, 066h, 089h, 046h; 0x1306
        DB 0f2h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 08bh, 046h, 0f2h, 066h, 026h; 0x1314
        DB 089h, 047h, 01dh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x1322
@Op6_132c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x132c | st2@ (57,0x02b4) park @0x132d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 098h, 002h                             ; 0x1330
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1339 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 074h, 017h, 06ah, 001h; 0x133e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 075h, 0f6h, 083h, 0c4h, 006h, 0c4h; 0x134c
        DB 05eh, 006h, 026h, 0c6h, 047h, 00eh, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh; 0x135a
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0edh, 001h, 083h, 0c4h, 008h, 0ffh; 0x1368
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 085h; 0x1376
        DB 0f5h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00eh, 001h, 066h, 0c7h; 0x1384
        DB 046h, 0fah, 080h, 000h, 000h, 000h, 033h, 0f6h, 0ebh, 006h, 0c6h, 082h, 07ah, 0ffh; 0x1392
        DB 020h, 046h, 081h, 0feh, 080h, 000h, 07ch, 0f4h, 066h, 068h, 080h, 000h, 000h, 000h; 0x13a0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah                 ; 0x13ae
        CALL   FAR PTR @Op32_0d7b$qnv                                                       ; 0x13b9 st3@ (32,0xd7b) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 07ah, 0ffh, 050h, 016h, 08dh, 046h, 0fah, 050h; 0x13be
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x13cc
        DB 01ch, 005h, 083h, 0c4h, 00ah, 08bh, 0f8h, 00bh, 0ffh, 074h, 03fh, 066h, 06ah, 000h; 0x13da
        DB 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah; 0x13e8 | st2@ (6,0x185a) park @0x13ef; st5@ (6,0x185a) park @0x13f2
        DB 000h, 057h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh; 0x13f6
        DB 086h, 070h, 0feh, 050h                                                           ; 0x1404
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x1408 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 070h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x140d | st2@ (6,0x182a) park @0x1417
        DB 018h                                                                             ; 0x141b
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x141c st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 081h, 07eh, 0fah, 080h, 000h, 000h, 000h, 074h, 040h, 066h; 0x1421
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh; 0x142f | st5@ (6,0x185a) park @0x143b; st2@ (6,0x185a) park @0x1438
        DB 066h, 06ah, 000h, 06ah, 0d9h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h; 0x143d
        DB 050h, 016h, 08dh, 086h, 066h, 0fdh, 050h                                         ; 0x144b
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x1452 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 066h, 0fdh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x1457 | st2@ (6,0x182a) park @0x1461
        DB 018h                                                                             ; 0x1465
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x1466 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh            ; 0x146b

SEG06C  ENDS
        END
