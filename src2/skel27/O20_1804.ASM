; O20_1804.ASM - MAIN16.DLL ord-20 cell [0x1804,0x1b12) (782 B of 7893; seg 20 gid 0x1098, the 2-fn chain [0x1804..0x1926) (1804/18d7) + run [0x1926,0x1b12)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x3, st3 x10, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1804 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op6_0b04$qnv:FAR
        EXTRN   @Op6_15fe$qnv:FAR
        EXTRN   _sprintf:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 003h      ; 0x1804 | st2@ (57,0x139e) park @0x1805
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1811 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1816 | st5@ (20,0x17f6) park @0x181a; st2@ (20,0x0000) park @0x1817
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x181c st3@ (55,0x0) EMITTED
        DB 016h, 08dh, 086h, 0d0h, 0fch, 050h, 08bh, 046h, 006h, 005h, 009h, 000h, 0ffh, 076h; 0x1821
        DB 008h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h, 083h, 0c4h, 008h; 0x182f
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 001h, 090h, 00eh, 0e8h, 08eh, 000h, 083h, 0c4h; 0x183d
        DB 002h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 001h, 016h, 08dh, 086h, 0d0h; 0x184b
        DB 0fch, 050h, 01eh, 068h, 01eh, 017h, 016h, 08dh, 086h, 0d0h, 0fdh, 050h            ; 0x1859
        CALL   FAR PTR _sprintf                                                              ; 0x1865 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 012h, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 0d0h, 0fdh, 050h; 0x186a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1878
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x187d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 00eh, 0e8h, 088h, 0eeh, 083h, 0c4h; 0x1882
        DB 004h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x1890
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1898 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                  ; 0x189d
        CALL   FAR PTR @Op6_15fe$qnv                                                         ; 0x18a8 st3@ (6,0x15fe) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                  ; 0x18ad
        CALL   FAR PTR @Op6_0b04$qnv                                                         ; 0x18b8 st3@ (6,0xb04) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 08bh, 046h; 0x18bd
        DB 0d0h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x18cb | st2@ (57,0x139e) park @0x18d8
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                  ; 0x18d9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x18e4 st3@ (1,0x4106) EMITTED
        DB 08bh, 05eh, 006h, 083h, 0fbh, 0d8h, 00fh, 084h, 0f7h, 000h, 07fh, 055h, 083h, 0fbh; 0x18e9
        DB 0d0h, 00fh, 084h, 037h, 001h, 07fh, 03bh, 083h, 0fbh, 0c3h, 00fh, 084h, 056h, 001h; 0x18f7
        DB 07fh, 01ah, 081h, 0fbh, 05fh, 0ech, 00fh, 084h, 06ah, 001h, 081h, 0fbh, 078h, 0ech; 0x1905
        DB 00fh, 084h, 058h, 001h, 083h, 0fbh, 088h, 00fh, 084h, 047h, 001h, 0e9h, 062h, 001h; 0x1913
        DB 083h, 0fbh, 0cah, 00fh, 084h, 029h, 001h, 083h, 0fbh, 0cdh, 00fh, 084h, 018h, 001h; 0x1921
        DB 083h, 0fbh, 0cfh, 00fh, 084h, 007h, 001h, 0e9h, 04ah, 001h, 083h, 0ebh, 0d1h, 083h; 0x192f
        DB 0fbh, 005h, 00fh, 087h, 040h, 001h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0c4h, 01ah, 083h; 0x193d
        DB 0ebh, 0d9h, 083h, 0fbh, 014h, 00fh, 087h, 02fh, 001h, 003h, 0dbh, 02eh, 0ffh, 0a7h; 0x194b
        DB 09ah, 01ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 060h, 017h, 0e9h, 027h, 001h, 08ch; 0x1959
        DB 05eh, 0fch, 0c7h, 046h, 0fah, 089h, 017h, 0e9h, 01ch, 001h, 08ch, 05eh, 0fch, 0c7h; 0x1967
        DB 046h, 0fah, 0b3h, 017h, 0e9h, 011h, 001h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0e5h; 0x1975
        DB 017h, 0e9h, 006h, 001h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 022h, 018h, 0e9h, 0fbh; 0x1983
        DB 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 03ch, 018h, 0e9h, 0f0h, 000h, 08ch, 05eh; 0x1991
        DB 0fch, 0c7h, 046h, 0fah, 04ch, 018h, 0e9h, 0e5h, 000h, 08ch, 05eh, 0fch, 0c7h, 046h; 0x199f
        DB 0fah, 060h, 018h, 0e9h, 0dah, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 06dh, 018h; 0x19ad
        DB 0e9h, 0cfh, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 07ch, 018h, 0e9h, 0c4h, 000h; 0x19bb
        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 086h, 018h, 0e9h, 0b9h, 000h, 08ch, 05eh, 0fch; 0x19c9
        DB 0c7h, 046h, 0fah, 093h, 018h, 0e9h, 0aeh, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah; 0x19d7
        DB 0a1h, 018h, 0e9h, 0a3h, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0bdh, 018h, 0e9h; 0x19e5
        DB 098h, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0ebh, 018h, 0e9h, 08dh, 000h, 08ch; 0x19f3
        DB 05eh, 0fch, 0c7h, 046h, 0fah, 0ffh, 018h, 0e9h, 082h, 000h, 08ch, 05eh, 0fch, 0c7h; 0x1a01
        DB 046h, 0fah, 033h, 019h, 0ebh, 078h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 048h, 019h; 0x1a0f
        DB 0ebh, 06eh, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 057h, 019h, 0ebh, 064h, 08ch, 05eh; 0x1a1d
        DB 0fch, 0c7h, 046h, 0fah, 06ch, 019h, 0ebh, 05ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah; 0x1a2b
        DB 0b4h, 019h, 0ebh, 050h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0d3h, 019h, 0ebh, 046h; 0x1a39
        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0f1h, 019h, 0ebh, 03ch, 08ch, 05eh, 0fch, 0c7h; 0x1a47
        DB 046h, 0fah, 006h, 01ah, 0ebh, 032h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 02eh, 01ah; 0x1a55
        DB 0ebh, 028h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 05ah, 01ah, 0ebh, 01eh, 08ch, 05eh; 0x1a63
        DB 0fch, 0c7h, 046h, 0fah, 085h, 01ah, 0ebh, 014h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah; 0x1a71
        DB 0abh, 01ah, 0ebh, 00ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0cdh, 01ah, 0ebh, 000h; 0x1a7f
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0dfh; 0x1a8d
        DB 019h, 0d4h, 019h, 0c9h, 019h, 0beh, 019h, 0b3h, 019h, 0a8h, 019h, 09dh, 019h, 083h; 0x1a9b
        DB 01ah, 083h, 01ah, 083h, 01ah, 083h, 01ah, 092h, 019h, 087h, 019h, 083h, 01ah, 083h; 0x1aa9
        DB 01ah, 083h, 01ah, 083h, 01ah, 07ch, 019h, 071h, 019h, 066h, 019h, 05bh, 019h, 029h; 0x1ab7
        DB 01ah, 01fh, 01ah, 015h, 01ah, 00bh, 01ah, 000h, 01ah, 0f5h, 019h                  ; 0x1ac5
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x1ad0 st3@ (20,0x1c45) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x1ad4
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x1ade st3@ (20,0x1c5a) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1ae2
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1af0
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x1afe | st5@ (20,0x1ad0) park @0x1b00
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                                ; 0x1b0c | st5@ (20,0x1ade) park @0x1b10

SEG20C  ENDS
        END
