; O6_1477.ASM - MAIN16.DLL ord-6 cell [0x1477,0x16a8) (561 B of 7219; seg 6 gid 0x1028, the 5-fn chain [0x1477..0x16a8) (1477/14fa/155f/15fe/1626)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x5, st2+add x4, st3 x12, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1477 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-recw3b (fn=3, data=0, record-demand asserted):
;   @Op6_14fa$qnv@0x14fa, @Op6_15fe$qnv@0x15fe, @Op6_1626$qnv@0x1626


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op32_064a$qnv:FAR
        EXTRN   @Op54_0d9c$qnv:FAR

SEG06C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_14fa$qnv, @Op6_15fe$qnv, @Op6_1626$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 001h      ; 0x1477 | st2@ (57,0x02b4) park @0x1478
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1484 st3@ (1,0x4106) EMITTED
        DB 056h, 0c6h, 046h, 0fdh, 001h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h; 0x1489
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x1497
        DB 0e0h, 004h, 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 074h, 03fh, 066h, 06ah, 000h; 0x14a5
        DB 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah; 0x14b3 | st2@ (6,0x185a) park @0x14ba; st5@ (6,0x185a) park @0x14bd
        DB 000h, 056h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh; 0x14c1
        DB 086h, 0f2h, 0feh, 050h                                                           ; 0x14cf
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x14d3 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0f2h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x14d8 | st2@ (6,0x182a) park @0x14e2
        DB 018h                                                                             ; 0x14e6
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x14e7 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08ah, 046h, 0fdh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x14ec
@Op6_14fa$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h     ; 0x14fa | st2@ (57,0x02b4) park @0x14fb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1507 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 017h, 001h, 06eh, 000h, 0c4h, 05eh, 006h, 026h; 0x150c
        DB 08bh, 087h, 017h, 001h, 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h; 0x151a
        DB 08bh, 046h, 0fch, 026h, 089h, 047h, 017h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh; 0x1528
        DB 0e8h, 047h, 0fdh, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x1536
        DB 0c1h, 0fch, 083h, 0c4h, 004h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh; 0x1544
        DB 0e8h, 076h, 0f4h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x1552
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 001h            ; 0x1560 | st2@ (57,0x02b4) park @0x1560
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x156c st3@ (1,0x4106) EMITTED
        DB 056h, 0c6h, 046h, 0fdh, 001h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h; 0x1571
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 006h, 001h                        ; 0x157f
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x1589 st3@ (1,0x47c9) EMITTED
        DB 06ah, 000h, 066h, 068h, 053h, 068h, 06fh, 077h, 066h, 068h, 053h, 055h, 04eh, 044h; 0x158e
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch; 0x159c
        DB 004h, 083h, 0c4h, 00eh, 08bh, 0f0h, 00bh, 0f6h, 074h, 03fh, 066h, 06ah, 000h, 06ah; 0x15aa
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h; 0x15b8 | st5@ (6,0x185a) park @0x15c1; st2@ (6,0x185a) park @0x15be
        DB 056h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h; 0x15c6
        DB 0f2h, 0feh, 050h                                                                 ; 0x15d4
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x15d7 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0f2h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x15dc | st2@ (6,0x182a) park @0x15e6
        DB 018h                                                                             ; 0x15ea
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x15eb st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08ah, 046h, 0fdh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x15f0
@Op6_15fe$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x15fe | st2@ (57,0x02b4) park @0x15ff
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x160a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah                 ; 0x160f
        CALL   FAR PTR @Op32_064a$qnv                                                       ; 0x161a st3@ (32,0x64a) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x161f
@Op6_1626$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x1626 | st2@ (57,0x02b4) park @0x1627
        DB 01eh, 08eh, 0d8h, 0b8h, 00ah, 001h                                               ; 0x162d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1633 st3@ (1,0x4106) EMITTED
        DB 056h, 0c6h, 046h, 0fdh, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 074h; 0x1638
        DB 056h, 08dh, 086h, 0f4h, 0feh, 016h, 050h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh; 0x1646
        DB 076h, 008h, 050h, 0b9h, 006h, 001h                                                ; 0x1654
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x165a st3@ (1,0x47c9) EMITTED
        DB 016h, 08dh, 046h, 0fah, 050h, 06ah, 003h, 016h, 08dh, 086h, 0f4h, 0feh, 050h, 0c4h; 0x165f
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 005h, 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh; 0x166d
        DB 0f6h, 075h, 011h, 0ffh, 076h, 0fah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 008h; 0x167b
        DB 005h, 083h, 0c4h, 002h, 08bh, 0f0h, 00bh, 0f6h, 075h, 005h, 0b8h, 001h, 000h, 0ebh; 0x1689
        DB 002h, 033h, 0c0h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 05eh, 08dh, 066h, 0feh, 01fh; 0x1697
        DB 05dh, 04dh, 0cbh                                                                  ; 0x16a5

SEG06C  ENDS
        END
