; O49_150A.ASM - MAIN16.DLL ord-49 cell [0x150a,0x1919) (1039 B of 6810; seg 49 gid 0x1180, the 487-B fn [0x150a,0x16f1) + fn [0x16f1,0x1709) + run [0x1709,0x1751) + fns [0x1751,0x183b)/[0x183b,0x188f)/[0x188f,0x1919)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 47: st2 x7, st2+add x2, st3 x32, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x150a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op49_150a$qnv@0x150a, @Op49_1751$qnv@0x1751, @Op49_183b$qnv@0x183b
;   @Op49_188f$qnv@0x188f


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op45_0a1d$qnv:FAR
        EXTRN   @Op45_0a40$qnv:FAR

SEG49C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_150a$qnv, @Op49_1751$qnv, @Op49_183b$qnv, @Op49_188f$qnv

@Op49_150a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 096h, 000h     ; 0x150a | st2@ (57,0x2e48) park @0x150b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1517 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x151c | st5@ (49,0x14dc) park @0x1520; st2@ (49,0x104c) park @0x151d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1522 st3@ (55,0x0) EMITTED
        DB 0c7h, 086h, 07ch, 0ffh, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h; 0x1527
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1535 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 048h, 000h, 00fh, 084h, 0a7h; 0x153a
        DB 000h, 0c7h, 086h, 07ch, 0ffh, 00eh, 000h, 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh; 0x1548
        DB 076h, 00ch, 050h, 016h, 01eh, 068h, 048h, 02eh, 016h, 0c4h, 05eh, 00ah, 026h, 08bh; 0x1556
        DB 047h, 044h, 005h, 019h, 000h, 026h, 0ffh, 077h, 046h, 050h, 08bh, 046h, 00ah, 005h; 0x1564
        DB 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 013h; 0x1572
        DB 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh, 050h, 00eh; 0x1580
        DB 0e8h, 094h, 0fch, 083h, 0c4h, 00ch, 08dh, 046h, 0ceh, 050h, 016h, 08dh, 046h, 0beh; 0x158e
        DB 050h, 00eh, 0e8h, 0f3h, 0fah, 083h, 0c4h, 00ch, 08dh, 046h, 0beh, 08ch, 096h, 06eh; 0x159c
        DB 0ffh, 089h, 086h, 06ch, 0ffh, 0c4h, 09eh, 06ch, 0ffh, 026h, 0ffh, 077h, 00ah, 026h; 0x15aa
        DB 0ffh, 077h, 008h, 016h, 08dh, 046h, 0eeh, 050h                                   ; 0x15b8
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x15c0 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0beh, 050h                       ; 0x15c5
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15cf st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h                        ; 0x15d4
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15de st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 0e9h, 0a4h, 000h, 0c7h; 0x15e3
        DB 086h, 07ch, 0ffh, 016h, 000h, 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch; 0x15f1
        DB 050h, 016h, 01eh, 068h, 05ah, 02eh, 016h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 044h; 0x15ff
        DB 005h, 019h, 000h, 026h, 0ffh, 077h, 046h, 050h, 08bh, 046h, 00ah, 005h, 01ch, 000h; 0x160d
        DB 0ffh, 076h, 00ch, 050h, 016h, 08dh, 046h, 0aeh, 050h, 00eh, 0e8h, 06ch, 0fah, 083h; 0x161b
        DB 0c4h, 00ch, 08dh, 046h, 0aeh, 050h, 016h, 08dh, 046h, 09eh, 050h, 00eh, 0e8h, 0edh; 0x1629
        DB 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 09eh, 050h, 016h, 08dh, 046h, 08eh, 050h, 00eh; 0x1637
        DB 0e8h, 04ch, 0fah, 083h, 0c4h, 00ch, 08dh, 046h, 08eh, 08ch, 096h, 06ah, 0ffh, 089h; 0x1645
        DB 086h, 068h, 0ffh, 0c4h, 09eh, 068h, 0ffh, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x1653
        DB 008h, 016h, 08dh, 046h, 0eeh, 050h                                               ; 0x1661
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x1667 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 08eh, 050h                       ; 0x166c
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1676 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 09eh, 050h                        ; 0x167b
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1685 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0aeh, 050h                        ; 0x168a
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1694 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 086h, 07ch, 0ffh, 01eh, 000h, 016h, 08dh, 046h, 0eeh, 050h; 0x1699
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x16a7
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x16ad st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 086h, 07ch, 0ffh, 026h; 0x16b2
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x16c0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x16ca st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 086h, 07ch, 0ffh, 01eh, 000h, 083h, 046h, 08ah, 004h, 083h; 0x16cf
        DB 056h, 08ch, 000h, 08bh, 086h, 070h, 0ffh, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh; 0x16dd
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x16eb | st2@ (57,0x2e48) park @0x16f2
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x16f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16fd st3@ (1,0x4106) EMITTED
        DB 0b8h, 002h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh; 0x1702 | st3@ (4,0x2908) park @0x1709
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h; 0x1710 | st3@ (4,0x294a) park @0x1717
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h; 0x171e | st3@ (4,0x294a) park @0x1725
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h; 0x172c
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh; 0x173a | st5@ (49,0x1717) park @0x1747; st5@ (49,0x1709) park @0x173f
        DB 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                             ; 0x1748
@Op49_1751$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x1751 | st2@ (57,0x2e48) park @0x1752; st5@ (49,0x1725) park @0x174f
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b2h, 000h                                    ; 0x1756
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x175e st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1763 | st5@ (49,0x1733) park @0x1767; st2@ (49,0x104c) park @0x1764
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1769 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 048h, 0b4h, 000h, 050h, 0c4h, 05eh, 00ah, 026h; 0x176e
        DB 0c4h, 05fh, 044h, 026h, 0ffh, 077h, 015h, 06ah, 00eh, 01eh, 068h, 06eh, 02eh, 016h; 0x177c
        DB 08dh, 086h, 04ch, 0ffh, 050h                                                      ; 0x178a
        CALL   FAR PTR _sprintf                                                              ; 0x178f st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah; 0x1794
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x17a2 | st5@ (8,0x1bf3) park @0x17ad; st2@ (8,0x1bf3) park @0x17aa
        DB 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h                                          ; 0x17b0
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x17b7 st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x17bc | st2@ (8,0x1bbf) park @0x17c5
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x17ca st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch, 0ffh, 050h; 0x17cf
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x17dd
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x17e2 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x17e7
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x17f5
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x17fa st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x17ff
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x180d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1816 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x181b
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1829
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1837
@Op49_183b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x183b | st2@ (57,0x2e48) park @0x183c
        DB 033h, 0c0h                                                                        ; 0x1845
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1847 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 048h, 000h, 074h, 01ah, 0c4h, 05eh, 006h, 026h; 0x184c
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x185a
        DB 04fh                                                                             ; 0x1868
        CALL   FAR PTR @Op45_0a40$qnv                                                       ; 0x1869 st3@ (45,0xa40) EMITTED
        DB 0ebh, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh; 0x186e
        DB 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                                         ; 0x187c
        CALL   FAR PTR @Op45_0a1d$qnv                                                       ; 0x1883 st3@ (45,0xa1d) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1888 | st2@ (57,0x2e48) park @0x1890
@Op49_188f$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x188f
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x1892
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x189b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 048h, 000h, 074h, 035h, 0c4h, 05eh, 006h, 026h; 0x18a0
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x18ae
        DB 04fh                                                                             ; 0x18bc
        CALL   FAR PTR @Op45_0a40$qnv                                                       ; 0x18bd st3@ (45,0xa40) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h; 0x18c2
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh; 0x18d0 | st3@ (44,0x2cb2) park @0x18d9
        DB 033h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h; 0x18de
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh                                               ; 0x18ec
        CALL   FAR PTR @Op45_0a1d$qnv                                                       ; 0x18f2 st3@ (45,0xa1d) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h; 0x18f7
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x1905 | st3@ (44,0x2c81) park @0x190e
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x1913

SEG49C  ENDS
        END
